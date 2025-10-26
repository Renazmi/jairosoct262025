import 'package:flutter/material.dart';
import 'models/account_store.dart';

class ForgotPasswordUI extends StatefulWidget {
  const ForgotPasswordUI({super.key});

  @override
  State<ForgotPasswordUI> createState() => _ForgotPasswordUIState();
}

class _ForgotPasswordUIState extends State<ForgotPasswordUI> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _securityAnswerController = TextEditingController();

  
  String? _message;
  bool _isLoading = false;
  bool _showPassword = false;
  String? _userPassword;
  String? _userSecurityQuestion;
  String? _selectedSecurityQuestion;

  
  final List<String> _securityQuestions = [
    'What is your favorite color?',
    'What was the name of your first pet?',
    'What city were you born in?',
    'What is your mother\'s maiden name?',
    'What was your first car?',
    'What is your favorite movie?',
    'What is the name of your childhood best friend?',
    'What is your favorite food?',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [
              Color(0xFF5EE6EC),
              Color(0xFF0857C2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with back button
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'Forgot Password',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance the back button
                  ],
                ),
              ),
              
              // Main content
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: _userPassword != null ? _buildPasswordDisplay() : _buildPasswordRecovery(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordRecovery() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          const Icon(
            Icons.lock_reset,
            size: 80,
            color: Color(0xFF0857C2),
          ),
          const SizedBox(height: 20),
          const Text(
            'Forgot Your Password?',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          const Text(
            'Enter your username or email and answer your security question to recover your password.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          
          // Username field
          const Text(
            'Username or Email',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                hintText: 'Enter your username or email',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                prefixIcon: Icon(Icons.person, color: Colors.grey),
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Security question selection (only show if username is entered)
          if (_userSecurityQuestion != null) ...[
            const Text(
              'Select Security Question',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: DropdownButtonFormField<String>(
                value: _selectedSecurityQuestion ?? _userSecurityQuestion,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  prefixIcon: Icon(Icons.security, color: Colors.grey),
                ),
                style: const TextStyle(color: Colors.black87, fontSize: 16),
                dropdownColor: Colors.white,
                items: _securityQuestions.map((String question) {
                  return DropdownMenuItem<String>(
                    value: question,
                    child: Text(
                      question,
                      style: const TextStyle(color: Colors.black87, fontSize: 14),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedSecurityQuestion = newValue;
                  });
                },
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Your Answer',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: TextField(
                controller: _securityAnswerController,
                decoration: const InputDecoration(
                  hintText: 'Enter your answer',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  prefixIcon: Icon(Icons.question_answer, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _verifySecurityAnswer,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0857C2),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : const Text(
                      'Recover Password',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
            ),
          ] else ...[
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _findUser,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0857C2),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : const Text(
                      'Find Account',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
            ),
          ],
          
          if (_message != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red[200]!),
              ),
              child: Text(
                _message!,
                style: TextStyle(color: Colors.red[700]),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPasswordDisplay() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.check_circle,
            size: 100,
            color: Colors.green,
          ),
          const SizedBox(height: 32),
          const Text(
            'Password Found!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Here is your password:',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _showPassword ? _userPassword! : '••••••••',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _showPassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () => setState(() => _showPassword = !_showPassword),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _resetForm,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0857C2),
                    side: const BorderSide(color: Color(0xFF0857C2)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Try Another Account'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0857C2),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Go to Login'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _findUser() {
    if (_usernameController.text.isEmpty) {
      setState(() => _message = 'Please enter your username or email');
      return;
    }

    setState(() {
      _isLoading = true;
      _message = null;
    });

    // Simulate API call delay
    Future.delayed(const Duration(seconds: 1), () {
      // Find user in AccountStore by username or email
      try {
        final input = _usernameController.text.toLowerCase();
        final account = AccountStore.accounts.firstWhere(
          (acc) => acc.username.toLowerCase() == input || acc.email.toLowerCase() == input,
        );
        
        setState(() {
          _userSecurityQuestion = account.securityQuestion;
          _isLoading = false;
        });
      } catch (e) {
        setState(() {
          _message = 'Username or email not found. Please check and try again.';
          _isLoading = false;
        });
      }
    });
  }

  void _verifySecurityAnswer() {
    if (_selectedSecurityQuestion == null) {
      setState(() => _message = 'Please select a security question');
      return;
    }
    if (_securityAnswerController.text.isEmpty) {
      setState(() => _message = 'Please enter your security answer');
      return;
    }

    setState(() {
      _isLoading = true;
      _message = null;
    });

    // Simulate API call delay
    Future.delayed(const Duration(seconds: 1), () {
      try {
        final input = _usernameController.text.toLowerCase();
        final account = AccountStore.accounts.firstWhere(
          (acc) => acc.username.toLowerCase() == input || acc.email.toLowerCase() == input,
        );
        
        // Check if the selected question matches the account's question
        if (account.securityQuestion != _selectedSecurityQuestion) {
          setState(() {
            _message = 'Selected security question does not match your account.';
            _isLoading = false;
          });
          return;
        }
        
        if (account.securityAnswer.toLowerCase() == _securityAnswerController.text.toLowerCase()) {
          setState(() {
            _userPassword = account.password;
            _isLoading = false;
          });
        } else {
          setState(() {
            _message = 'Incorrect security answer. Please try again.';
            _isLoading = false;
          });
        }
      } catch (e) {
        setState(() {
          _message = 'Error verifying answer. Please try again.';
          _isLoading = false;
        });
      }
    });
  }

  void _resetForm() {
    setState(() {
      _usernameController.clear();
      _securityAnswerController.clear();

      _message = null;
      _userPassword = null;
      _userSecurityQuestion = null;
      _selectedSecurityQuestion = null;
      _showPassword = false;
    });
  }


} 