import 'package:flutter/material.dart';
import 'models/account_store.dart';
import 'services/shared_preferences_service.dart';
import 'services/firebase_service.dart';



class CreateAccountUI extends StatefulWidget {
  const CreateAccountUI({super.key});

  @override
  State<CreateAccountUI> createState() => _CreateAccountUIState();
}

class _CreateAccountUIState extends State<CreateAccountUI> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _securityAnswerController = TextEditingController();
  String? _message;
  String _selectedSecurityQuestion = 'What is your favorite color?';
  bool _showPassword = false;
  bool _isLoading = false;
  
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

  Future<void> _createAccount() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        _message = null;
      });

      try {
        // Create account with Firebase Authentication
        final firebaseService = FirebaseService();
        final userCredential = await firebaseService.signUpWithEmail(
          email: _emailController.text,
          password: _passwordController.text,
          username: _usernameController.text,
          securityQuestion: _selectedSecurityQuestion,
          securityAnswer: _securityAnswerController.text.toLowerCase(),
        );

        if (userCredential != null) {
          // Also store in SharedPreferences for local compatibility
          await SharedPreferencesService.registerUser(
            username: _usernameController.text,
            email: _emailController.text,
            password: _passwordController.text,
            securityQuestion: _selectedSecurityQuestion,
            securityAnswer: _securityAnswerController.text.toLowerCase(),
          );

          // Add to local store for compatibility
          AccountStore.accounts.add(Account(
            username: _usernameController.text,
            email: _emailController.text,
            password: _passwordController.text,
            securityQuestion: _selectedSecurityQuestion,
            securityAnswer: _securityAnswerController.text.toLowerCase(),
          ));
          
          setState(() {
            _message = 'Account created successfully! Please check your email for verification link before signing in.';
          });

          // Clear form after successful registration
          Future.delayed(const Duration(seconds: 3), () {
            _usernameController.clear();
            _emailController.clear();
            _passwordController.clear();
            _confirmPasswordController.clear();
            _securityAnswerController.clear();
            _selectedSecurityQuestion = 'What is your favorite color?';
            setState(() {
              _isLoading = false;
            });
          });
        } else {
          setState(() {
            _message = 'Failed to create account. Please try again.';
            _isLoading = false;
          });
        }
      } catch (e) {
        setState(() {
          _message = 'Error: ${e.toString()}';
          _isLoading = false;
        });
      }
    }
  }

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
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Text(
                          'Create Account',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 48), // Balance the back button
                    ],
                  ),
                ),
                
                // Profile Icon
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: const Icon(
                    Icons.person_add_rounded,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Form Container
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 20),
                          const Text(
                            'Join Us Today',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Create your account to get started',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 32),
                          
                          // Username Field
                          _buildInputField(
                            controller: _usernameController,
                            label: 'Username',
                            hint: 'Enter your username',
                            icon: Icons.person,
                            validator: (value) {
                              if (value?.isEmpty == true) return 'Please enter your username';
                              if (value!.length < 3) return 'Username must be at least 3 characters';
                              return null;
                            },
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Email Field
                          _buildInputField(
                            controller: _emailController,
                            label: 'Email Address',
                            hint: 'Enter your email address',
                            icon: Icons.email,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value?.isEmpty == true) return 'Please enter your email';
                              if (!value!.contains('@')) return 'Please enter a valid email';
                              return null;
                            },
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Password Field
                          _buildPasswordField(),
                          
                          const SizedBox(height: 20),
                          
                          // Confirm Password Field
                          _buildInputField(
                            controller: _confirmPasswordController,
                            label: 'Confirm Password',
                            hint: 'Re-enter your password',
                            icon: Icons.lock,
                            isPassword: true,
                            validator: (value) {
                              if (value?.isEmpty == true) return 'Please confirm your password';
                              if (value != _passwordController.text) return 'Passwords do not match';
                              return null;
                            },
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Security Question Field
                          const Text(
                            'Security Question',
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
                              value: _selectedSecurityQuestion,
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
                                  _selectedSecurityQuestion = newValue!;
                                });
                              },
                            ),
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Security Answer Field
                          _buildInputField(
                            controller: _securityAnswerController,
                            label: 'Security Answer',
                            hint: 'Enter your answer',
                            icon: Icons.question_answer,
                            validator: (value) => value?.isEmpty == true ? 'Please enter your security answer' : null,
                          ),
                          
                          const SizedBox(height: 32),
                          
                                                  // Create Account Button
                        ElevatedButton(
                          onPressed: _isLoading ? null : _createAccount,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0857C2),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 2,
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : const Text(
                                  'Create Account',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                          
                          const SizedBox(height: 16),
                          
                          // Login Link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Already have an account? ',
                                style: TextStyle(color: Colors.black54),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: const Text(
                                  'Sign In',
                                  style: TextStyle(
                                    color: Color(0xFF0857C2),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          if (_message != null) ...[
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.green[50],
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.green[200]!),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    _message!,
                                    style: TextStyle(color: Colors.green[700]),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  // Removed email verification functionality since we're using SharedPreferences
                                ],
                              ),
                            ),
                          ],
                          
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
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
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            validator: validator,
            obscureText: isPassword ? !_showPassword : false,
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              prefixIcon: Icon(icon, color: Colors.grey),
              suffixIcon: isPassword ? IconButton(
                icon: Icon(
                  _showPassword ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: () => setState(() => _showPassword = !_showPassword),
              ) : null,
            ),
            style: const TextStyle(color: Colors.black87, fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Password',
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
          child: TextFormField(
            controller: _passwordController,
            obscureText: !_showPassword,
            validator: (value) {
              if (value?.isEmpty == true) return 'Please enter your password';
              if (value!.length < 6) return 'Password must be at least 6 characters';
              return null;
            },
            decoration: InputDecoration(
              hintText: 'Enter your password',
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              prefixIcon: const Icon(Icons.lock, color: Colors.grey),
              suffixIcon: IconButton(
                icon: Icon(
                  _showPassword ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: () => setState(() => _showPassword = !_showPassword),
              ),
            ),
            style: const TextStyle(color: Colors.black87, fontSize: 16),
          ),
        ),
      ],
    );
  }
} 