import 'dart:io';
import 'dart:math';

void main() {
  // OBJETO
  Circulo circ = Circulo();

  circ.radio = 20;

  print("Área: ${circ.area()}");
  print("Perímetro: ${circ.perimetro()}");
  print("Nuevo radio +10: ${circ.add10()}");

  // FIBONACCI
  int prev = 0;
  int next = 1;

  print("\nSerie Fibonacci:");

  for (int i = 0; i < 10; i++) {
    print(prev);

    int sum = prev + next;
    prev = next;
    next = sum;
  }

  // DIVISIÓN CON EXCEPCIONES
  try {
    print("\nNúmero a dividir:");
    double numero = double.parse(stdin.readLineSync()!);

    print("Divisor:");
    double divisor = double.parse(stdin.readLineSync()!);

    if (divisor == 0) {
      throw ArgumentError("No se puede dividir por cero");
    }

    double resultado = numero / divisor;

    print("Resultado: $resultado");
  } on ArgumentError catch (e) {
    print(e.message);
  } catch (e) {
    print("Error desconocido");
  }
}

// INTERFAZ
abstract class Figura {
  double area();
  double perimetro();
}

// INTERFAZ EXTRA
abstract class ExtraCalculations {
  double add10();
}

// CLASE
class Circulo implements Figura, ExtraCalculations {
  double? radio;

  @override
  double area() {
    return pi * radio! * radio!;
  }

  @override
  double perimetro() {
    return 2 * pi * radio!;
  }

  @override
  double add10() {
    return radio! + 10;
  }
}
