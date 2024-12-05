import 'package:flutter/material.dart';

class Texte {
  static TextStyle titre(BuildContext context) {
    return TextStyle(
      fontSize: 14 +
          MediaQuery.of(context).size.width *
              0.006, // Légèrement plus grand qu'entete
      fontWeight: FontWeight.w900,
      fontFamily: "Roboto",
    );
  }

  static TextStyle sousTitre(BuildContext context) {
    return TextStyle(
      fontSize: 12 +
          MediaQuery.of(context).size.width * 0.005, // Entre titre et entete
      fontWeight: FontWeight.w800,
      fontFamily: "Roboto",
    );
  }

  static TextStyle texteNormal(BuildContext context) {
    return TextStyle(
      fontSize: 10 +
          MediaQuery.of(context).size.width *
              0.004, // Un peu plus petit qu'entete
      fontWeight: FontWeight.w400,
      height: 1.5,
    );
  }

  static TextStyle description(BuildContext context) {
    return TextStyle(
        fontSize: 10 +
            MediaQuery.of(context).size.width *
                0.003, // Identique à texteNormal
        fontFamily: "RobotoThin",
        height: 1.84,
        fontWeight: FontWeight.w600);
  }

  static TextStyle information(BuildContext context) {
    return TextStyle(
      fontSize: 10 +
          MediaQuery.of(context).size.width * 0.004, // Identique à texteNormal
      fontFamily: "RobotoThin",
      fontWeight: FontWeight.w800,
    );
  }

  static TextStyle prix(BuildContext context) {
    return TextStyle(
        fontSize: 16 +
            MediaQuery.of(context).size.width * 0.01, // Identique à texteNormal
        fontFamily: "RobotoBlack",
        color: Couleur.bleuClair,
        wordSpacing: 4,
        fontWeight: FontWeight.w500);
  }

  static TextStyle piedTitre(BuildContext context) {
    return TextStyle(
      fontSize:
          11 + MediaQuery.of(context).size.width * 0.005, // Comme sousTitre
      fontWeight: FontWeight.bold,
      fontFamily: "Roboto",
      color: Colors.white,
      height: 1.8,
    );
  }

  static TextStyle piedNormal(BuildContext context) {
    return TextStyle(
      fontSize:
          10 + MediaQuery.of(context).size.width * 0.004, // Comme texteNormal
      fontWeight: FontWeight.w300,
      color: Colors.white,
      height: 1.5,
    );
  }

  static TextStyle entete(BuildContext context) {
    return TextStyle(
      fontSize: 12 + MediaQuery.of(context).size.width * 0.005, // Base
      fontWeight: FontWeight.bold,
      fontFamily: "RobotoFlex",
      color: Colors.white,
      height: 1.5,
    );
  }

  static TextStyle formulaire(BuildContext context) {
    return TextStyle(
      fontSize:
          12 + MediaQuery.of(context).size.width * 0.0055, // Comme sousTitre
      fontWeight: FontWeight.w700,
      fontFamily: "RobotoFlex",
      height: 1.5,
    );
  }

  static TextStyle formulaireTitre(BuildContext context) {
    return TextStyle(
      fontSize: 14 + MediaQuery.of(context).size.width * 0.006, // Comme titre
      fontWeight: FontWeight.bold,
      fontFamily: "RobotoFlex",
      height: 1.5,
    );
  }
}

class Couleur {
  static const bleu = Color.fromARGB(255, 0, 32, 64);
  static const jaune = Color.fromARGB(255, 255, 255, 0);
  static const rouge = Color.fromARGB(255, 255, 64, 64);
  static const bleuFonce = Color.fromARGB(255, 0, 16, 32);
  static const bleuClair = Color.fromARGB(255, 0, 64, 255);

  static const bleuDegrade =
      LinearGradient(colors: [Color(0xff15458c), Color(0xff001f4e)]);
  static const gris = Color(0xff707070);
  static const bleu20 = Color.fromARGB(64, 0, 32, 64);
}

class Textes {
  static const titre = TextStyle(fontSize: 24, fontWeight: FontWeight.bold);
  static const sousTitre = TextStyle(fontSize: 20, fontWeight: FontWeight.w600);
  static const texteNormal =
      TextStyle(fontSize: 16, fontWeight: FontWeight.w500, height: 1.8);
  static const texteBlanc = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.8,
      color: Colors.white);
  static const description = TextStyle(
      fontSize: 14,
      fontFamily: "RobotoSerif",
      height: 1.84,
      fontWeight: FontWeight.w500);
  static const prix = TextStyle(
      fontSize: 24,
      fontFamily: "RobotoBold",
      fontWeight: FontWeight.w600,
      color: Couleur.bleuClair);
  static const piedTitre = TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      fontFamily: "Roboto",
      color: Colors.white,
      height: 2);
  static const piedNormal = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w200,
      color: Colors.white,
      height: 1.8);
  static const entete = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      fontFamily: "RobotoFlex",
      color: Colors.white,
      height: 1.8);
  static const formulaire = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      fontFamily: "RobotoFlex",
      color: Colors.white,
      height: 2);
  static const formulaireTitre = TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      fontFamily: "RobotoFlex",
      color: Colors.white,
      height: 1.8);
}
