import 'package:flutter/material.dart';

extension LiturgicalColorParser on String {
  /// Convertit le nom de la couleur reçu de l'API en objet Color Flutter
  Color toLiturgicalColor() {
    switch (toLowerCase()) {
      case 'white':
      case 'blanc':
      case 'bianco':
        return Colors.amber.shade100;
      case 'red':
      case 'rouge':
        return Colors.redAccent.shade700;
      case 'green':
      case 'vert':
        return Colors.green.shade700;
      case 'violet':
      case 'violette':
        return Colors.deepPurple.shade700;
      default:
        return Colors.blueGrey;
    }
  }

  /// Retourne une couleur de texte contrastée (Noir ou Blanc) selon la couleur liturgique
  Color toOnLiturgicalColor() {
    final color = toLiturgicalColor();
    // Utilise la luminance pour décider si le texte doit être blanc ou noir
    return color.computeLuminance() > 0.5 ? Colors.black87 : Colors.white;
  }
}