
double calculateItemTotal(double unitPrice, int quantity) {
  double total = unitPrice * quantity;

  if (quantity >= 10) {
    total = total * 0.85;
  } else if (quantity >= 5 && quantity <= 9) {
    total = total * 0.95;
  }

  return total;
}

double processCart(List<double> prices, List<int> quantities) {
  double grandTotal = 0.0;

  for (int i = 0; i < prices.length; i++) {
    grandTotal += calculateItemTotal(
      prices[i],
      quantities[i],
    );
  }

  return grandTotal;
}

void main() {
  print(calculateItemTotal(5, 10));

  List<double> prices = [10, 10.5, 20, 20.5];
  List<int> quantities = [1, 3, 5, 2];

  print(processCart(prices, quantities));
}
