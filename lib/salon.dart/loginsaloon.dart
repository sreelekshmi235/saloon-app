import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saloon_booking/salon.dart/home.dart';
import 'package:saloon_booking/salon.dart/signup.dart';

class SaloonLogin extends StatefulWidget {
  const SaloonLogin({super.key});

  @override
  State<SaloonLogin> createState() => _SaloonLoginState();
}

class _SaloonLoginState extends State<SaloonLogin> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController uname = TextEditingController();
  final TextEditingController pwd = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  Future<bool> _authenticate(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Always true for now
  }

  void _attemptLogin() async {
    if (_formKey.currentState?.validate() != true) return;

    final username = uname.text.trim();

    setState(() => _isLoading = true);
    final success = await _authenticate(username, pwd.text);
    setState(() => _isLoading = false);

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>SaloonHome(username: username,
          password: pwd.text,),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid username or password")),
      );
    }
  }
String? _validateUsername(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Username is required';
  }

  String username = value.trim();

  if (username.length < 4) {
    return 'Username must be at least 4 characters';
  }

  // Allow only letters A–Z and a–z
  final regex = RegExp(r'^[a-zA-Z]+$');
  if (!regex.hasMatch(username)) {
    return 'Username must contain letters only (A–Z)';
  }

  return null;
}


  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'images/assets/logindp.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            opacity: AlwaysStoppedAnimation(0.7)
          ),
          Container(color: Colors.black.withOpacity(0.4)),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  Text(
                    "Login",
                    style: GoogleFonts.eagleLake(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: uname,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: "Username",
                            labelStyle: TextStyle(color: Colors.white),
                            prefixIcon: Icon(Icons.person, color: Colors.white),
                          ),
                          validator: _validateUsername,
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: pwd,
                          obscureText: _obscurePassword,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "Password",
                            labelStyle: const TextStyle(color: Colors.white),
                            prefixIcon:
                                const Icon(Icons.lock, color: Colors.white),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          validator: _validatePassword,
                        ),
                        const SizedBox(height: 40),
                      
               SizedBox(
  width:double.infinity, // full-width button
  height: 55, // increase height
  child: SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.pinkAccent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      elevation: 3,
    ),
    onPressed: _isLoading ? null : _attemptLogin,
    child: _isLoading
        ? const CircularProgressIndicator(color: Colors.white)
        : const Text(
            "Login",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
  ),
),

),
],
                    ),
                  ),
                  SizedBox(height: 20,),
SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.pinkAccent, // same color as Login
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      elevation: 3,
    ),
    onPressed: () {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const Saloonsignup()),
      );
    },
    child: const Text(
      "Sign Up",
      style: TextStyle(
        color: Colors.white,     // white text (same style as Login)
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),
  ],
  ),
  ),
),
        ],
      ),
    );
  }
}
