import 'bank_account.dart';
import 'real_bank_account.dart';

class BankAccountProxy implements BankAccount {
  final RealBankAccount _account;
  bool isLoggedIn = false;

  BankAccountProxy(this._account);

  @override
  void withdraw(double amount) {
    print('Pul yechishga urinish: $amount');
    if (!isLoggedIn) {
      print('Rad etildi: foydalanuvchi tizimga kirmagan');
      return;
    }
    _account.withdraw(amount);
  }
}
