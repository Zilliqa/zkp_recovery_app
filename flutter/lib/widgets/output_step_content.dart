import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class OutputStepContent extends StatelessWidget {
  final String? result;

  const OutputStepContent({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final result = this.result;

    if (result == null) {
      return Text(
        'Complete the previous step to generate your proof.',
        style: theme.textTheme.bodyMedium,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Send your entire legacy balance to the Escrow contract, published at the address below, using the legacy Schnorr wallet. The transfer will cost about 0.1-0.2 \$ZIL in fees.',
          style: theme.textTheme.bodyMedium,
        ),
        Text(
          '⚠ IMPORTANT ⚠ DO NOT SEND ZRC-2 TOKENS. Send ONLY \$ZILs from your Legacy Account to the Escrow Contract.',
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.red),
        ),
        const SizedBox(height: 16),
        const _CopyableField(
          label: 'Legacy escrow address',
          value: 'zil1qqqqqqqqtfy5cv292dp4yn6h2pfy7kzec60lqn', // hard-coded
        ),
        const SizedBox(height: 16),
        _CopyableField(label: 'Zero-knowledge proof calldata', value: result),
        const SizedBox(height: 16),
        Text(
          'To automatically claim your \$ZILs that you lodged with the Escrow Contract, copy and paste the zero-knowledge proof into your EVM wallet, and submit it to the Escrow contract at the address below. The call should cost about 1.0-2.0 \$ZIL gas. Do not send \$ZIL with this call.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        const _CopyableField(
          label: 'Escrow Contract address',
          value: '0x00000000005A494c31455343524f5750524f5859', // hard-coded
        ),
        const SizedBox(height: 16),
        Text(
          'Otherwise, copy the zero-knowledge proof calldata above; and submit it to the following Google form for manual processing.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        const _CopyableField(
          label: 'Manual claims form',
          value: 'https://forms.gle/rBFJMEGGQcPV6nqW8', // hard-coded
        ),
        const SizedBox(height: 16),
        Text(
          'For added safety, you may remove this Migration App and restart this device after submitting the zero-knowledge proof.',
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor),
        ),
      ],
    );
  }
}

class _CopyableField extends StatelessWidget {
  final String label;
  final String value;

  const _CopyableField({required this.label, required this.value});

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: TextEditingController(text: value),
          readOnly: true,
          minLines: 1,
          maxLines: 10,
          style: theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: theme.highlightColor,
            border: const OutlineInputBorder(borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.all(10),
            suffixIcon: IconButton(
              icon: const Icon(Icons.copy),
              tooltip: 'Copy',
              onPressed: () => _copy(context),
            ),
            counterText: label,
          ),
        ),
      ],
    );
  }
}
