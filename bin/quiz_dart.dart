import 'dart:io';
import 'package:quiz_dart/perguntas.dart';

void main() {
  print('--- QUIZ DE MATEMATICA ---');
  print('Teste seu raciocinio rapido!\n');

  String nome = '';
  while (nome == '') {
    stdout.write('Digite seu nome: ');
    String? texto = stdin.readLineSync();
    if (texto != null && texto.trim() != '') {
      nome = texto.trim();
    } else {
      print('Nome invalido, tente de novo.');
    }
  }

  print('\nOi $nome! Responda com A, B, C ou D.\n');

  int pontos = 0;

  for (int i = 0; i < perguntas.length; i++) {
    var atual = perguntas[i];

    print(atual['pergunta']);
    for (var opcao in atual['opcoes']) {
      print(opcao);
    }

    String resposta = '';
    while (true) {
      stdout.write('Sua resposta: ');
      String? digitado = stdin.readLineSync();

      if (digitado != null) {
        String letra = digitado.trim().toUpperCase();
        if (letra == 'A' || letra == 'B' || letra == 'C' || letra == 'D') {
          resposta = letra;
          break;
        }
      }
      print('Opcao invalida! Digite A, B, C ou D.');
    }

    if (resposta == atual['certa']) {
      print('Acertou, $nome!\n');
      pontos++;
    } else {
      print('Errou! A resposta certa era ${atual['certa']}.\n');
    }
  }

  print('--- FIM DO QUIZ ---');
  print('$nome, voce acertou $pontos de ${perguntas.length} perguntas.');

  if (pontos == perguntas.length) {
    print('Parabens, voce gabaritou!');
  } else if (pontos >= 3) {
    print('Mandou bem nos calculos!');
  } else {
    print('Precisa treinar mais na proxima!');
  }
}