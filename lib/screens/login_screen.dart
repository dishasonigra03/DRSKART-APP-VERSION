
import 'package:drskart/website/home_screen.dart';
import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../services/auth_service.dart';
import 'almost_there_screen.dart';
import 'otp_screen.dart';

const Color authNavy = Color(0xFF12345B);
const Color authBlue = Color(0xFF0869A5);
const Color authTeal = Color(0xFF18B5B5);
const Color authBackground = Color(0xFFF4F7FB);
const Color authBorder = Color(0xFFE1E7EA);
const Color authGrey = Color(0xFF71849A);

class LoginScreen extends StatefulWidget {
  final String initialTab;

  const LoginScreen({
    super.key,
    this.initialTab = 'Login',
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _contactController =
      TextEditingController();

  late String _selectedTab;
  String _selectedMethod = 'Email';
  String? _errorMessage;
  bool _isLoading = false;
  bool _isGoogleLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedTab = widget.initialTab;
  }

  // ADDED: Enable the button only when the entered contact is valid.
  bool get _isFormValid {
    final contact = _contactController.text.trim();

    if (contact.isEmpty) {
      return false;
    }

    if (_selectedMethod == 'Email') {
      return _isValidEmail(contact);
    }

    return _isValidPhone(contact);
  }

  @override
  void dispose() {
    _contactController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String value) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(value);
  }

  bool _isValidPhone(String value) {
    return value.replaceAll(RegExp(r'\D'), '').length == 10;
  }

