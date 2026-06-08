import 'package:flutter/material.dart';
import 'environment_service.dart';

class EnvSwitcherSheet extends StatelessWidget {
  const EnvSwitcherSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const EnvSwitcherSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 20,
            offset: Offset(0, -4),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        top: 24,
        left: 24,
        right: 24,
        bottom: MediaQuery.of(context).padding.bottom + 24,
      ),
      child: ValueListenableBuilder<AppEnvironment>(
        valueListenable: EnvironmentService.currentEnvironment,
        builder: (context, activeEnv, _) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Pull bar
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4E7EC),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F766E).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.settings_suggest_rounded,
                      color: Color(0xFF0F766E),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Environment Settings',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1D1F),
                        ),
                      ),
                      Text(
                        'Select target API server',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF667085),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Danger/Warning Info card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7ED),
                  border: Border.all(color: const Color(0xFFFFEDD5)),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: Color(0xFFEA580C),
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Switching environments will load products from the new server. Any items currently in your cart will remain, but product ID conflicts may arise if datasets differ.',
                        style: TextStyle(
                          fontSize: 12,
                          color: const Color(0xFFC2410C),
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // List of Environments
              _buildEnvItem(
                context: context,
                env: AppEnvironment.dev,
                title: 'Development (Dev)',
                subtitle: 'https://smlp-pub.s3.../ite-store/dev/',
                badgeText: 'DEV',
                badgeColor: const Color(0xFF9333EA), // Purple
                activeEnv: activeEnv,
              ),
              const SizedBox(height: 10),
              _buildEnvItem(
                context: context,
                env: AppEnvironment.uat,
                title: 'UAT Testing (UAT)',
                subtitle: 'https://smlp-pub.s3.../ite-store/uat/',
                badgeText: 'UAT',
                badgeColor: const Color(0xFF2563EB), // Blue
                activeEnv: activeEnv,
              ),
              const SizedBox(height: 10),
              _buildEnvItem(
                context: context,
                env: AppEnvironment.demo,
                title: 'Public Demo (Demo)',
                subtitle: 'https://smlp-pub.s3.../ite-store/demo/',
                badgeText: 'DEMO',
                badgeColor: const Color(0xFF0D9488), // Teal
                activeEnv: activeEnv,
              ),
              const SizedBox(height: 10),
              _buildEnvItem(
                context: context,
                env: AppEnvironment.prod,
                title: 'Production (Live)',
                subtitle: 'https://smlp-pub.s3.../ite-store/prod/',
                badgeText: 'PROD',
                badgeColor: const Color(0xFFE11D48), // Red
                activeEnv: activeEnv,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEnvItem({
    required BuildContext context,
    required AppEnvironment env,
    required String title,
    required String subtitle,
    required String badgeText,
    required Color badgeColor,
    required AppEnvironment activeEnv,
  }) {
    final isSelected = activeEnv == env;
    return InkWell(
      onTap: () {
        if (!isSelected) {
          EnvironmentService.setEnvironment(env);
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.swap_horiz_rounded, color: Colors.white),
                  const SizedBox(width: 10),
                  Text('Switched environment to ${env.name.toUpperCase()}'),
                ],
              ),
              backgroundColor: const Color(0xFF0F766E),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF0FDF4) : const Color(0xFFF8F9FA),
          border: Border.all(
            color: isSelected ? const Color(0xFFBBF7D0) : const Color(0xFFE9EBF1),
            width: isSelected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                          color: const Color(0xFF1A1D1F),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: badgeColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          badgeText,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: badgeColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF667085),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Color(0xFF16A34A),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 14,
                ),
              )
            else
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFD0D5DD), width: 1.5),
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
