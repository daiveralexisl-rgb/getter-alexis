class CuentaBancaria {
  String _titular;
  String _numeroCuenta;
  double _saldo;

  CuentaBancaria(this._titular, this._numeroCuenta, this._saldo);

  String get titular => _titular;
  String get numeroCuenta => _numeroCuenta;
  double get saldo => _saldo;

  set saldo(double nuevoSaldo) {
    if (nuevoSaldo >= 0) {
      _saldo = nuevoSaldo;
    } else {
      print("Saldo no válido");
    }
  }

  void depositar(double monto) {
    if (monto > 0) {
      saldo = _saldo + monto; // usa el setter
      print("Depósito realizado con éxito");
    } else {
      print("El monto debe ser mayor que cero");
    }
  }

  void mostrarDatos() {
    print("Titular: $titular");
    print("Número de cuenta: $numeroCuenta");
    print("Saldo actual: \$${saldo.toStringAsFixed(2)}");
  }
}

void main() {
  CuentaBancaria cuenta = CuentaBancaria("María López", "123456789", 3500.50);

  print("=== DATOS INICIALES ===");
  cuenta.mostrarDatos();

  print("\n=== DEPÓSITO ===");
  cuenta.depositar(500);

  print("\n=== DATOS ACTUALIZADOS ===");
  cuenta.mostrarDatos();
}
