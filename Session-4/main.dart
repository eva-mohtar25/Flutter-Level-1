
class ChocolateBar {
  // Properties
  String name;
  double _price;
  int _cocoaPercentage;

  // Constructor
  ChocolateBar(
    this.name,
    this._price,
    this._cocoaPercentage,
  );

  // Getter for price
  double get price => _price;

  // Setter for price
  set price(double newPrice) {
    if (newPrice > 0) {
      _price = newPrice;
    } else {
      print("Invalid price!");
    }
  }

  // Getter for cocoa percentage
  int get cocoaPercentage => _cocoaPercentage;

  // Setter for cocoa percentage
  set cocoaPercentage(int percentage) {
    if (percentage >= 0 && percentage <= 100) {
      _cocoaPercentage = percentage;
    } else {
      print("Invalid cocoa percentage!");
    }
  }

  // Calculate luxury tax
  double calculateTax() {
    return _price * 0.10;
  }

  // Display chocolate information
  void displayInfo() {
    print("Chocolate: $name");
    print("Price: \$$_price");
    print("Cocoa Percentage: $_cocoaPercentage%");
    print("Luxury Tax: \$${calculateTax()}");
  }
}

void main() {
  // Create chocolate objects
  ChocolateBar chocolate1 =
      ChocolateBar("Dark Chocolate", 10.0, 85);

  ChocolateBar chocolate2 =
      ChocolateBar("Milk Chocolate", 7.0, 40);

  // Display information
  chocolate1.displayInfo();
  print("--------------------");

  chocolate2.displayInfo();
  print("--------------------");

  // Test setters
  chocolate1.price = 12.0;
  chocolate1.cocoaPercentage = 90;

  print("After updating:");
  chocolate1.displayInfo();
}
