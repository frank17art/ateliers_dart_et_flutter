class couleur {
  final int r, g, b;
  couleur(this.r, this.g, this.b);
  couleur.rouge() : r = 255, g = 0, b = 0;
  couleur.vert() : r = 0, g = 255, b = 0;
  couleur.bleu() : r = 0, g = 0, b = 255;
  void afficherCouleur() {
    print('Couleur : ($r, $g, $b)');
  }
}
void main() {
  var couleur1 = couleur.rouge();
  var couleur2 = couleur.vert();
  var couleur3 = couleur.bleu();
  couleur1.afficherCouleur();
  couleur2.afficherCouleur();
  couleur3.afficherCouleur();
}