  Future<void> _continue() async {
    FocusScope.of(context).unfocus();

    final contact = _contactController.text.trim();

    if (contact.isEmpty) {
      setState(() {
        _errorMessage = _selectedMethod == 'Email'
            ? 'Please enter your email address.'
            : 'Please enter your mobile number.';
      });
      return;
    }

    final isValid = _selectedMethod == 'Email'
        ? _isValidEmail(contact)
        : _isValidPhone(contact);

    if (!isValid) {
      setState(() {
        _errorMessage = _selectedMethod == 'Email'
            ? 'Please enter a valid email address.'
            : 'Please enter a valid 10-digit mobile number.';
      });
      return;
    }

    final bool registrationFlow = _selectedTab == 'Register';
    final String action = registrationFlow ? 'register' : 'login';

    final String finalIdentifier = _selectedMethod == 'Phone'
        ? '+91${contact.replaceAll(RegExp(r'\D'), '')}'
        : contact;

    final String otpContact = _selectedMethod == 'Phone'
        ? '+91 ${contact.replaceAll(RegExp(r'\D'), '')}'
        : contact;

    setState(() {
      _errorMessage = null;
      _isLoading = true;
    });

    try {
      final sendOtpRes = await AuthService.sendOtp(
        identifier: finalIdentifier,
        action: action,
      );

      if (!mounted) return;

      setState(() => _isLoading = false);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OtpScreen(
            contact: otpContact,
            rawIdentifier: finalIdentifier,
            userId: sendOtpRes.userId,
            isRegistration: registrationFlow,
          ),
        ),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        final errorMsg = e.message;
        if (errorMsg.toLowerCase().contains('not registered')) {
          _errorMessage = '$errorMsg Switching to Register.';
          _selectedTab = 'Register';
        } else if (errorMsg.toLowerCase().contains('already registered')) {
          _errorMessage = '$errorMsg Switching to Login.';
          _selectedTab = 'Login';
        } else {
          _errorMessage = errorMsg;
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to send OTP: ${e.toString()}';
      });
    }
  }

  Future<void> _handleGoogleSignIn() async {
    setState(() {
      _errorMessage = null;
      _isGoogleLoading = true;
    });

    try {
      final authRes = await AuthService.signInWithGoogle();
      if (!mounted) return;

      if (authRes == null) {
        // User cancelled account selection
        setState(() => _isGoogleLoading = false);
        return;
      }

      setState(() => _isGoogleLoading = false);

      final user = authRes.user;
      final bool needsOnboarding = user.profession == null ||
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
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isGoogleLoading = false;
        _errorMessage = 'Google Sign-In failed: ${e.toString()}';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Google Sign-In: ${e.toString()}'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  void _changeTab(String tab) {
    setState(() {
      _selectedTab = tab;
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: authBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: authNavy),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (_) => const HomeScreen(),
                ),
                (route) => false,
              );
            },
            icon: const Icon(Icons.home_outlined, size: 18, color: authBlue),
            label: const Text(
              'Browse as Guest',
              style: TextStyle(
                color: authBlue,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 28,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: authBorder),
                  boxShadow: [
                    BoxShadow(
                      color: authNavy.withValues(alpha: 0.05),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Image.asset(
                        'assets/images/drskart_logo.jpg',
                        width: 170,
                        height: 70,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Text(
                          'DrsKart',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: authNavy,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Welcome to DrsKart',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: authNavy,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _selectedTab == 'Login'
                          ? 'Login to continue to your account'
                          : 'Create your DrsKart account',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: authGrey,
                      ),
                    ),
                    const SizedBox(height: 26),

                    // Login and Register tabs remain unchanged.
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: authBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          _buildTab('Login'),
                          _buildTab('Register'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Email and Phone selector.
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: authBackground,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildMethodButton(
                              'Email',
                              Icons.email_outlined,
                            ),
                            const SizedBox(width: 5),
                            _buildMethodButton(
                              'Phone',
                              Icons.phone_outlined,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      _selectedMethod == 'Email'
                          ? 'Email address'
                          : 'Mobile number',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: authNavy,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _contactController,
                      keyboardType: _selectedMethod == 'Email'
                          ? TextInputType.emailAddress
                          : TextInputType.phone,
                      autofillHints: _selectedMethod == 'Email'
                          ? const [AutofillHints.email]
                          : const [AutofillHints.telephoneNumber],

                      // ADDED: Rebuild when typing so button state updates.
                      onChanged: (_) {
                        setState(() {
                          if (_errorMessage != null) {
                            _errorMessage = null;
                          }
                        });
                      },
                      decoration: InputDecoration(
                        hintText: _selectedMethod == 'Email'
                            ? 'Enter your email address'
                            : 'Enter your 10-digit mobile number',
                        prefixIcon: Icon(
                          _selectedMethod == 'Email'
                              ? Icons.email_outlined
                              : Icons.phone_android_outlined,
                          color: authGrey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 16,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: authBorder),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: websiteNavy,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),

                    if (_errorMessage != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 13,
                        ),
                      ),
                    ],

                    const SizedBox(height: 22),
                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        // ADDED: Keep disabled until valid contact is entered.
                        onPressed: (_isLoading || !_isFormValid)
                            ? null
                            : _continue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: websiteNavy,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                              Colors.grey.shade300,
                          disabledForegroundColor:
                              Colors.grey.shade600,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _selectedTab == 'Login'
                                        ? 'Login Securely'
                                        : 'Create an account',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.arrow_forward,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // "Continue with" heading removed.
                    const Row(
                      children: [
                        Expanded(
                          child: Divider(color: authBorder),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                          child: Text(
                            'OR',
                            style: TextStyle(
                              color: authGrey,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(color: authBorder),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    OutlinedButton(
                      onPressed: (_isLoading || _isGoogleLoading)
                          ? null
                          : _handleGoogleSignIn,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        side: const BorderSide(color: authBorder),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isGoogleLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: authNavy,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomPaint(
                                  size: const Size(23, 23),
                                  painter: GoogleGLogoPainter(),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'Continue with Google',
                                  style: TextStyle(
                                    color: authNavy,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'By continuing, you agree to our Terms of Service and Privacy Policy.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: authGrey,
                        fontSize: 11,
                        height: 1.5,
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

  Widget _buildTab(String tab) {
    final selected = _selectedTab == tab;

    return Expanded(
      child: InkWell(
        onTap: () => _changeTab(tab),
        borderRadius: BorderRadius.circular(9),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: authNavy.withValues(alpha: 0.06),
                      blurRadius: 5,
                    ),
                  ]
                : null,
          ),
          child: Text(
            tab,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? authNavy : authGrey,
              fontWeight:
                  selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMethodButton(String method, IconData icon) {
    final selected = _selectedMethod == method;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedMethod = method;
          _errorMessage = null;
        });
      },
      borderRadius: BorderRadius.circular(7),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: selected ? authBlue : Colors.transparent,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? authBlue : authGrey,
            ),
            const SizedBox(width: 6),
            Text(
              method,
              style: TextStyle(
                fontSize: 12,
                color: selected ? authBlue : authGrey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Draws Google's familiar four-colour G using a single custom painter.
class GoogleGLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = size.width * 0.42;
    final strokeWidth = size.width * 0.19;

    final colors = <Color>[
      const Color(0xFF4285F4),
      const Color(0xFF34A853),
      const Color(0xFFFBBC05),
      const Color(0xFFEA4335),
    ];

    final starts = <double>[
      -0.78,
      0.78,
      2.35,
      3.90,
    ];

    final sweeps = <double>[
      1.56,
      1.56,
      1.56,
      1.56,
    ];

    for (var i = 0; i < colors.length; i++) {
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        starts[i],
        sweeps[i],
        false,
        paint,
      );
    }

    // Blue horizontal bar that gives the symbol its "G" appearance.
    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromLTWH(
        center.dx,
        center.dy - strokeWidth / 2,
        size.width * 0.46,
        strokeWidth,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant GoogleGLogoPainter oldDelegate) {
    return false;
  }
}
