import 'package:flutter/foundation.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentService {
  late Razorpay _razorpay;
  bool _paymentSuccess = false;
  
  // Razorpay test keys (replace with your actual keys)
  static const String _keyId = 'rzp_test_1DP5mmOlF5G5ag'; // Replace with your key
  static const String _keySecret = 'YOUR_KEY_SECRET'; // Replace with your secret
  
  PaymentService() {
    _initializeRazorpay();
  }

  void _initializeRazorpay() {
    if (!kIsWeb) { // Razorpay SDK works only on mobile
      _razorpay = Razorpay();
      _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
      _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
      _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    }
  }

  Future<bool> initiatePayment({
    required double amount,
    required String currency,
    required String description,
    required Map<String, String> prefill,
  }) async {
    if (kIsWeb) {
      // For web, show a placeholder or redirect to web payment
      return await _handleWebPayment(amount, description);
    }

    try {
      // Convert amount to paise (Razorpay expects amount in smallest currency unit)
      final amountInPaise = (amount * 100).toInt();
      
      var options = {
        'key': _keyId,
        'amount': amountInPaise,
        'currency': currency,
        'name': 'FJ Rentals',
        'description': description,
        'retry': {'enabled': true, 'max_count': 1},
        'send_sms_hash': true,
        'prefill': prefill,
        'external': {
          'wallets': ['paytm', 'gpay', 'phonepe', 'amazon_pay']
        },
        'theme': {
          'color': '#BA9149' // Your brand color
        },
        'method': {
          'upi': true,
          'card': true,
          'netbanking': true,
          'wallet': true,
          'emi': false,
          'paylater': false,
        },
      };

      _paymentSuccess = false;
      _razorpay.open(options);
      
      // Wait for payment completion (you might want to implement a proper callback system)
      await Future.delayed(const Duration(seconds: 2));
      
      return _paymentSuccess;
    } catch (e) {
      print('Error initiating payment: $e');
      throw Exception('Failed to initiate payment: $e');
    }
  }

  Future<bool> _handleWebPayment(double amount, String description) async {
    // For web, you can implement:
    // 1. Redirect to Razorpay web checkout
    // 2. Use a different web-compatible payment gateway
    // 3. Show a mock success for demo purposes
    
    print('Web payment initiated for ₹$amount');
    
    // Mock payment success for web demo
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    print('Payment Success: ${response.paymentId}');
    print('Order ID: ${response.orderId}');
    print('Signature: ${response.signature}');
    
    _paymentSuccess = true;
    
    // Here you can:
    // 1. Send payment details to your backend for verification
    // 2. Update the booking status in Firestore
    // 3. Send confirmation notifications
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print('Payment Error: ${response.code}');
    print('Message: ${response.message}');
    
    _paymentSuccess = false;
    
    // Handle payment failure
    // You might want to show appropriate error messages to user
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print('External Wallet: ${response.walletName}');
    
    // Handle external wallet selection
    // This is called when user selects an external wallet like PayTM, GPay etc.
  }

  void dispose() {
    if (!kIsWeb) {
      _razorpay.clear();
    }
  }

  // Utility method to verify payment on backend
  Future<bool> verifyPayment({
    required String paymentId,
    required String orderId,
    required String signature,
  }) async {
    // Implement server-side payment verification
    // This is crucial for production apps
    try {
      // Call your backend API to verify payment
      // The backend should verify the signature using Razorpay webhook
      
      // Mock verification for demo
      return true;
    } catch (e) {
      print('Payment verification failed: $e');
      return false;
    }
  }

  // Create order on backend (recommended approach)
  Future<Map<String, dynamic>?> createOrder({
    required double amount,
    required String currency,
    required String receipt,
  }) async {
    try {
      // Call your backend to create Razorpay order
      // This ensures better security as key secrets are not exposed in app
      
      // Mock order creation for demo
      return {
        'id': 'order_${DateTime.now().millisecondsSinceEpoch}',
        'entity': 'order',
        'amount': (amount * 100).toInt(),
        'amount_paid': 0,
        'amount_due': (amount * 100).toInt(),
        'currency': currency,
        'receipt': receipt,
        'status': 'created',
      };
    } catch (e) {
      print('Order creation failed: $e');
      return null;
    }
  }
}
