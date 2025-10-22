class Book {
  String title;
  String _barcode;
  Book(this._barcode, this.title);
  String get barcode => _barcode;
  set barcode(String barcode) => this._barcode = barcode;
  @override
  String toString() {
    return 'Title : $title Barcode : $_barcode';
  }
}
