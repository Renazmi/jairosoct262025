class Account {
  final String username;
  final String email;
  final String password;
  final String securityQuestion;
  final String securityAnswer;
  Account({
    required this.username, 
    required this.email, 
    required this.password, 
    required this.securityQuestion, 
    required this.securityAnswer
  });
}

class AccountStore {
  static final List<Account> accounts = [
    // Static default account
    Account(
      username: 'Jai',
      email: 'jai@example.com',
      password: 'Ibe',
      securityQuestion: 'What is your favorite color?',
      securityAnswer: 'blue',
    ),
  ];
} 