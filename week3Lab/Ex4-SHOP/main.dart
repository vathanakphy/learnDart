import '../../week2/EX-1.dart';
import 'utils.dart';

void main() {
  Shop shop = Shop(Address("N7", "Paris", 10021), "CADT Store");
  shop.addProduct("GPU GTX 5090", "ABND", 10, 4000);
  shop.addProduct("Monitor Asus 4K 400Hz", "AB12", 10, 700);
  if (shop.product.length == 2) {
    print("Pass : Product add success");
  }

  Customer customer = Customer("Nak", Address("N9", "Paris", 10211));
  Product? itemA = shop.findProduct("ABND");

  if (itemA != null) {
    print("Pass : Product found");
  }

  Product? itemB = shop.findProduct("adss");
  if (itemB == null) {
    print("Pass : Product not found");
  }

  OrderItem item = OrderItem(itemA!, 2);

  shop.placeOrder(customer, [item], DeliverType.PICKUP);

  shop.getCustomerOrder(customer);
}
