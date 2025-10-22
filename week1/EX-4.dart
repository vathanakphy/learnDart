void main() {
  // Map of pizza prices
  const pizzaPrices = {'margherita': 5.5, 'pepperoni': 7.5, 'vegetarian': 6.5};

  // Example order
  const order = ['margherita', 'pepperoni', 'pineapple'];

  var totalPrice = order.map((item)=>pizzaPrices[item]??0.0)
    .fold(0.0, (acc, price) => acc + price);

  print("Total : $totalPrice");
}
