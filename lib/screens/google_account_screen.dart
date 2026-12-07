
import 'package:flutter/material.dart';

import '../core/api_client.dart';
import '../services/auth_service.dart';
import '../website/website_widgets.dart';
import '../website/home_screen.dart';
import 'almost_there_screen.dart';

const Color googleDialogNavy = Color(0xFF12345B);
const Color googleDialogBlue = Color(0xFF0869A5);
const Color googleDialogTeal = Color(0xFF18B5B5);
const Color googleDialogBackground = Color(0xFFF4F7FB);
const Color googleDialogBorder = Color(0xFFE1E7EA);
const Color googleDialogGrey = Color(0xFF71849A);

class GoogleAccountScreen extends StatefulWidget {
  const GoogleAccountScreen({super.key});

  @override
  State<GoogleAccountScreen> createState() =>
      _GoogleAccountScreenState();
}

class _GoogleAccountScreenState extends State<GoogleAccountScreen> {
  final TextEditingController _nameController =
      TextEditingController();

  final TextEditingController _emailController =
      TextEditingController();

  int? _selectedAccount;
  String? _errorMessage;
  bool _isLoading = false;

  final List<_GoogleAccount> _accounts = const [
    _GoogleAccount(
      name: 'Dr.User',
      email: 'user@gmail.com',
      initials: 'US',
      role: 'Verified',
      avatarColor: Color(0xFF803AF5),
      badgeBackground: Color(0xFFF4F0FF),
      badgeColor: Color(0xFF803AF5),
    ),
    _GoogleAccount(
      name: "Dr's Kart Info",
      email: 'infodrskart@gmail.com',
      initials: 'DK',
      role: 'Partner',
      avatarColor: Color(0xFF0869A5),
      badgeBackground: Color(0xFFE0F4F5),
      badgeColor: Color(0xFF0869A5),
    ),
    _GoogleAccount(
      name: 'User1',
      email: 'user1@gmail.com',
      initials: 'UR',
      role: 'Seller',
      avatarColor: Color(0xFF2864F5),
      badgeBackground: Color(0xFFEDF3FF),
      badgeColor: Color(0xFF2864F5),
    ),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _selectAccount(int index) {
    setState(() {
      _selectedAccount = index;
      _nameController.clear();
      _emailController.clear();
      _errorMessage = null;
    });
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  Future<void> _signIn() async {
    FocusScope.of(context).unfocus();

    final String targetEmail;
    final String targetName;

    if (_selectedAccount != null) {
      targetEmail = _accounts[_selectedAccount!].email;
      targetName = _accounts[_selectedAccount!].name;
    } else {
      targetName = _nameController.text.trim();
      targetEmail = _emailController.text.trim();

      if (targetName.isEmpty) {
        setState(() {
          _errorMessage = 'Please enter your full name.';
        });
        return;
      }

      if (!RegExp(
        r'^[^@\s]+@gmail\.com$',
        caseSensitive: false,
      ).hasMatch(targetEmail)) {
        setState(() {
          _errorMessage = 'Please enter a valid Gmail address.';
        });
        return;
      }
    }

    setState(() {
      _errorMessage = null;
      _isLoading = true;
    });

    try {
      final authRes = await AuthService.googleLogin(
        email: targetEmail,
        name: targetName,
        isMock: true,
      );

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      final user = authRes.user;
      final bool needsOnboarding = user.profession == null ||
          user.profession!.isEmpty ||
          user.location == null ||
          user.location!.isEmpty;

      if (needsOnboarding) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => const AlmostThereScreen(),
          ),
          (route) => false,
        );
      } else {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => const HomeScreen(),
          ),
          (route) => false,
        );
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Google Sign-In failed: ${e.toString()}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 20,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 440,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: googleDialogBorder,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: googleDialogNavy.withValues(
                        alpha: 0.05,
                      ),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildHeading(),
                    _buildAccountList(),
                    _buildCustomAccountSection(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        20,
        20,
        20,
        22,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFF0F2F5),
          ),
        ),
      ),
      child: Column(
        children: [
          CustomPaint(
            size: const Size(42, 42),
            painter: _GoogleLogoPainter(),
          ),
          const SizedBox(height: 12),
          const Text(
            'Sign in with Google',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF202B3F),
              fontSize: 23,
              fontWeight: FontWeight.w700,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "to continue to Dr's Kart Marketplace",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF61738F),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountList() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      child: Column(
        children: List.generate(_accounts.length, (index) {
          final account = _accounts[index];
          final selected = _selectedAccount == index;

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Material(
              color: selected
                  ? googleDialogBackground
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () => _selectAccount(index),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  constraints: const BoxConstraints(
                    minHeight: 68,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected
                          ? googleDialogBlue
                          : Colors.transparent,
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: account.avatarColor,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          account.initials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Text(
                              account.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF202B3F),
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              account.email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF61738F),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: account.badgeBackground,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          account.role,
                          style: TextStyle(
                            color: account.badgeColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCustomAccountSection() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF7F9FC),
      padding: const EdgeInsets.fromLTRB(
        20,
        18,
        20,
        20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'OR ENTER CUSTOM ACCOUNT',
            style: TextStyle(
              color: Color(0xFF46566D),
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.15,
            ),
          ),
          const SizedBox(height: 12),
          _buildInput(
            controller: _nameController,
            hint: 'Your Full Name',
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 9),
          _buildInput(
            controller: _emailController,
            hint: 'name@gmail.com',
            keyboardType: TextInputType.emailAddress,
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              _errorMessage!,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 12,
              ),
            ),
          ],
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _cancel,
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor:
                          const Color(0xFFEBF0F6),
                      disabledBackgroundColor:
                          const Color(0xFFEBF0F6),
                      foregroundColor:
                          const Color(0xFF61738F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _signIn,
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor:
                          websiteNavy,
                      disabledBackgroundColor:
                          const Color(0xFF80ADCA),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Sign In',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    required TextInputType keyboardType,
    TextCapitalization textCapitalization =
        TextCapitalization.none,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      onTap: () {
        if (_selectedAccount != null) {
          setState(() {
            _selectedAccount = null;
            _errorMessage = null;
          });
        }
      },
      onChanged: (_) {
        if (_errorMessage != null) {
          setState(() {
            _errorMessage = null;
          });
        }
      },
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF8A9DB8),
          fontSize: 14,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        isDense: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFDCE5F0),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: googleDialogBlue,
            width: 1.3,
          ),
        ),
      ),
    );
  }
}

