import 'package:material_ui/material_ui.dart';

class InfoCardData {
  final IconData icon;
  final String title;
  final String body;

  const InfoCardData({
    required this.icon,
    required this.title,
    required this.body,
  });
}

/// Placeholder copy - swap in real content later.
const List<InfoCardData> welcomeInfoCards = [
  InfoCardData(
    icon: Icons.info_outline,
    title: 'How this Migration App works',
    body:
        'This app generates a zero-knowledge proof that links your Legacy Account to an Ethereum address you control.',
  ),
  InfoCardData(
    icon: Icons.security,
    title: 'Your seed phrase stays local',
    body:
        'Your mnemonic seed phrase is only used on-device to compute the zero-knowledge proof. It is never transmitted nor stored.',
  ),
  InfoCardData(
    icon: Icons.airplanemode_active,
    title: 'Offline mode capable',
    body:
        'This app can be used offline - enable Flight mode and disable WiFi for added safety.',
  ),
  InfoCardData(
    icon: Icons.savings,
    title: 'Your \$ZIL is already recorded',
    body:
        'Your Legacy Account\'s \$ZIL at the hard fork is recorded in the migration list. It includes the account\'s balance and what the Zilliqa 2 escrow holds for it: ZIL you already lodged there and your Zilliqa 1 staking payout (stake, pending withdrawals, unclaimed rewards and validator commissions). You do not need to send anything.',
  ),
  InfoCardData(
    icon: Icons.upload_file,
    title: 'Claim your \$ZIL on Ethereum',
    body:
        'Copy the zero-knowledge proof calldata and paste it into the official claim page, which submits your claim on Ethereum. The claim may take up to 24-hrs to complete.',
  ),
];

class WelcomeStepContent extends StatelessWidget {
  const WelcomeStepContent({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: welcomeInfoCards
          .map(
            (data) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(data.icon, size: 32, color: theme.colorScheme.primary),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(data.title, style: theme.textTheme.titleMedium),
                          const SizedBox(height: 6),
                          Text(data.body, style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
