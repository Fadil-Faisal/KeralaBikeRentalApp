import 'package:flutter/material.dart';

enum PaymentMethodType {
  creditCard,
  debitCard,
  upi,
  netBanking,
  wallet,
}

class PaymentMethodModel {
  final String id;
  final PaymentMethodType type;
  final String? cardNumber;
  final String? cardHolderName;
  final String? expiryDate;
  final String? cvv;
  final String? cardBrand;
  final String? upiId;
  final String? bankName;
  final String? walletName;
  final double? walletBalance;
  final bool isDefault;
  final bool isActive;
  final DateTime? createdAt;
  final LinearGradient? cardColor;

  PaymentMethodModel({
    required this.id,
    required this.type,
    this.cardNumber,
    this.cardHolderName,
    this.expiryDate,
    this.cvv,
    this.cardBrand,
    this.upiId,
    this.bankName,
    this.walletName,
    this.walletBalance,
    this.isDefault = false,
    this.isActive = true,
    this.createdAt,
    this.cardColor,
  });

  factory PaymentMethodModel.fromMap(Map<String, dynamic> map) {
    return PaymentMethodModel(
      id: map['id'],
      type: PaymentMethodType.values.firstWhere(
        (e) => e.toString() == map['type'],
        orElse: () => PaymentMethodType.creditCard,
      ),
      cardNumber: map['cardNumber'],
      cardHolderName: map['cardHolderName'],
      expiryDate: map['expiryDate'],
      cvv: map['cvv'],
      cardBrand: map['cardBrand'],
      upiId: map['upiId'],
      bankName: map['bankName'],
      walletName: map['walletName'],
      walletBalance: map['walletBalance']?.toDouble(),
      isDefault: map['isDefault'] ?? false,
      isActive: map['isActive'] ?? true,
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type.toString(),
      'cardNumber': cardNumber,
      'cardHolderName': cardHolderName,
      'expiryDate': expiryDate,
      'cvv': cvv,
      'cardBrand': cardBrand,
      'upiId': upiId,
      'bankName': bankName,
      'walletName': walletName,
      'walletBalance': walletBalance,
      'isDefault': isDefault,
      'isActive': isActive,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  String get maskedCardNumber {
    if (cardNumber == null) return '';
    if (cardNumber!.length < 4) return cardNumber!;
    
    final last4 = cardNumber!.substring(cardNumber!.length - 4);
    return '**** **** **** $last4';
  }

  String get displayName {
    switch (type) {
      case PaymentMethodType.creditCard:
      case PaymentMethodType.debitCard:
        return '$cardBrand ending in ${cardNumber?.substring(cardNumber!.length - 4) ?? "****"}';
      case PaymentMethodType.upi:
        return upiId ?? 'UPI';
      case PaymentMethodType.netBanking:
        return bankName ?? 'Net Banking';
      case PaymentMethodType.wallet:
        return walletName ?? 'Wallet';
    }
  }

  IconData get icon {
    switch (type) {
      case PaymentMethodType.creditCard:
      case PaymentMethodType.debitCard:
        return Icons.credit_card;
      case PaymentMethodType.upi:
        return Icons.qr_code;
      case PaymentMethodType.netBanking:
        return Icons.account_balance;
      case PaymentMethodType.wallet:
        return Icons.account_balance_wallet;
    }
  }

  Color get color {
    switch (cardBrand?.toLowerCase()) {
      case 'visa':
        return const Color(0xFF1A1F71);
      case 'mastercard':
        return const Color(0xFFEB001B);
      case 'rupay':
        return const Color(0xFF097ADF);
      case 'american express':
        return const Color(0xFF006FCF);
      default:
        return const Color(0xFF6366F1);
    }
  }

  PaymentMethodModel copyWith({
    String? id,
    PaymentMethodType? type,
    String? cardNumber,
    String? cardHolderName,
    String? expiryDate,
    String? cvv,
    String? cardBrand,
    String? upiId,
    String? bankName,
    String? walletName,
    double? walletBalance,
    bool? isDefault,
    bool? isActive,
    DateTime? createdAt,
    LinearGradient? cardColor,
  }) {
    return PaymentMethodModel(
      id: id ?? this.id,
      type: type ?? this.type,
      cardNumber: cardNumber ?? this.cardNumber,
      cardHolderName: cardHolderName ?? this.cardHolderName,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
      cardBrand: cardBrand ?? this.cardBrand,
      upiId: upiId ?? this.upiId,
      bankName: bankName ?? this.bankName,
      walletName: walletName ?? this.walletName,
      walletBalance: walletBalance ?? this.walletBalance,
      isDefault: isDefault ?? this.isDefault,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      cardColor: cardColor ?? this.cardColor,
    );
  }
}