class _GoogleAccount {
  final String name;
  final String email;
  final String initials;
  final String role;
  final Color avatarColor;
  final Color badgeBackground;
  final Color badgeColor;

  const _GoogleAccount({
    required this.name,
    required this.email,
    required this.initials,
    required this.role,
    required this.avatarColor,
    required this.badgeBackground,
    required this.badgeColor,
  });
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = size.width * 0.39;
    final strokeWidth = size.width * 0.19;

    final segments = <({
      Color color,
      double start,
      double sweep,
    })>[
      (
        color: const Color(0xFF4285F4),
        start: -0.77,
        sweep: 1.54,
      ),
      (
        color: const Color(0xFF34A853),
        start: 0.80,
        sweep: 1.54,
      ),
      (
        color: const Color(0xFFFBBC05),
        start: 2.37,
        sweep: 1.48,
      ),
      (
        color: const Color(0xFFEA4335),
        start: 3.91,
        sweep: 1.54,
      ),
    ];

    for (final segment in segments) {
      final paint = Paint()
        ..color = segment.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(
        Rect.fromCircle(
          center: center,
          radius: radius,
        ),
        segment.start,
        segment.sweep,
        false,
        paint,
      );
    }

    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromLTWH(
        center.dx - 1,
        center.dy - strokeWidth / 2,
        size.width * 0.46,
        strokeWidth,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(
    covariant _GoogleLogoPainter oldDelegate,
  ) {
    return false;
  }
}
