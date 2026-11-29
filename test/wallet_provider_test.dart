import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_designs/providers/providers.dart';

void main() {
  test('Fetching the wallet again keeps a sent payment', () async {
    final wallet = WalletProvider();
    await wallet.fetchWallet();
    final startingBalance = wallet.balance;

    await wallet.sendMoney(recipient: 'Sarah', amount: 20);
    await wallet.fetchWallet();

    expect(wallet.balance, startingBalance - 20);
    expect(wallet.transactions.first.title, 'Sent to Sarah');
  });
}
