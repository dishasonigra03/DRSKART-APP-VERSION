
import 'dart:async';

import 'package:drskart/website/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../core/api_client.dart';
import '../services/auth_service.dart';
import 'almost_there_screen.dart';

const Color authNavy = Color(0xFF12345B);
const Color authBlue = Color(0xFF0869A5);
const Color authTeal = Color(0xFF18B5B5);
const Color authBackground = Color(0xFFF4F7FB);
const Color authBorder = Color(0xFFE1E7EA);
const Color authGrey = Color(0xFF71849A);

class OtpScreen extends StatefulWidget {
  final String contact;
  final String? rawIdentifier;
  final dynamic userId;
  final bool isRegistration;

  const OtpScreen({
    super.key,
    this.contact = '',
    this.rawIdentifier,
    this.userId,
    this.isRegistration = false,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> with CodeAutoFill {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());

  final List<FocusNode> _focusNodes =
      List.generate(6, (_) => FocusNode());

  Timer? _countdownTimer;

  int _remainingSeconds = 45;
  bool _isVerifying = false;
  bool _isListeningForSms = false;
  bool _isResending = false;

  String? _errorMessage;

  String get _otp =>
      _controllers.map((controller) => controller.text).join();

  bool get _isOtpComplete => _otp.length == 6;

  @override
  void initState() {
    super.initState();
    _startCountdown();
    _startSmsListener();
  }

  Future<void> _startSmsListener() async {
    try {
      listenForCode();

      if (!mounted) return;

      setState(() {
        _isListeningForSms = true;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isListeningForSms = false;
      });
    }
  }

  @override
  void codeUpdated() {
    final receivedCode = code ?? '';

    if (receivedCode.isEmpty || !mounted) return;

    final digits = receivedCode.replaceAll(RegExp(r'\D'), '');

    if (digits.isNotEmpty) {
      _setOtp(digits);
    }
  }

  void _setOtp(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    final limitedDigits =
        digits.length > 6 ? digits.substring(0, 6) : digits;

    setState(() {
      for (int i = 0; i < 6; i++) {
        _controllers[i].text =
            i < limitedDigits.length ? limitedDigits[i] : '';
      }

      _errorMessage = null;
    });

    if (limitedDigits.length < 6) {
      _focusNodes[limitedDigits.length].requestFocus();
    } else {
      FocusScope.of(context).unfocus();
    }
  }

  void _onDigitChanged(String value, int index) {
    if (value.length > 1) {
      _setOtp(value);
      return;
    }

    setState(() {
      _controllers[index].text = value;
      _errorMessage = null;
    });

    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  KeyEventResult _handleKeyEvent(
    int index,
    KeyEvent event,
  ) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();

      setState(() {
        _errorMessage = null;
      });

      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  void _startCountdown() {
    _countdownTimer?.cancel();

    setState(() {
      _remainingSeconds = 45;
    });

    _countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (_remainingSeconds <= 1) {
          timer.cancel();

          setState(() {
            _remainingSeconds = 0;
          });
        } else {
          setState(() {
            _remainingSeconds--;
          });
        }
      },
    );
  }

  Future<void> _verifyOtp() async {
    if (_isVerifying) return;

    if (!_isOtpComplete) {
      setState(() {
        _errorMessage = 'Please enter the 6-digit OTP.';
      });
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isVerifying = true;
      _errorMessage = null;
    });

    try {
      final authRes = await AuthService.verifyOtp(
        userId: widget.userId,
        otp: _otp,
      );

      _countdownTimer?.cancel();
      cancel();

      if (!mounted) return;

      final user = authRes.user;
      final bool needsOnboarding = widget.isRegistration ||
          user.profession == null ||
          user.profession!.isEmpty ||
          user.location == null ||
          user.location!.isEmpty;

      if (needsOnboarding) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const AlmostThereScreen(),
          ),
        );
      } else {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => const HomeScreen(),
          ),
          (route) => false,
        );
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _isVerifying = false;
        _errorMessage = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isVerifying = false;
        _errorMessage = 'Verification error: ${e.toString()}';
      });
    }
  }

  Future<void> _resendOtp() async {
    if (_remainingSeconds > 0 || _isResending) return;

    setState(() {
      _isResending = true;
      _errorMessage = null;

      for (final controller in _controllers) {
        controller.clear();
      }
    });

    try {
      cancel();
      await _startSmsListener();

      if (widget.rawIdentifier != null && widget.rawIdentifier!.isNotEmpty) {
        await AuthService.sendOtp(
          identifier: widget.rawIdentifier!,
          action: widget.isRegistration ? 'register' : 'login',
        );
      }

      if (!mounted) return;

      _startCountdown();
      _focusNodes[0].requestFocus();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('A new OTP has been sent!'),
          backgroundColor: authNavy,
        ),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.message;
      });
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not resend OTP. Please try again.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isResending = false;
        });
      }
    }
  }

  String get _maskedContact {
    final contact = widget.contact.trim();

    if (contact.isEmpty) {
      return 'your registered contact';
    }

    if (contact.contains('@')) {
      final parts = contact.split('@');
      final username = parts.first;
      final domain = parts.length > 1 ? parts.last : '';

      final maskedUsername = username.length <= 2
          ? '${username.isNotEmpty ? username[0] : ''}***'
          : '${username.substring(0, 2)}***';

      return '$maskedUsername@$domain';
    }

    if (contact.length > 4) {
      return '${'*' * (contact.length - 4)}'
          '${contact.substring(contact.length - 4)}';
    }

    return contact;
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    cancel();

    for (final controller in _controllers) {
      controller.dispose();
    }

    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: authBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 440,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: authBorder),
                  boxShadow: [
                    BoxShadow(
                      color: authNavy.withValues(alpha: 0.06),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: _isVerifying
                            ? null
                            : () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          foregroundColor: authNavy,
                          padding: EdgeInsets.zero,
                          alignment: Alignment.centerLeft,
                        ),
                        icon: const Icon(
                          Icons.arrow_back,
                          size: 20,
                        ),
                        label: const Text(
                          'Back',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Verify OTP',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: authNavy,
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Enter the 6-digit verification code sent to '
                      '$_maskedContact.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: authGrey,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(6, (index) {
                        return SizedBox(
                          width: 42,
                          height: 54,
                          child: Focus(
                            onKeyEvent: (_, event) =>
                                _handleKeyEvent(index, event),
                            child: TextField(
                              controller: _controllers[index],
                              focusNode: _focusNodes[index],
                              enabled: !_isVerifying,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              maxLength: 6,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(6),
                              ],
                              style: const TextStyle(
                                color: authNavy,
                                fontSize: 21,
                                fontWeight: FontWeight.w700,
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                contentPadding: EdgeInsets.zero,
                                filled: true,
                                fillColor: Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(
                                    color: authBorder,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(
                                    color: authTeal,
                                    width: 2,
                                  ),
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(
                                    color: authBorder,
                                  ),
                                ),
                              ),
                              onChanged: (value) =>
                                  _onDigitChanged(value, index),
                            ),
                          ),
                        );
                      }),
                    ),

                    if (_errorMessage != null) ...[
                      const SizedBox(height: 14),
                      Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 13,
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: (!_isOtpComplete || _isVerifying)
                            ? null
                            : _verifyOtp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: authNavy,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                              authNavy.withValues(alpha: 0.35),
                          disabledForegroundColor:
                              Colors.white.withValues(alpha: 0.7),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: _isVerifying
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Verify and Proceed',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Didn't receive the code? ",
                          style: TextStyle(
                            color: authGrey,
                            fontSize: 13,
                          ),
                        ),
                        if (_remainingSeconds > 0)
                          Text(
                            'Resend in ${_remainingSeconds}s',
                            style: const TextStyle(
                              color: authNavy,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        else
                          TextButton(
                            onPressed:
                                _isResending ? null : _resendOtp,
                            style: TextButton.styleFrom(
                              foregroundColor: authTeal,
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 32),
                              tapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: _isResending
                                ? const SizedBox(
                                    height: 15,
                                    width: 15,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    'Resend OTP',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _isListeningForSms
                              ? Icons.sms_outlined
                              : Icons.keyboard_alt_outlined,
                          size: 16,
                          color: authGrey,
                        ),
                        const SizedBox(width: 7),
                        Flexible(
                          child: Text(
                            _isListeningForSms
                                ? 'Waiting to automatically read SMS'
                                : 'Enter the OTP manually if needed',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: authGrey,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: authBackground,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'By Continuing, you agree to DrsKart Terms of Service & Privacy Policy',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: authGrey,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
