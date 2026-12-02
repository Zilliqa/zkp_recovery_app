import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:zkp_recovery_app/widgets/onboarding_stepper_page.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key, required this.title});
  final String title;

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final paragraphs = [
      "This Notice is issued by Zilliqa in relation to the Zero Knowledge Migration App, which lets holders of \$ZIL in a non-EVM Schnorr-based legacy account (\"Legacy Account\") claim that \$ZIL on Ethereum mainnet, where ZIL is now an ERC-20 token. It applies to you if your Legacy Account held \$ZIL at the Zilliqa 2 hard fork (block 42,940,800). Read it carefully before you use the Migration App.",
      "Zilliqa 2 was frozen at block 42,940,800. The \$ZIL of every account at that block, including staked ZIL and pending withdrawals, is recorded in a public migration list and reserved for its owner in the claim contract on Ethereum. Only \$ZIL is migrated. ZRC-2 tokens (e.g. \$gZIL or \$XSGD) are not.",
      "You do not need to send any \$ZIL. Your Legacy Account's \$ZIL is already in the migration list, including any Zilliqa 1 staking payout it received.",
      "The Migration App creates, on your device, a zero-knowledge proof that you hold the seed phrase of your Legacy Account. The proof names the Ethereum address that receives your \$ZIL and is valid only on Ethereum L1.",
      "The zero-knowledge proof shows that you own your Legacy Account by demonstrating that you have its seed phrase, without revealing the seed phrase. Proofs made with earlier versions of this app are not valid on Ethereum.",
      "To claim it, you need an Ethereum address whose private key you control. Do not use an exchange deposit address or a smart-contract wallet such as a Safe. Paste the proof into the official claim page. It submits your claim to the claim contract, which checks the proof and pays your \$ZIL to your Ethereum address. There is no deadline.",
    ].toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            InfoCard(
              imageUrl: 'assets/images/zilliqa-full-teal.svg',
              title: 'Legacy Account Migration Notice',
              subTitle: 'v0.6.1',
              paragraphs: paragraphs,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Continue'),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const OnboardingStepperPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subTitle,
    required this.paragraphs,
  });

  final String imageUrl;
  final String title;
  final String subTitle;
  final List<String> paragraphs;

  @override
  Widget build(BuildContext context) {
    final fullLogo = SvgPicture.asset(imageUrl);
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias, // ensures image respects rounded corners
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Horizontal image at the top with 16 padding
          Padding(
            padding: const EdgeInsets.all(32),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 80),
                  child: AspectRatio(aspectRatio: 16 / 5, child: fullLogo),
                ),
              ),
            ),
          ),

          // Multi-paragraph text body
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  subTitle,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 12),
                for (final entry in paragraphs.asMap().entries) ...[
                  Text(
                    entry.value,
                    style: entry.key == 0
                        ? Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(color: Colors.red)
                        : Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                ],
                // const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
