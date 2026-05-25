import 'dart:io';

void main() {
  print("Ingrese el primer número:");
  double? a = double.tryParse(stdin.readLineSync()!);

  print("Ingrese el segundo número:");
  double? b = double.tryParse(stdin.readLineSync()!);

  if (a != null && b != null) {
    double suma = a + b;
    double resta = a - b;
    double multiplicacion = a * b;

    dynamic division;

    if (b != 0) {
      division = a / b;
    } else {
      division = "Indeterminado";
    }

    print("Suma: $suma");
    print("Resta: $resta");
    print("Multiplicación: $multiplicacion");
    print("División: $division");
  } else {
    print("Por favor, ingrese valores numéricos válidos.");
  }
}
