import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../services/auth_service.dart';
import '../../services/file_service.dart';
import '../../utils/colors.dart';
import '../../models/user_model.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _pageController = PageController();

  // Form controllers
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _addressController = TextEditingController();

  // State variables
  DateTime? _selectedDate;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  int _currentStep = 0;

  // File uploads
  dynamic _aadhaarImage;
  dynamic _licenseImage;
  dynamic _profileImage;

  // Animation controllers
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWeb = kIsWeb;
    final maxWidth = isWeb ? 500.0 : double.infinity;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Create Account', style: GoogleFonts.poppins(color: AppColors.primary, fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Center(
                child: Container(
                  width: maxWidth,
                  padding: EdgeInsets.all(isWeb ? 40 : 20),
                  child: Column(
                    children: [
                      _buildProgressIndicator(),
                      const SizedBox(height: 24),
                      Expanded(
                        child: PageView(
                          controller: _pageController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _buildPersonalInfoStep(),
                            _buildDocumentUploadStep(),
                            _buildAccountSetupStep(),
                          ],
                        ),
                      ),
                      _buildNavigationButtons(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: List.generate(3, (index) {
          final isActive = index <= _currentStep;
          final isCompleted = index < _currentStep;
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: index < 2 ? 8 : 0),
              child: Column(
                children: [
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: isActive ? AppColors.primaryGradient : null,
                      color: isActive ? null : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isCompleted ? Icons.check : [Icons.person, Icons.description, Icons.lock][index],
                      color: isActive ? Colors.white : Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ['Personal', 'Documents', 'Account'][index],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: isActive ? AppColors.primary : Colors.grey.shade600,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPersonalInfoStep() {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Personal Information', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text('Tell us about yourself', style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[600]), textAlign: TextAlign.center),
            const SizedBox(height: 32),
            
            // Profile picture upload
            Center(
              child: GestureDetector(
                onTap: _pickProfileImage,
                child: Container(
                  height: 120, width: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: _profileImage != null ? null : AppColors.primaryGradient,
                    border: Border.all(color: AppColors.primary, width: 3),
                  ),
                  child: _profileImage == null ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.camera_alt, color: Colors.white, size: 30),
                      const SizedBox(height: 4),
                      Text('Add Photo', style: GoogleFonts.poppins(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                    ],
                  ) : null,
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            _buildTextField(controller: _fullNameController, label: 'Full Name', icon: Icons.person_outline, validator: (value) {
              if (value?.isEmpty ?? true) return 'Full name is required';
              if (value!.length < 2) return 'Name must be at least 2 characters';
              return null;
            }),
            const SizedBox(height: 16),
            
            _buildTextField(controller: _mobileController, label: 'Mobile Number', icon: Icons.phone_outlined, keyboardType: TextInputType.phone, validator: (value) {
              if (value?.isEmpty ?? true) return 'Mobile number is required';
              if (value!.length != 10) return 'Enter a valid 10-digit number';
              return null;
            }),
            const SizedBox(height: 16),
            
            _buildTextField(controller: _addressController, label: 'Full Address', icon: Icons.location_on_outlined, maxLines: 3, validator: (value) {
              if (value?.isEmpty ?? true) return 'Address is required';
              return null;
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentUploadStep() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Document Verification', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text('Upload your documents for verification', style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[600]), textAlign: TextAlign.center),
          const SizedBox(height: 32),
          
          _buildDocumentUploadCard(title: 'Aadhaar Card', subtitle: 'Upload front side', icon: Icons.credit_card, image: _aadhaarImage, onTap: () => _pickDocument('aadhaar')),
          const SizedBox(height: 20),
          _buildDocumentUploadCard(title: 'Driving License', subtitle: 'Upload valid license', icon: Icons.drive_eta, image: _licenseImage, onTap: () => _pickDocument('license')),
        ],
      ),
    );
  }

  Widget _buildAccountSetupStep() {
    return Form(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Account Setup', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text('Create your login credentials', style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[600]), textAlign: TextAlign.center),
            const SizedBox(height: 32),
            
            _buildTextField(controller: _emailController, label: 'Email Address', icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress, validator: (value) {
              if (value?.isEmpty ?? true) return 'Email is required';
              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value!)) return 'Enter a valid email';
              return null;
            }),
            const SizedBox(height: 16),
            
            _buildTextField(controller: _passwordController, label: 'Password', icon: Icons.lock_outline, obscureText: _obscurePassword, suffixIcon: IconButton(
              icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            ), validator: (value) {
              if (value?.isEmpty ?? true) return 'Password is required';
              if (value!.length < 6) return 'Password must be at least 6 characters';
              return null;
            }),
            const SizedBox(height: 16),
            
            _buildTextField(controller: _confirmPasswordController, label: 'Confirm Password', icon: Icons.lock_outline, obscureText: _obscureConfirmPassword, suffixIcon: IconButton(
              icon: Icon(_obscureConfirmPassword ? Icons.visibility : Icons.visibility_off),
              onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
            ), validator: (value) {
              if (value?.isEmpty ?? true) return 'Please confirm your password';
              if (value != _passwordController.text) return 'Passwords do not match';
              return null;
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.primary),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
      ),
    );
  }

  Widget _buildDocumentUploadCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required dynamic image,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: image != null ? Colors.green.shade300 : Colors.grey.shade300, width: 2),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: image != null ? Colors.green.shade100 : AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(image != null ? Icons.check : icon, color: image != null ? Colors.green.shade600 : AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
                  Text(subtitle, style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
                ],
              ),
            ),
            const Icon(Icons.upload_file, color: AppColors.primary),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          if (_currentStep > 0) ...[
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  setState(() => _currentStep--);
                  _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text('Previous', style: GoogleFonts.poppins(color: AppColors.primary, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            flex: _currentStep == 0 ? 1 : 2,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handleNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(_currentStep == 2 ? 'Create Account' : 'Next', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickProfileImage() async {
    // Implement image picker logic using FileService
    // For now, just mark as uploaded
    setState(() {
      _profileImage = 'profile_image_path';
    });
  }

  Future<void> _pickDocument(String type) async {
    // Implement document picker logic using FileService
    // For now, just mark as uploaded
    setState(() {
      if (type == 'aadhaar') {
        _aadhaarImage = 'aadhaar_image_path';
      } else if (type == 'license') {
        _licenseImage = 'license_image_path';
      }
    });
  }

  void _handleNext() async {
    if (_currentStep < 2) {
      if (_currentStep == 0 && _formKey.currentState!.validate()) {
        setState(() => _currentStep++);
        _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      } else if (_currentStep == 1) {
        setState(() => _currentStep++);
        _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      }
    } else {
      // Create account
      _createAccount();
    }
  }

  Future<void> _createAccount() async {
    setState(() => _isLoading = true);
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      
      // Create user with email and password (local storage)
      await authService.createUserWithEmailAndPassword(_emailController.text, _passwordController.text);
      
      // Create user model and save to local storage
      final userModel = UserModel(
        uid: authService.currentUser!.uid,
        fullName: _fullNameController.text,
        email: _emailController.text,
        mobile: _mobileController.text,
        dateOfBirth: _selectedDate ?? DateTime.now(),
        address: _addressController.text,
        isVerified: false,
        createdAt: DateTime.now(),
        password: _passwordController.text, // Store password for local auth
      );
      
      await authService.saveUserData(userModel);
      
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _addressController.dispose();
    _pageController.dispose();
    super.dispose();
  }
}
