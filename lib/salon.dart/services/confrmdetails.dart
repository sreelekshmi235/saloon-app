import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saloon_booking/salon.dart/services/confirmpage.dart';

class HairDetails extends StatefulWidget {
  final String? selectedService;

  const HairDetails({
    super.key,
    this.selectedService,
  });

  @override
  State<HairDetails> createState() => _HairDetailsState();
}

class _HairDetailsState extends State<HairDetails> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final genderController = TextEditingController();
  final phoneController = TextEditingController();
  final serviceController = TextEditingController();
  final locationController = TextEditingController();

  String? selectedService;
  String? selectedLocation;

  final List<String> services = [
    'Hair Cut',
    'Hair Styling',
    'Hair Coloring',
    'Hair Wash',
    'Hair Spa',
    'Hair Smoothening',
  ];

  final List<String> locations = [
    'Kadavanthara',
    'Panampilly Nagar',
    'Kochi',
    'Kollam',
    'Trivandrum',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.selectedService != null &&
        services.contains(widget.selectedService)) {
      selectedService = widget.selectedService;
      serviceController.text = widget.selectedService!;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    genderController.dispose();
    phoneController.dispose();
    serviceController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beauty begins with a click'),
        backgroundColor: Colors.pinkAccent.shade100,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _textField(
                controller: nameController,
                label: "Name",
                icon: Icons.person,
              ),

              _textField(
                controller: ageController,
                label: "Age",
                icon: Icons.cake,
                keyboard: TextInputType.number,
              ),

              _textField(
                controller: genderController,
                label: "Gender",
                icon: Icons.wc,
              ),

              _textField(
                controller: phoneController,
                label: "Phone",
                icon: Icons.phone,
                keyboard: TextInputType.phone,
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: selectedService,
                decoration: _decoration("Service", Icons.cut),
                items: services.map((s) {
                  return DropdownMenuItem(value: s, child: Text(s));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedService = value;
                    serviceController.text = value!;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a service" : null,
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: selectedLocation,
                decoration: _decoration("Location", Icons.location_on),
                items: locations.map((l) {
                  return DropdownMenuItem(value: l, child: Text(l));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedLocation = value;
                    locationController.text = value!;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a location" : null,
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final String finalService =
                          selectedService ?? serviceController.text;

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingConfirmationPage(
                            bookingData: {
                              "name": nameController.text,
                              "age": ageController.text,
                              "gender": genderController.text,
                              "phone": phoneController.text,
                              "service": finalService,
                              "location": locationController.text,
                            },
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Confirm Appointment",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ TextField with FULL validation
  Widget _textField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        inputFormatters: label == "Phone"
            ? [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ]
            : label == "Age"
                ? [FilteringTextInputFormatter.digitsOnly]
                : label == "Gender"
                    ? [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]'))]
                    : null,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "$label is required";
          }

          if (label == "Name") {
            if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
              return "Enter a valid name";
            }
            if (value.length < 3) {
              return "Name must be at least 3 characters";
            }
          }

          if (label == "Gender") {
            if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
              return "Gender must contain only letters";
            }
            if (value.length < 3) {
              return "Gender must be at least 3 characters";
            }
          }

          if (label == "Age") {
            final age = int.tryParse(value);
            if (age == null || age < 1 || age > 100) {
              return "Enter age between 1 and 100";
            }
          }

          if (label == "Phone") {
            if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
              return "Enter valid 10-digit phone number";
            }
          }

          return null;
        },
        decoration: _decoration(label, icon),
      ),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }
}
