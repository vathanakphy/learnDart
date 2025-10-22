class BankAccount {
  // TODO
  int accountId;
  double _balance;
  String username;

  BankAccount(this.accountId, this.username) : this._balance = 0.0;

  double get balance => this._balance;

  double withdraw(double amount) {
    if (amount <= 0) throw Exception("Invalid Amount Input");
    if (amount > this._balance)
      throw Exception("Insufficient balance for withdrawal!");
    this._balance -= amount;
    return amount;
  }

  void credit(double amount) {
    if (amount <= 0) throw Exception("Invalid Amount Input");
    this._balance += amount;
  }
}

class Bank {
  // TODO
  String name;
  List<BankAccount> bankAccounts = [];
  Bank({required this.name});

  BankAccount createAccount(int accountId, String accounOwner) {
    if (isAccountIdExists(accountId))
      throw Exception("Account with ID $accountId already exists!");
    BankAccount account = BankAccount(accountId, accounOwner);
    bankAccounts.add(account);
    return account;
  }

  bool isAccountIdExists(int accountId) {
    for (BankAccount account in bankAccounts) {
      if (accountId == account.accountId) {
        return true;
      }
    }
    return false;
  }
}

void main() {
  Bank myBank = Bank(name: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  print(ronanAccount.balance); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }
}
