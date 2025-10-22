class Distance {
  final double _meter;

  Distance.km(double km) : _meter = km * 1000;

  Distance.meter(this._meter);

  Distance.centerMeter(double centiMeter) : _meter = centiMeter * 100;

  get km => _meter / 1000;

  get meter => _meter;

  get centiMeter => _meter / 100;

  Distance operator +(Distance other) {
    return Distance.meter(this._meter + other.meter);
  }

  Distance operator -(Distance other) {
    return Distance.meter(this._meter - other.meter);
  }

  Distance operator *(Distance other) {
    return Distance.meter(this._meter * other.meter);
  }

  Distance operator /(Distance other) {
    return Distance.meter(this._meter / other.meter);
  }
}

void main() {
  Distance a = Distance.meter(1000);
  Distance b = Distance.km(3.2);
  print((a + b).km);
}
