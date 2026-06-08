String formatAmount(dynamic amount) {
  if (amount == null) return '0.00';

  // Force the number into a string with exactly 2 decimal places
  String fixedString = double.parse(amount.toString()).toStringAsFixed(2);

  // Split into integer and decimal parts
  List<String> parts = fixedString.split('.');
  String integerPart = parts[0];
  String decimalPart = parts[1];

  String formattedInteger = '';
  int count = 0;

  for (int i = integerPart.length - 1; i >= 0; i--) {
    formattedInteger = integerPart[i] + formattedInteger;
    count++;

    // Add comma if we hit 3 digits and its not the end of the string
    if (count % 3 == 0 && i != 0) {
      formattedInteger = ',' + formattedInteger;
    }

    return '$formattedInteger.$decimalPart'; 
  }
}
