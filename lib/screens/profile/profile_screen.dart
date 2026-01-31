import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_settings_ui/flutter_settings_ui.dart';

import '../../services/auth_service.dart';
import '../../utils/colors.dart';
import '../../widgets/profile_stats_card.dart';
import '../../widgets/verification_status_card.dart';
import 'edit_profile_screen.dart';
import 'document_verification_screen.dart';
import '../payments/payment_methods_screen.dart';
import '../support/help_center_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _bounceController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _bounceAnimation;

  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  bool _locationEnabled = true;
  String _selectedLanguage = 'English';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: const Interval(0.0, 0.6, curve: Curves.easeOut)),
    );

    _slideAnimation = Tween<double>(begin: 50.0, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic)),
    );

    _bounceAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.elasticOut),
    );

    _animationController.forward();
    _bounceController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthService>(context).currentUser; // Ensure this returns your custom user model
    final isWeb = kIsWeb;

    final profileImage = user?.profileImageUrl ?? '';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: Transform.translate(
              offset: Offset(0, _slideAnimation.value),
              child: CustomScrollView(
                slivers: [
                  _buildProfileAppBar(user, profileImage),
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        _buildProfileStats(),
                        const SizedBox(height: 24),
                        _buildVerificationStatus(user),
                        const SizedBox(height: 24),
                        _buildQuickActions(),
                        const SizedBox(height: 24),
                        _buildSettingsSection(),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  SliverAppBar _buildProfileAppBar(dynamic user, String profileImage) {
    return SliverAppBar(
      expandedHeight: 280,
      floating: false,
      pinned: true,
      backgroundColor: AppColors.primary,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary,
                AppColors.primaryDark,
                AppColors.primary.withOpacity(0.8),
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 60),
                ScaleTransition(
                  scale: _bounceAnimation,
                  child: GestureDetector(
                    onTap: _showProfilePictureOptions,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        backgroundImage:
                            profileImage.isNotEmpty ? NetworkImage(profileImage) : null,
                        child: profileImage.isEmpty
                            ? Text(
                                user?.fullName?.substring(0, 1).toUpperCase() ?? 'U',
                                style: GoogleFonts.poppins(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  user?.fullName ?? 'Guest User',
                  style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  user?.email ?? 'guest@fjrentals.com',
                  style: GoogleFonts.poppins(fontSize: 14, color: Colors.white.withOpacity(0.9)),
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const EditProfileScreen()));
                    },
                    icon: const Icon(Icons.edit, color: Colors.white, size: 16),
                    label: Text(
                      'Edit Profile',
                      style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: Colors.white),
          onPressed: () {
            // TODO: Show notifications
          },
        ),
        IconButton(icon: const Icon(Icons.more_vert, color: Colors.white), onPressed: _showMoreOptions),
      ],
    );
  }

  Widget _buildProfileStats() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: ProfileStatsCard(
              title: 'Total Trips',
              value: '24',
              icon: Icons.electric_bike,
              color: Colors.blue,
              onTap: () {
                // Navigate to trip history
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ProfileStatsCard(
              title: 'Distance',
              value: '342 km',
              icon: Icons.route,
              color: Colors.green,
              onTap: () {
                // Show distance analytics
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ProfileStatsCard(
              title: 'CO₂ Saved',
              value: '28.5 kg',
              icon: Icons.eco,
              color: Colors.orange,
              onTap: () {
                // Show environmental impact
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerificationStatus(dynamic user) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: VerificationStatusCard(
        isVerified: user?.isVerified ?? false,
        onVerifyPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const DocumentVerificationScreen()));
        },
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      /*{
        'title': 'Payment Methods',
        'subtitle': 'Manage cards & UPI',
        'icon': Icons.payment,
        'color': Colors.purple,
        'onTap': () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const PaymentMethodsScreen())),
      },*/
      {
        'title': 'Trip History',
        'subtitle': 'View all rentals',
        'icon': Icons.history,
        'color': Colors.blue,
        'onTap': () {
          Navigator.pop(context); // Go back to My Rentals
        },
      },
      {
        'title': 'Help Center',
        'subtitle': 'FAQs & Support',
        'icon': Icons.help_center,
        'color': Colors.green,
        'onTap': () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const HelpCenterScreen())),
      },
      {
        'title': 'Referrals',
        'subtitle': 'Invite & earn',
        'icon': Icons.card_giftcard,
        'color': Colors.orange,
        'onTap': () {
          // TODO: Implement referrals
        },
      },
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Quick Actions',
              style: GoogleFonts.poppins(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 16),
          ...actions.map(
            (action) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 5))
                ],
              ),
              child: ListTile(
                onTap: action['onTap'] as VoidCallback,
                contentPadding: const EdgeInsets.all(16),
                leading: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: (action['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(action['icon'] as IconData,
                      color: action['color'] as Color, size: 24),
                ),
                title: Text(action['title'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87)),
                subtitle: Text(action['subtitle'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: Colors.grey[600])),
                trailing:
                    const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 15,
                offset: const Offset(0, 5))
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
              padding: const EdgeInsets.all(20),
              child: Text('App Settings',
                  style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87))),
          SettingsList(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            sections: [
              SettingsSection(title: const Text(''), tiles: [
                SettingsTile.switchTile(
                  initialValue: _isDarkMode,
                  leading: Icon(_isDarkMode ? Icons.dark_mode : Icons.light_mode,
                      color: AppColors.primary),
                  title: Text('Dark Mode',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                  description: Text('Switch between light and dark theme',
                      style:
                          GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600])),
                  onToggle: (bool value) {
                    setState(() {
                      _isDarkMode = value;
                    });
                    // TODO: Implement theme switching
                  },
                ),
                SettingsTile.switchTile(
                  initialValue: _notificationsEnabled,
                  leading: Icon(
                      _notificationsEnabled
                          ? Icons.notifications_active
                          : Icons.notifications_off,
                      color: AppColors.primary),
                  title: Text('Push Notifications',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                  description: Text('Receive updates about your trips',
                      style:
                          GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600])),
                  onToggle: (bool value) {
                    setState(() {
                      _notificationsEnabled = value;
                    });
                    // TODO: Update notification preferences
                  },
                ),
                SettingsTile.switchTile(
                  initialValue: _locationEnabled,
                  leading: Icon(
                      _locationEnabled ? Icons.location_on : Icons.location_off,
                      color: AppColors.primary),
                  title: Text('Location Services',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                  description: Text('Allow location tracking for better service',
                      style:
                          GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600])),
                  onToggle: (bool value) {
                    setState(() {
                      _locationEnabled = value;
                    });
                    // TODO: Update location permissions
                  },
                ),
                SettingsTile.navigation(
                  leading: const Icon(Icons.language, color: AppColors.primary),
                  title: Text('Language',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                  value: Text(_selectedLanguage,
                      style: GoogleFonts.poppins(color: Colors.grey[600])),
                  onPressed: (context) => _showLanguageSelector(context),
                ),
                SettingsTile.navigation(
                  leading:
                      const Icon(Icons.privacy_tip_outlined, color: AppColors.primary),
                  title: Text('Privacy Policy',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                  onPressed: (context) {
                    // TODO: Show privacy policy
                  },
                ),
                SettingsTile.navigation(
                  leading: const Icon(Icons.description_outlined, color: AppColors.primary),
                  title: Text('Terms of Service',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                  onPressed: (context) {
                    // TODO: Show terms of service
                  },
                ),
                SettingsTile.navigation(
                  leading: const Icon(Icons.star_outline, color: AppColors.primary),
                  title: Text('Rate FJ Rentals',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                  description: Text('Help us improve the app',
                      style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600])),
                  onPressed: (context) {
                    // TODO: Open app store for rating
                  },
                ),
                SettingsTile.navigation(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: Text('Sign Out',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500, color: Colors.red)),
                  onPressed: (context) => _showSignOutDialog(),
                ),
              ]),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
                child: Text('FJ Rentals v1.0.0',
                    style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]))),
          ),
        ],
      ),
    );
  }

  void _showProfilePictureOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration:
            const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Text('Change Profile Picture',
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: AppColors.primary),
              title: Text('Take Photo', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Open camera
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: AppColors.primary),
              title: Text('Choose from Gallery', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Open gallery
              },
            ),
            if (Provider.of<AuthService>(context, listen: false).currentUser?.profileImageUrl != null)
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: Text('Remove Photo',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Remove profile picture
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration:
            const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.share, color: AppColors.primary),
              title: Text('Share Profile', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Share profile
              },
            ),
            ListTile(
              leading: const Icon(Icons.security, color: AppColors.primary),
              title: Text('Account Security', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Show security settings
              },
            ),
            ListTile(
              leading: const Icon(Icons.download, color: AppColors.primary),
              title: Text('Export Data', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Export user data
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageSelector(BuildContext context) {
    final languages = [
      'English',
      'हिन्दी (Hindi)',
      'മലയാളം (Malayalam)',
      'தமிழ் (Tamil)',
      'বাংলা (Bengali)',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration:
            const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Text('Select Language', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ...languages.map(
              (language) => ListTile(
                title: Text(language, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                trailing: _selectedLanguage == language ? const Icon(Icons.check, color: AppColors.primary) : null,
                onTap: () {
                  setState(() => _selectedLanguage = language);
                  Navigator.pop(context);
                  // TODO: Update app language dynamically
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSignOutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Sign Out', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        content:
            Text('Are you sure you want to sign out of FJ Rentals?', style: GoogleFonts.poppins()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: GoogleFonts.poppins(color: Colors.grey[600])),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                await Provider.of<AuthService>(context, listen: false).signOut();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error signing out: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: Text('Sign Out', style: GoogleFonts.poppins(color: Colors.red, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _bounceController.dispose();
    super.dispose();
  }
}
