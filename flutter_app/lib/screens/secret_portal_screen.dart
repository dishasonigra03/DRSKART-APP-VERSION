import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

enum _PortalStep { identify, dualOtp }

class SecretPortalScreen extends StatefulWidget {
  const SecretPortalScreen({super.key});

  @override
  State<SecretPortalScreen> createState() => _SecretPortalScreenState();
}

class _SecretPortalScreenState extends State<SecretPortalScreen> {
  _PortalStep _step = _PortalStep.identify;
  final _identifierController = TextEditingController();
  final _emailOtpController = TextEditingController();
  final _mobileOtpController = TextEditingController();

  int? _userId;
  String _maskedEmail = '';
  String _maskedPhone = '';
  bool _loading = false;
  String? _error;
  String? _successMsg;

  int _secondsLeft = 300;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _identifierController.dispose();
    _emailOtpController.dispose();
    _mobileOtpController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = 300);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        t.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  String _formatTimer(int secs) {
    final m = secs ~/ 60;
    final s = secs % 60;
    return '$m:${s < 10 ? '0' : ''}$s';
  }

  Future<void> _requestOtp() async {
    final identifier = _identifierController.text.trim();
    if (identifier.isEmpty) {
      setState(() {
        _error = 'Please enter your administrator email address or registered mobile number.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _successMsg = null;
    });

    try {
      final api = context.read<AuthProvider>().api;
      final res = await api.requestDualOtp(identifier);
      setState(() {
        _userId = res.userId;
        _maskedEmail = res.maskedEmail;
        _maskedPhone = res.maskedPhone;
        _step = _PortalStep.dualOtp;
        _successMsg =
            'Dual verification codes sent! Check email (${res.emailDelivered ? 'sent' : 'see server console'}) & SMS (${res.phoneDelivered ? 'sent' : 'see server console'}).';
      });
      _startTimer();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _verifyOtp() async {
    final emailOtp = _emailOtpController.text.trim();
    final mobileOtp = _mobileOtpController.text.trim();
    if (emailOtp.length != 6 || mobileOtp.length != 6) {
      setState(() => _error = 'Please enter both 6-digit Email and Mobile OTP codes.');
      return;
    }
    if (_userId == null) {
      setState(() {
        _error = 'Session expired. Please start over.';
        _step = _PortalStep.identify;
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _successMsg = null;
    });

    try {
      final auth = context.read<AuthProvider>();
      final res = await auth.api.verifyDualOtp(
        userId: _userId!,
        emailOtp: emailOtp,
        mobileOtp: mobileOtp,
      );
      _timer?.cancel();
      await auth.completeDualOtpLogin(token: res.token, user: res.user);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.bg950,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.bg900,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border800),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.violet.withValues(alpha: 0.12),
                      blurRadius: 36,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Server settings button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: () => showServerConfigDialog(context),
                          icon: const Icon(Icons.dns_outlined, size: 15),
                          label: Text(
                            auth.baseUrl.replaceFirst('http://', ''),
                            style: const TextStyle(fontSize: 11),
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.textSecondary,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          ),
                        ),
                      ],
                    ),
                    // Brand header
                    Center(
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            colors: [AppColors.violet, AppColors.indigo],
                          ),
                        ),
                        child: const Icon(Icons.verified_user_rounded,
                            color: Colors.white, size: 34),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.violet.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: AppColors.violet.withValues(alpha: 0.35)),
                        ),
                        child: const Text(
                          'ADMIN SECURITY GATEWAY',
                          style: TextStyle(
                            color: AppColors.violetLight,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Dr's Kart Control Portal",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Mandatory Two-Factor Dual Authentication (Email + Mobile)',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 24),

                    if (_error != null) ...[
                      _BannerBox(
                        message: _error!,
                        color: AppColors.red,
                        icon: Icons.warning_amber_rounded,
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (_successMsg != null) ...[
                      _BannerBox(
                        message: _successMsg!,
                        color: AppColors.emerald,
                        icon: Icons.check_circle_outline,
                      ),
                      const SizedBox(height: 16),
                    ],

                    if (_step == _PortalStep.identify) ...[
                      const Text(
                        'Administrator Identifier (Email or Mobile)',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _identifierController,
                        enabled: !_loading,
                        keyboardType: TextInputType.emailAddress,
                        onSubmitted: (_) => _requestOtp(),
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.key_rounded, color: AppColors.textSecondary),
                          hintText: 'admin@drskart.com or +919876543210',
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Verification codes will be concurrently dispatched to both your registered administrator email and mobile phone number.',
                        style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: _loading ? null : _requestOtp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.violet,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: _loading
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.arrow_forward, color: Colors.white),
                          label: Text(
                            _loading
                                ? 'Generating Dual Security Codes...'
                                : 'Send 2FA Security Codes',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ] else ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton.icon(
                            onPressed: _loading
                                ? null
                                : () {
                                    _timer?.cancel();
                                    setState(() {
                                      _step = _PortalStep.identify;
                                      _error = null;
                                      _successMsg = null;
                                    });
                                  },
                            icon: const Icon(Icons.arrow_back, size: 16),
                            label: const Text('Change Account'),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.bg800,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: AppColors.border700),
                            ),
                            child: Text(
                              'Expires: ${_formatTimer(_secondsLeft)}',
                              style: TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: _secondsLeft < 60
                                    ? AppColors.red
                                    : AppColors.violetLight,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _OtpInputBox(
                        title: 'EMAIL VERIFICATION CODE',
                        maskedTarget: _maskedEmail,
                        icon: Icons.mail_outline,
                        accentColor: AppColors.violetLight,
                        controller: _emailOtpController,
                        enabled: !_loading,
                        hint: '6-digit Email OTP',
                      ),
                      const SizedBox(height: 14),
                      _OtpInputBox(
                        title: 'MOBILE SMS CODE',
                        maskedTarget: _maskedPhone,
                        icon: Icons.smartphone,
                        accentColor: AppColors.cyan,
                        controller: _mobileOtpController,
                        enabled: !_loading,
                        hint: '6-digit SMS OTP',
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: _loading ? null : _verifyOtp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.violet,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: _loading
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.shield, color: Colors.white),
                          label: Text(
                            _loading
                                ? 'Verifying Dual Credentials...'
                                : 'Verify & Unlock Admin Panel',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: TextButton.icon(
                          onPressed: (_secondsLeft == 0 && !_loading) ? _requestOtp : null,
                          icon: const Icon(Icons.refresh, size: 15),
                          label: Text(
                            _secondsLeft > 0
                                ? 'Resend Both Codes (${_formatTimer(_secondsLeft)})'
                                : 'Resend Both Security Codes',
                          ),
                        ),
                      ),
                    ],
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

class _BannerBox extends StatelessWidget {
  final String message;
  final Color color;
  final IconData icon;

  const _BannerBox({required this.message, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message, style: TextStyle(color: color, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _OtpInputBox extends StatelessWidget {
  final String title;
  final String maskedTarget;
  final IconData icon;
  final Color accentColor;
  final TextEditingController controller;
  final bool enabled;
  final String hint;

  const _OtpInputBox({
    required this.title,
    required this.maskedTarget,
    required this.icon,
    required this.accentColor,
    required this.controller,
    required this.enabled,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg800.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border700),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: accentColor),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: accentColor,
                  letterSpacing: 0.5,
                ),
              ),
              const Spacer(),
              Text(
                maskedTarget,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: controller,
            enabled: enabled,
            keyboardType: TextInputType.number,
            maxLength: 6,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 8,
            ),
            decoration: InputDecoration(
              counterText: '',
              hintText: hint,
              hintStyle: const TextStyle(letterSpacing: 0, fontSize: 13),
              fillColor: AppColors.bg900,
            ),
          ),
        ],
      ),
    );
  }
}
