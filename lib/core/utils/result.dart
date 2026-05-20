sealed class Result<T, E> {
  const Result();

  bool get isOk => this is Ok<T, E>;
  bool get isErr => this is Err<T, E>;

  R fold<R>(R Function(T value) onOk, R Function(E error) onErr) {
    final self = this;
    if (self is Ok<T, E>) return onOk(self.value);
    return onErr((self as Err<T, E>).error);
  }

  T? get valueOrNull => this is Ok<T, E> ? (this as Ok<T, E>).value : null;
  E? get errorOrNull => this is Err<T, E> ? (this as Err<T, E>).error : null;
}

final class Ok<T, E> extends Result<T, E> {
  const Ok(this.value);
  final T value;
}

final class Err<T, E> extends Result<T, E> {
  const Err(this.error);
  final E error;
}

class Unit {
  const Unit._();
  static const Unit unit = Unit._();
}
