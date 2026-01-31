import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/colors.dart';

class UPISetupScreen extends StatefulWidget {
  const UPISetupScreen({Key? key}) : super(key: key);

  @override
  State<UPISetupScreen> createState() => _UPISetupScreenState();
}

class _UPISetupScreenState extends State<UPISetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _upiIdController = TextEditingController();
  String _selectedApp = 'Google Pay';

  final List<String> _upiApps = [
    'Google Pay',
    'PhonePe',
    'Paytm',
    'BHIM UPI',
    'Amazon Pay',
  ];

  bool _isLoading = false;

  @override
  void dispose() {
    _upiIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Setup UPI',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // UPI App selector
              DropdownButtonFormField<String>(
                value: _selectedApp,
                decoration: InputDecoration(
                  labelText: 'Select UPI App',
                  labelStyle: GoogleFonts.poppins(),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: _upiApps.map((app) {
                  return DropdownMenuItem(
                    value: app,
                    child: Text(
                      app,
                      style: GoogleFonts.poppins(),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    if (value != null) _selectedApp = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              // UPI ID input field
              TextFormField(
                controller: _upiIdController,
                decoration: InputDecoration(
                  labelText: 'Enter UPI ID',
                  hintText: 'example@upi',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                style: GoogleFonts.poppins(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your UPI ID';
                  }
                  final pattern = RegExp(r'^[\w.\-]{2,256}@[a-zA-Z]{2,64}$');
                  if (!pattern.hasMatch(value)) {
                    return 'Invalid UPI ID format';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              // Connect button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _connectUPI,
                  child: _isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : Text(
                          'Connect',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Info text
              Text(
                'Your UPI ID will be securely stored and used only for transactions within FJ Rentals.',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[700],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _connectUPI() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    // TODO: Implement actual UPI linking and verification process
    await Future.delayed(const Duration(seconds: 2)); // Simulate network call

    setState(() {
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'UPI ID ${_upiIdController.text} connected successfully!',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );

    Navigator.pop(context, {
      'app': _selectedApp,
      'upiId': _upiIdController.text,
    });
  }
}
