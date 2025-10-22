import '../../week2/EX-1.dart';

class Customer {
  static List<Customer> customers = [];
  String name;
  int customerId;
  Address address;
  Customer(this.name, this.address)
    : customerId = (Customer.customers.length + 1) {
    Customer.customers.add(this);
  }
}

class Product {
  String name;
  String code;
  int stock;
  double price;

  Product(this.name, this.code, this.stock, this.price);
}

class OrderItem {
  Product product;
  int qty;
  OrderItem(this.product, this.qty) {
    if (product.stock < qty) {
      throw Exception("Product out of stock");
    }
    if (qty <= 0) {
      throw Exception("Invalid Quantity");
    }
    product.stock -= qty;
  }
  @override
  String toString() {
    return product.name + ' Qty $qty ';
  }

  double get totalPrice => product.price * qty;
}

enum DeliverType { PICKUP, DELIVERY }

class Order {
  int orderId;
  int customerId;
  List<OrderItem> items;
  DateTime orderDate;
  DeliverType deliver;
  Order(this.customerId, this.orderId, this.items, this.deliver)
    : orderDate = DateTime.now();
  @override
  String toString() {
    String result = "Customer $customerId \n";
    double total = 0.0;
    for (var item in items) {
      result += item.toString();
      total += item.totalPrice;
    }
    result += "Total : $total";
    return result;
  }

  double get totalPrice {
    double total = 0.0;
    for (var item in items) {
      total += item.totalPrice;
    }
    return total;
  }
}

class Shop {
  String name;
  Map<String, Product> _products;
  List<Order> orders;
  Address address;
  Shop(this.address, this.name) : orders = [], _products = {};
  void addProduct(String name, String code, int stock, double price) {
    if (_products.containsKey(code)) throw Exception("Product already exists");
    _products[code] = Product(name, code, stock, price);
  }

  void placeOrder(
    Customer customer,
    List<OrderItem> items,
    DeliverType deliver,
  ) {
    Order order = Order(customer.customerId, orders.length + 1, items, deliver);
    orders.add(order);
    print("Customer " + customer.customerId.toString() + "Order Succcess");
  }

  Product? findProduct(String code) {
    try {
      return _products[code];
    } catch (err) {
      return null;
    }
  }

  Map<String, Product> get product => _products;

  void getCustomerOrder(Customer customer) {
    print(
      "Customer " +
          customer.customerId.toString() +
          customer.name +
          " Have Order :",
    );
    List<Order> customerOrder = orders
        .where((order) => order.customerId == customer.customerId)
        .toList();
    for (var order in customerOrder) {
      print(order.toString());
    }
  }

  Order findCustomerOrder(int orderId) {
    List<Order> order = orders
        .where((order) => order.orderId == orderId)
        .toList();
    if (order.length == 0) {
      throw Exception("User notfound");
    }
    return order.first;
  }
}
