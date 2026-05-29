import 'dart:io';

import 'challenges/index.dart';
import 'menu/index.dart';

void main() {
  print("Escribe tu nombre:");
  String? usuario = stdin.readLineSync();

  print("Bienvenido/a $usuario");
  print("Selecciona una opción del menú:");

  Menu menuPrincipal = Menu();
  menuPrincipal.MostrarMenu();

  bool continuar = true;

  while (continuar) {
    String? opcionIngresada = stdin.readLineSync()?.toLowerCase();

    if (opcionIngresada == "q" || opcionIngresada == "exit") {
      continuar = false;
      continue;
    }

    int? opcion = int.tryParse(opcionIngresada!);

    if (opcion != null && opcion >= 1 && opcion <= 15) {
      switch (opcion) {
        case 1:
          Challenge1 reto1 = Challenge1();
          reto1.run();
          break;

        case 2:
          Challenge2 reto2 = Challenge2();
          reto2.run();
          break;

        case 3:
          Challenge3 reto3 = Challenge3();
          reto3.run();
          break;

        case 4:
          Challenge4 reto4 = Challenge4();
          reto4.run();
          break;

        case 5:
          Challenge5 reto5 = Challenge5();
          reto5.run();
          break;

        case 6:
          Challenge6 reto6 = Challenge6();
          reto6.run();
          break;

        case 7:
          Challenge7 reto7 = Challenge7();
          reto7.run();
          break;

        case 8:
          Challenge8 reto8 = Challenge8();
          reto8.run();
          break;

        case 9:
          Challenge9 reto9 = Challenge9();
          reto9.run();
          break;

        case 10:
          Challenge10 reto10 = Challenge10();
          reto10.run();
          break;

        case 11:
          Challenge11 reto11 = Challenge11();
          reto11.run();
          break;

        case 12:
          Challenge12 reto12 = Challenge12();
          reto12.run();
          break;

        case 13:
          Challenge13 reto13 = Challenge13();
          reto13.run();
          break;

        case 14:
          Challenge14 reto14 = Challenge14();
          reto14.run();
          break;

        case 15:
          Challenge15 reto15 = Challenge15();
          reto15.run();
          break;

        default:
          print("Pulsa Enter para continuar...");
          stdin.readLineSync();
          menuPrincipal.MostrarMenu();
          break;
      }
    } else {
      print(
        "Entrada inválida. Debes ingresar un número del 1 al 15 o escribir 'q'/'exit' para salir.",
      );
    }
  }

  print("Programa finalizado.");
}
