abstract class Forme {
  double calculerAire();
  void afficherMessage() {
    print("calcule de l'aire: ${calculerAire()}");
  }
}
class Cercle extends Forme {
  final double rayon;
  Cercle(this.rayon);
  @override
  double calculerAire() {
    return 3.14159 * rayon * rayon;
  }
}
class Rectangle extends Forme {
  final double largeur, longeur;
  Rectangle(this.largeur, this.longeur);
  @override
  double calculerAire() {
    return largeur * longeur;
  }
}
void main() {
  var cercle = Cercle(5);
  print ("Aire du cercle: ${cercle.calculerAire()}");
  var rectangle = Rectangle(4, 6);
  print ("Aire du rectangle: ${rectangle.calculerAire()}");
}