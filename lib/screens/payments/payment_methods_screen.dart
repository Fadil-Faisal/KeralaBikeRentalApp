/*import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

import '../../utils/colors.dart';
import '../../widgets/payment_card_widget.dart';
import '../../widgets/payment_method_tile.dart';
import '../../models/payment_method_model.dart';
import 'add_card_screen.dart';
import 'upi_setup_screen.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({Key? key}) : super(key: key);

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _cardFlipController;
  late AnimationController _slideController;
  
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _cardFlipAnimation;

  int _selectedCardIndex = 0;
  bool _showCardBack = false;
  
  // Sample payment methods data
  final List<PaymentMethodModel> _paymentMethods = [
    PaymentMethodModel(
      id: '1',
      type: PaymentMethodType.creditCard,
      cardNumber: '4532 1234 5678 9012',
      cardHolderName: 'John Doe',
      expiryDate: '12/26',
      cvv: '123',
      cardBrand: 'Visa',
      isDefault: true,
      cardColor: const LinearGradient(
        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    PaymentMethodModel(
      id: '2',
      type: PaymentMethodType.debitCard,
      cardNumber: '5105 1051 0510 5100',
      cardHolderName: 'John Doe',
      expiryDate: '09/25',
      cvv: '456',
      cardBrand: 'Mastercard',
      isDefault: false,
      cardColor: const LinearGradient(
        colors: [Color(0xFFEC4899), Color(0xFFF97316)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ];

  final List<Map<String, dynamic>> _upiMethods = [
    {
      'name': 'Google Pay',
      'icon': Icons.payment,
      'color': Colors.blue,
      'upiId': 'john.doe@okaxis',
      'isConnected': true,
    },
    {
      'name': 'PhonePe',
      'icon': Icons.phone_android,
      'color': Colors.purple,
      'upiId': 'john.doe@ybl',
      'isConnected': true,
    },
    {
      'name': 'Paytm',
      'icon': Icons.account_balance_wallet,
      'color': Colors.indigo,
      'upiId': '',
      'isConnected': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _cardFlipController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<double>(
      begin: 50.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic),
    ));

    _cardFlipAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _cardFlipController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Payment Methods',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: _showHelpDialog,
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: Transform.translate(
              offset: Offset(0, _slideAnimation.value),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    
                    // Credit/Debit Cards Section
                    _buildCardsSection(),
                    
                    const SizedBox(height: 32),
                    
                    // UPI Methods Section
                    _buildUPISection(),
                    
                    const SizedBox(height: 32),
                    
                    // Digital Wallets Section
                    _buildWalletsSection(),
                    
                    const SizedBox(height: 32),
                    
                    // Security Info
                    _buildSecurityInfo(),
                    
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: _buildAddPaymentFAB(),
    );
  }

  Widget _buildCardsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Cards',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddCardScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.add, color: AppColors.primary, size: 18),
                label: Text(
                  'Add Card',
                  style: GoogleFonts.poppins(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Card carousel
        if (_paymentMethods.isNotEmpty) ...[
          SizedBox(
            height: 200,
            child: PageView.builder(
              itemCount: _paymentMethods.length,
              onPageChanged: (index) {
                setState(() {
                  _selectedCardIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final card = _paymentMethods[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: GestureDetector(
                    onTap: () => _flipCard(),
                    child: AnimatedBuilder(
                      animation: _cardFlipAnimation,
                      builder: (context, child) {
                        return Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.001)
                            ..rotateY(_cardFlipAnimation.value * 3.14159),
                          child: _cardFlipAnimation.value < 0.5
                              ? PaymentCardWidget(
                                  paymentMethod: card,
                                  showBack: false,
                                )
                              : Transform(
                                  alignment: Alignment.center,
                                  transform: Matrix4.identity()..rotateY(3.14159),
                                  child: PaymentCardWidget(
                                    paymentMethod: card,
                                    showBack: true,
                                  ),
                                ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Card indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _paymentMethods.asMap().entries.map((entry) {
              return Container(
                width: _selectedCardIndex == entry.key ? 12 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: _selectedCardIndex == entry.key
                      ? AppColors.primary
                      : Colors.grey.shade300,
                ),
              );
            }).toList(),
          ),
        ] else ...[
          _buildEmptyCardsState(),
        ],
      ],
    );
  }

  Widget _buildEmptyCardsState() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.credit_card,
              size: 32,
              color: Colors.grey.shade600,
            ),
          ),
          
          const SizedBox(height: 16),
          
          Text(
            'No Cards Added',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          
          const SizedBox(height: 8),
          
          Text(
            'Add your credit or debit card for\nfaster payments',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 16),
          
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddCardScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.add, color: Colors.white),
            label: Text(
              'Add Card',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUPISection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'UPI',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const UPISetupScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.qr_code, color: AppColors.primary, size: 18),
                label: Text(
                  'Setup UPI',
                  style: GoogleFonts.poppins(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        ..._upiMethods.map((upi) => PaymentMethodTile(
              title: upi['name'],
              subtitle: upi['isConnected'] 
                  ? upi['upiId'] 
                  : 'Tap to connect',
              leadingIcon: upi['icon'],
              leadingColor: upi['color'],
              isConnected: upi['isConnected'],
              onTap: () => _handleUPITap(upi),
              onToggle: (bool value) => _toggleUPI(upi, value),
            )),
      ],
    );
  }

  Widget _buildWalletsSection() {
    final wallets = [
      {
        'name': 'Paytm Wallet',
        'icon': Icons.account_balance_wallet,
        'color': Colors.blue,
        'balance': '₹1,250',
        'isConnected': true,
      },
      {
        'name': 'Amazon Pay',
        'icon': Icons.shopping_cart,
        'color': Colors.orange,
        'balance': '₹0',
        'isConnected': false,
      },
      {
        'name': 'Mobikwik',
        'icon': Icons.phone_android,
        'color': Colors.red,
        'balance': '₹0',
        'isConnected': false,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Digital Wallets',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        ...wallets.map((wallet) => PaymentMethodTile(
              title: wallet['name'] as String,
              subtitle: wallet['isConnected'] as bool 
                  ? 'Balance: ${wallet['balance']}' 
                  : 'Tap to connect',
              leadingIcon: wallet['icon'] as IconData,
              leadingColor: wallet['color'] as Color,
              isConnected: wallet['isConnected'] as bool,
              onTap: () => _handleWalletTap(wallet),
              onToggle: (bool value) => _toggleWallet(wallet, value),
            )),
      ],
    );
  }

  Widget _buildSecurityInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.green.shade50,
            Colors.green.shade100,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.security,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              
              const SizedBox(width: 12),
              
              Text(
                'Your payments are secure',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          Text(
            '• All card details are encrypted with 256-bit SSL\n'
            '• We never store your CVV or PIN\n'
            '• PCI DSS compliant payment processing\n'
            '• Real-time fraud detection and prevention',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.green.shade700,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddPaymentFAB() {
    return FloatingActionButton.extended(
      onPressed: _showAddPaymentOptions,
      backgroundColor: AppColors.primary,
      icon: const Icon(Icons.add, color: Colors.white),
      label: Text(
        'Add Payment',
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Helper methods
  void _flipCard() {
    if (_cardFlipController.isCompleted) {
      _cardFlipController.reverse();
    } else {
      _cardFlipController.forward();
    }
  }

  void _showAddPaymentOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Text(
              'Add Payment Method',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 20),
            
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.credit_card, color: Colors.blue),
              ),
              title: Text(
                'Credit/Debit Card',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                'Visa, Mastercard, RuPay',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddCardScreen(),
                  ),
                );
              },
            ),
            
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.purple.shade100,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.qr_code, color: Colors.purple),
              ),
              title: Text(
                'UPI',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                'Google Pay, PhonePe, Paytm',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UPISetupScreen(),
                  ),
                );
              },
            ),
            
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.account_balance, color: Colors.green),
              ),
              title: Text(
                'Net Banking',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                'All major banks supported',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement net banking setup
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleUPITap(Map<String, dynamic> upi) {
    if (!upi['isConnected']) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const UPISetupScreen(),
        ),
      );
    } else {
      _showUPIOptions(upi);
    }
  }

  void _showUPIOptions(Map<String, dynamic> upi) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Text(
              upi['name'],
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 8),
            
            Text(
              upi['upiId'],
              style: GoogleFonts.poppins(
                color: Colors.grey[600],
              ),
            ),
            
            const SizedBox(height: 20),
            
            ListTile(
              leading: const Icon(Icons.edit, color: AppColors.primary),
              title: Text(
                'Edit UPI ID',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Edit UPI ID
              },
            ),
            
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: Text(
                'Remove UPI',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  color: Colors.red,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Remove UPI
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleWalletTap(Map<String, dynamic> wallet) {
    if (!wallet['isConnected']) {
      // TODO: Connect wallet
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Connecting to ${wallet['name']}...'),
          backgroundColor: AppColors.primary,
        ),
      );
    } else {
      _showWalletOptions(wallet);
    }
  }

  void _showWalletOptions(Map<String, dynamic> wallet) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Text(
              wallet['name'],
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 8),
            
            Text(
              'Balance: ${wallet['balance']}',
              style: GoogleFonts.poppins(
                color: Colors.grey[600],
              ),
            ),
            
            const SizedBox(height: 20),
            
            ListTile(
              leading: const Icon(Icons.add_circle, color: Colors.green),
              title: Text(
                'Add Money',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Add money to wallet
              },
            ),
            
            ListTile(
              leading: const Icon(Icons.history, color: AppColors.primary),
              title: Text(
                'Transaction History',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Show transaction history
              },
            ),
            
            ListTile(
              leading: const Icon(Icons.link_off, color: Colors.red),
              title: Text(
                'Disconnect Wallet',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  color: Colors.red,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Disconnect wallet
              },
            ),
          ],
        ),
      ),
    );
  }

  void _toggleUPI(Map<String, dynamic> upi, bool value) {
    setState(() {
      upi['isConnected'] = value;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          value 
              ? '${upi['name']} connected successfully' 
              : '${upi['name']} disconnected',
        ),
        backgroundColor: value ? Colors.green : Colors.orange,
      ),
    );
  }

  void _toggleWallet(Map<String, dynamic> wallet, bool value) {
    setState(() {
      wallet['isConnected'] = value;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          value 
              ? '${wallet['name']} connected successfully' 
              : '${wallet['name']} disconnected',
        ),
        backgroundColor: value ? Colors.green : Colors.orange,
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Payment Methods Help',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Supported Payment Methods:',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '• Credit/Debit Cards (Visa, Mastercard, RuPay)\n'
              '• UPI (Google Pay, PhonePe, Paytm)\n'
              '• Digital Wallets (Paytm, Amazon Pay)\n'
              '• Net Banking (All major banks)',
              style: GoogleFonts.poppins(fontSize: 14),
            ),
            const SizedBox(height: 16),
            Text(
              'Security:',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'All transactions are secured with 256-bit encryption and PCI DSS compliance.',
              style: GoogleFonts.poppins(fontSize: 14),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Got it',
              style: GoogleFonts.poppins(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _cardFlipController.dispose();
    _slideController.dispose();
    super.dispose();
  }
}
*/