enum CardType {
  visa,
  mastercard,
  americanExpress,
  rupay,
  unknown,
}

class CardUtils {
  static CardType getCardTypeFromNumber(String cardNumber) {
    String cleanNumber = cardNumber.replaceAll(RegExp(r'\D'), '');
    
    if (cleanNumber.isEmpty) return CardType.unknown;
    
    // Visa: starts with 4
    if (cleanNumber.startsWith('4')) {
      return CardType.visa;
    }
    
    // Mastercard: starts with 5, 2221-2720
    if (cleanNumber.startsWith('5') || 
        (cleanNumber.length >= 4 && 
         int.tryParse(cleanNumber.substring(0, 4)) != null &&
         int.parse(cleanNumber.substring(0, 4)) >= 2221 &&
         int.parse(cleanNumber.substring(0, 4)) <= 2720)) {
      return CardType.mastercard;
    }
    
    // American Express: starts with 34, 37
    if (cleanNumber.startsWith('34') || cleanNumber.startsWith('37')) {
      return CardType.americanExpress;
    }
    
    // RuPay: starts with 60, 65, 81, 82, 508
    if (cleanNumber.startsWith('60') || 
        cleanNumber.startsWith('65') ||
        cleanNumber.startsWith('81') ||
        cleanNumber.startsWith('82') ||
        cleanNumber.startsWith('508')) {
      return CardType.rupay;
    }
    
    return CardType.unknown;
  }

  static String? validateCardNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter card number';
    }
    
    String cleanNumber = value.replaceAll(RegExp(r'\D'), '');
    
    if (cleanNumber.length < 13) {
      return 'Card number is too short';
    }
    
    if (cleanNumber.length > 19) {
      return 'Card number is too long';
    }
    
    if (!_luhnCheck(cleanNumber)) {
      return 'Invalid card number';
    }
    
    return null;
  }

  static String? validateExpiryDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter expiry date';
    }
    
    if (value.length != 5) {
      return 'Enter valid expiry date (MM/YY)';
    }
    
    List<String> parts = value.split('/');
    if (parts.length != 2) {
      return 'Enter valid expiry date (MM/YY)';
    }
    
    int? month = int.tryParse(parts[0]);
    int? year = int.tryParse(parts[1]);
    
    if (month == null || year == null) {
      return 'Enter valid expiry date';
    }
    
    if (month < 1 || month > 12) {
      return 'Invalid month';
    }
    
    DateTime now = DateTime.now();
    int currentYear = now.year % 100;
    int currentMonth = now.month;
    
    if (year < currentYear || (year == currentYear && month < currentMonth)) {
      return 'Card has expired';
    }
    
    return null;
  }

  static String? validateCvv(String? value, CardType cardType) {
    if (value == null || value.isEmpty) {
      return 'Please enter CVV';
    }
    
    int expectedLength = cardType == CardType.americanExpress ? 4 : 3;
    
    if (value.length != expectedLength) {
      return 'CVV must be $expectedLength digits';
    }
    
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return 'CVV must contain only digits';
    }
    
    return null;
  }

  static bool _luhnCheck(String cardNumber) {
    int sum = 0;
    bool alternate = false;
    
    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int n = int.parse(cardNumber[i]);
      
      if (alternate) {
        n *= 2;
        if (n > 9) {
          n = (n % 10) + 1;
        }
      }
      
      sum += n;
      alternate = !alternate;
    }
    
    return sum % 10 == 0;
  }

  static String formatCardNumber(String cardNumber) {
    String cleanNumber = cardNumber.replaceAll(RegExp(r'\D'), '');
    
    if (cleanNumber.isEmpty) return '';
    
    StringBuffer formatted = StringBuffer();
    
    for (int i = 0; i < cleanNumber.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formatted.write(' ');
      }
      formatted.write(cleanNumber[i]);
    }
    
    return formatted.toString();
  }

  static String maskCardNumber(String cardNumber) {
    String cleanNumber = cardNumber.replaceAll(RegExp(r'\D'), '');
    
    if (cleanNumber.length < 4) return cardNumber;
    
    String lastFour = cleanNumber.substring(cleanNumber.length - 4);
    String masked = '*' * (cleanNumber.length - 4);
    
    return formatCardNumber(masked + lastFour);
  }
}
