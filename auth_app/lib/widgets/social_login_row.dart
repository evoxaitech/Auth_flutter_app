import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Row of circular social-login icon buttons (Google, Apple, Facebook)
/// shown below the "Or sign in with" divider on the Login screen.
class SocialLoginRow extends StatelessWidget {
  final VoidCallback? onGoogleTap;
  final VoidCallback? onAppleTap;
  final VoidCallback? onFacebookTap;

  const SocialLoginRow({
    super.key,
    this.onGoogleTap,
    this.onAppleTap,
    this.onFacebookTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider(color: AppColors.inputBorder)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'Or sign in with',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const Expanded(child: Divider(color: AppColors.inputBorder)),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialIconButton(
              icon: Icons.g_mobiledata_rounded,
              iconColor: const Color(0xFFEA4335),
              iconSize: 30,
              onTap: onGoogleTap,
            ),
            const SizedBox(width: 16),
            _SocialIconButton(
              icon: Icons.apple,
              iconColor: Colors.black,
              onTap: onAppleTap,
            ),
            const SizedBox(width: 16),
            _SocialIconButton(
              icon: Icons.facebook,
              iconColor: const Color(0xFF1877F2),
              onTap: onFacebookTap,
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialIconButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final double iconSize;
  final VoidCallback? onTap;

  const _SocialIconButton({
    required this.icon,
    required this.iconColor,
    this.iconSize = 22,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 56,
        height: 48,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.inputBorder),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: iconSize),
      ),
    );
  }
}
