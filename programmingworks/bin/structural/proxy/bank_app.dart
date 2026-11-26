import 'bank_account_proxy.dart';
import 'real_bank_account.dart';

class BankApp {
  void run() {
    final account = BankAccountProxy(RealBankAccount(1000));

    account.withdraw(200);

    account.isLoggedIn = true;
    account.withdraw(200);
    account.withdraw(5000);
  }
}
