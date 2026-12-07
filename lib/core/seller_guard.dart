import 'package:flutter/material.dart';
import '../screens/kyc_verification_screen.dart';
import '../services/kyc_service.dart';
import '../services/session_manager.dart';
import 'auth_guard.dart';

/// Central seller guard for protecting product listing and seller portal workflows
class SellerGuard {
  /// Checks whether the current user is authorized to list medical equipment.
  /// If not logged in -> prompts login sheet.
  /// If logged in but not a seller / KYC pending -> navigates or prompts KYC verification.
  /// If authorized -> executes [onAllowed].
  static Future<bool> checkAndProtect(
    BuildContext context, {
    required VoidCallback onAllowed,
  }) async {
    // 1. Must be logged in
    if (!SessionManager.isLoggedIn) {
      AuthGuard.showPrompt(
        context,
        title: 'Sign In to Sell Equipment',
        message: 'Please sign in or create an account to verify and list medical equipment.',
      );
      return false;
    }

    // 2. Check cached role
    final user = SessionManager.currentUser;
    if (user != null && user.isSeller) {
      onAllowed();
      return true;
    }

    // 3. Check fresh KYC status from server in case user was just approved
    try {
      final kycStatus = await KycService.getKycStatus();
      if (kycStatus.status == 'Approved') {
        if (user != null) {
          final updated = user.copyWith(role: 'seller');
          await SessionManager.updateUser(updated);
        }
        onAllowed();
        return true;
      }
    } catch (_) {}

    // 4. User is not yet verified as a seller -> prompt or navigate to KYC screen
    if (!context.mounted) return false;
    showKycRequiredSheet(context);
    return false;
  }

  /// Shows an informative modal explaining why KYC is required before listing
  static void showKycRequiredSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Color(0x1F000000),
                blurRadius: 20,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle pill
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD0D5DD),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Shield Icon
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF059669).withValues(alpha: 0.2),
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.verified_user_outlined,
                  color: Color(0xFF059669),
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'Seller Verification Required',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 8),

              const Text(
                'To list medical equipment, verify your business credentials. This ensures all equipment on Dr\'s Kart comes from verified healthcare partners.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF64748B),
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Later',
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const KycVerificationScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF059669),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Verify Now',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}
