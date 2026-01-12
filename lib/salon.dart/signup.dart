import 'package:easy_radio/easy_radio.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saloon_booking/salon.dart/loginsaloon.dart'; // Correct import for login page

class Saloonsignup extends StatefulWidget {
  const Saloonsignup({super.key});

  @override
  State<Saloonsignup> createState() => _SaloonsignupState();
}

class _SaloonsignupState extends State<Saloonsignup> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final nameController = TextEditingController();
  final locationController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();
  final emailController = TextEditingController();

  int? _genderValue;
  int? _ageValue;

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.pink.shade50,
      hintText: hint,
      hintStyle: TextStyle(color: Colors.pink.shade300),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.pink.shade200),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.pink.shade200, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.pink, width: 2),
      ),
    );
  }

  Widget _sectionContainer({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(top: 10, bottom: 20),
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.pink.shade200, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.pink)),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  // ✅ Validation logic with navigation
  void _validateAndSubmit() {
    if (_formKey.currentState!.validate()) {
      if (_genderValue == null || _ageValue == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select both Age and Gender'),
            backgroundColor: Colors.redAccent,
          ),
        );
      } else {
        // ✅ All conditions passed
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Signup successful! Redirecting to Login... 🎉',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.green,
          ),
        );

        // 🔹 Navigate to Login Page after a short delay
        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const SaloonLogin()),
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Sign up',
                  style: GoogleFonts.eagleLake(
                    color: Colors.pink,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Center(
                child: Text(
                  'Step in, sign up, Glow on',
                  style: GoogleFonts.eagleLake(
                    color: Colors.pink,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Form fields
              TextFormField(
                controller: nameController,
                decoration: _inputDecoration('Full name'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your full name' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: locationController,
                decoration: _inputDecoration('Location'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your location' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: _inputDecoration('Phone number'),
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter phone number';
                  if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                    return 'Enter a valid 10-digit number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: cityController,
                decoration: _inputDecoration('City'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your city' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _inputDecoration('Email'),
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter email';
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$')
                      .hasMatch(value)) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // 🔹 Age Section
              _sectionContainer(
                title: 'Age:',
                child: Row(
                  children: [
                    EasyRadio(
                      value: 1,
                      groupValue: _ageValue,
                      onChanged: (value) =>
                          setState(() => _ageValue = value),
                    ),
                    const SizedBox(width: 5),
                    const Text('Below 18'),
                    const SizedBox(width: 15),
                    EasyRadio(
                      value: 2,
                      groupValue: _ageValue,
                      onChanged: (value) =>
                          setState(() => _ageValue = value),
                    ),
                    const SizedBox(width: 5),
                    const Text('18-35'),
                    const SizedBox(width: 15),
                    EasyRadio(
                      value: 3,
                      groupValue: _ageValue,
                      onChanged: (value) =>
                          setState(() => _ageValue = value),
                    ),
                    const SizedBox(width: 5),
                    const Text('Above 35'),
                  ],
                ),
              ),

              // 🔹 Gender Section
              _sectionContainer(
                title: 'Gender:',
                child: Row(
                  children: [
                    EasyRadio(
                      value: 1,
                      groupValue: _genderValue,
                      onChanged: (value) =>
                          setState(() => _genderValue = value),
                    ),
                    const SizedBox(width: 10),
                    const Text('Male'),
                    const SizedBox(width: 15),
                    EasyRadio(
                      value: 2,
                      groupValue: _genderValue,
                      onChanged: (value) =>
                          setState(() => _genderValue = value),
                    ),
                    const SizedBox(width: 10),
                    const Text('Female'),
                    const SizedBox(width: 15),
                    EasyRadio(
                      value: 3,
                      groupValue: _genderValue,
                      onChanged: (value) =>
                          setState(() => _genderValue = value),
                    ),
                    const SizedBox(width: 10),
                    const Text('Others'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: ElevatedButton(
                  onPressed: _validateAndSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    padding: const EdgeInsets.symmetric(
                        vertical: 18, horizontal: 40),
                  ),
                  child: const Text(
                    'Submit',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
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



