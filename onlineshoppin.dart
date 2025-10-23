// Online Shopping Cart System
// Demonstrates: Standard, Anonymous, Higher-Order, and Recursive Functions

// ✅ Standard Function: calculateTotal
// Accepts a list of prices and optional tax parameter
double calculateTotal(List<double> prices, {double taxRate = 0}) {
  double subtotal = prices.reduce((a, b) => a + b);
  double total = subtotal + (subtotal * taxRate);
  return total;
}

// ✅ Recursive Function: calculateFactorialDiscount
// Calculates factorial (n!) to represent a percentage discount
int calculateFactorialDiscount(int n) {
  if (n <= 1) return 1;
  return n * calculateFactorialDiscount(n - 1);
}

// ✅ Higher-Order Function: applyDiscount
// Takes a list of prices and a discount function
List<double> applyDiscount(
  List<double> prices,
  double Function(double) discountFunc,
) {
  return prices.map((price) => discountFunc(price)).toList();
}

void main() {
  // Step 1: Create a shopping cart with item prices
  List<double> cartPrices = [30.0, 10.5, 25.0, 20.0, 15.5];
  print('🛍️ Original Cart Prices: $cartPrices');

  // Step 2: Anonymous Function -> Filter out items below $10
  List<double> filteredCart = cartPrices.where((price) => price >= 10).toList();
  print('💰 Filtered Cart (items >= \$10): $filteredCart');

  // Step 3: Higher-Order Function -> Apply a 10% discount to all items
  double discountPercent = 10; // 10%
  List<double> discountedPrices = applyDiscount(
    filteredCart,
    (price) => price * (1 - discountPercent / 100),
  );
  print('🏷️ Prices after 10% Discount: $discountedPrices');

  // Step 4: Calculate subtotal + 16% tax using calculateTotal()
  double totalWithTax = calculateTotal(discountedPrices, taxRate: 0.16);
  print('🧾 Total after 16% Tax: \$${totalWithTax.toStringAsFixed(2)}');

  // Step 5: Recursive Function -> Calculate factorial discount based on number of items
  int itemCount = discountedPrices.length;
  int factorialDiscount = calculateFactorialDiscount(itemCount);
  print('🎁 Factorial Discount (${itemCount}!): $factorialDiscount%');

  // Step 6: Apply factorial discount to total
  double finalPrice = totalWithTax * (1 - factorialDiscount / 100);
  print(
    '\n💳 FINAL PRICE after applying all discounts: \$${finalPrice.toStringAsFixed(2)}',
  );
}
