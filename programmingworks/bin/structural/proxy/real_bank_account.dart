import 'bank_account.dart';

class RealBankAccount implements BankAccount {
  double _balance;

  RealBankAccount(this._balance);

  @override
  void withdraw(double amount) {
    if (amount > _balance) {
      print('Mablag\' yetarli emas. Balans: $_balance');
      return;
    }
    _balance -= amount;
    print('$amount yechildi. Qoldiq: $_balance');
  }
}
