class CustomDuration {
  final int _duration;
  CustomDuration(this._duration);
  CustomDuration.fromHours(int hour) : this._duration = hour * 60 * 60 * 1000;
  CustomDuration.fromMinutes(int minutes)
    : this._duration = minutes * 60 * 1000;
  CustomDuration.fromSeconds(int seconds) : this._duration = seconds * 1000;

  int get inMeliseconds => this._duration;
  double get inSeconds => this._duration / 1000;
  double get inMinutes => this._duration / 1000 / 60;
  double get inHours => this._duration / 1000 / 60 / 60;

  operator +(CustomDuration duration) {
    return CustomDuration(this._duration + duration.inMeliseconds);
  }

  operator -(CustomDuration duration) {
    return CustomDuration(this._duration - duration.inMeliseconds);
  }

  operator >(CustomDuration duration) {
    return this._duration > duration.inMeliseconds;
  }
}

void main() {
  CustomDuration first = CustomDuration.fromHours(10);
  CustomDuration seccond = CustomDuration.fromMinutes(60);
  CustomDuration third = seccond + first;
  print(11 == third.inHours);
}
