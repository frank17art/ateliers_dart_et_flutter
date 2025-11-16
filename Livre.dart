class Livre{
  String titre;
  String auteur;
  int _pages;
  static int totalLivres = 0;
  Livre(this.titre, this.auteur, [this._pages = 200]) {
    totalLivres++;
  } 
  int get pages => _pages;
  void afficherInfos() {
    print('Titre "$titre" Auteur $auteur');
  }
  static void afficherTotalLivres() {
    print('Total de livres  : $totalLivres');
  }
}
class Roman extends Livre {
  String genre;
  Roman(String titre, String auteur, this.genre) : super(titre, auteur);
  @override
  void afficherInfos() {
    print("Titre '$titre' Auteur $auteur Genre $genre");
  }
}

void main() {
  var livre1 = Livre('1984', 'George Orwell');
  var livre2 = Livre('Le Petit Prince', 'Antoine de Saint-Exupéry');
  var livre3 = Livre('vol de nuit', 'Antoine de Saint-Exupéry');
  livre1.afficherInfos();
  livre2.afficherInfos();
  livre3.afficherInfos();

  print("Nombre de pages du livre1 : ${livre1.pages}");
  print("Nombre de pages du livre2 : ${livre2.pages}");
  print("Nombre de pages du livre3 : ${livre3.pages}");

  var roman1 = Roman('Dune', 'Frank Herbert', 'Science-Fiction');
  Livre.afficherTotalLivres();
  roman1.afficherInfos();
}