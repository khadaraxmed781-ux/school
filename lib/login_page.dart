import 'package:flutter/material.dart';

// Bogga loogu talagalay in lagu tijaabiyo gudbista (Dashboard Page)
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_outline, color: Colors.green, size: 80),
              const SizedBox(height: 20),
              Text(
                'SUCCESS! You have moved to the Dashboard.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green.shade700),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  // Ku noqo bogga gelitaanka
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Go Back to Login', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Bogga Gelitaanka (Login Page) - Naqshad Casri ah
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Furaha caalamiga ah ee foomka si loo hubiyo xaaladiisa
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Calaamad u xakamaynta badhanka
  bool _isLoading = false;

  // Xaaladda aragga furaha (Hide/Show password)
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Shaqada baaritaanka Furaha (Password Validation Logic)
  // Shuruudaha: 8 xaraf, xaraf weyn, xaraf yar, tiro, iyo calaamad gaar ah.
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required.'; 
    }
    
    if (value.length < 8) {
      return 'Password must be at least 8 characters long.'; 
    }

    final bool hasUppercase = value.contains(RegExp(r'[A-Z]'));
    final bool hasLowercase = value.contains(RegExp(r'[a-z]'));
    final bool hasDigit = value.contains(RegExp(r'[0-9]'));
    final bool hasSpecialChar = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    if (!hasUppercase || !hasLowercase || !hasDigit || !hasSpecialChar) {
      return 'Must contain Uppercase, Lowercase, Number, and Special Character.'; 
    }

    return null; // Sax
  }

  // Shaqada baaritaanka Emailka (Email Validation Logic)
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email address is required.'; 
    }
    
    if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9._%+-]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value)) {
      return 'Please enter a valid email address.'; 
    }
    return null; // Sax
  }

  // Shaqada la fulinayo marka la riixo 'Login'
  void _handleLogin() async {
    // Xannib badhanka inta lagu jiro hubinta
    if (_isLoading) return;
    
    setState(() {
      _isLoading = true;
    });

    // Kaliya gudub haddii foomku si buuxda u sax yahay.
    final bool isValid = _formKey.currentState!.validate();
    print('Validation Result: $isValid'); 

    if (isValid) {
      // Hadii validation-ku guuleysto
      
      // Halkan waxaa la samaynayaa isku xirka database-ka ama API-da.
      try {
        // Tusaale ahaan: Sug xaqiijinta xogta
        await Future.delayed(const Duration(seconds: 2)); 

        // Guur haddii xaqiijintu guuleysato
        if (mounted) {
          // Waxaan u isticmaalay pushReplacement si loo xiro bogga Login-ka
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const DashboardPage()),
          );
        }
      } catch (e) {
        // Xakamaynta Khaladka Authentication-ka
        if (mounted) {
           ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Login Failed: ${e.toString()}')),
           );
        }
      }
      
    } else {
      // Hadii validation-ku fashilmo:
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('ERROR: Please correct the form errors and fill all required fields.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
    
    // Fur badhanka mar kale haddii uusan guurin (ama haddii uu khalad yimaado)
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Midabka ugu muhiimsan ee app-ka
    const Color primaryColor = Color(0xFF1A237E); // Deep Indigo
    const Color accentColor = Color(0xFF673AB7); // Deep Purple

    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        title: const Text("Modern Login"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Ciwaanka iyo Astaanta
              const Icon(
                Icons.security_rounded, 
                color: Colors.white, 
                size: 80
              ),
              const SizedBox(height: 10),
              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),

              // Qaabka kaadhka (Login Card)
              Card(
                elevation: 15,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Form(
                    key: _formKey, 
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        // Email Field
                        TextFormField(
                          controller: _emailController, 
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'Email Address',
                            hintText: 'user@domain.com',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: accentColor, width: 2),
                            ),
                          ),
                          validator: _validateEmail, 
                        ),
                        
                        const SizedBox(height: 25),

                        // Password Field
                        TextFormField(
                          controller: _passwordController, 
                          obscureText: !_isPasswordVisible, 
                          decoration: InputDecoration(
                            labelText: 'Password',
                            hintText: 'Enter your secure password',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: accentColor, width: 2),
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                color: primaryColor,
                              ),
                              onPressed: () {
                                setState(() {
                                  _isPasswordVisible = !_isPasswordVisible;
                                });
                              },
                            ),
                          ),
                          validator: _validatePassword, 
                        ),

                        const SizedBox(height: 35),

                        // Login Button
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 10,
                          ),
                          onPressed: _isLoading ? null : _handleLogin, 
                          child: _isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 3,
                                  ),
                                )
                              : const Text(
                                  "Login Securely",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                        ),
                        
                        const SizedBox(height: 20),

                        // Forgotten Password Link
                        TextButton(
                          onPressed: () {
                            // Halkan waxaad ku dari kartaa shaashadda dib u dejinta furaha
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Forgot Password feature is coming soon!')),
                            );
                          },
                          child: Text(
                            "Forgot Password?",
                            style: TextStyle(color: accentColor, fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
