class Media {
  final String titre;
  Media(this.titre);
  void afficherType() {
    print('Ceci est un média générique.');
  }
}
class Livre extends Media {
  final String auteur;
  Livre(String titre, this.auteur) : super(titre);
  @override
  void afficherType() {
    print('Ceci est un livre intitulé "$titre" écrit par $auteur.');
  }
}class Film extends Media {
  final int dureeMinutes;
  Film(String titre, this.dureeMinutes) : super(titre);
  @override
  void afficherType() {
    print('Ceci est un film intitulé "$titre" il dure $dureeMinutes.minutes');
  }
}
void main() {
  List<Media> catalogue = [];
  catalogue.add(Livre('1984', 'George Orwell'));
  catalogue.add(Film('Inception', 148));
  catalogue.add(Livre('Le Petit Prince', 'Antoine de Saint-Exupéry'));
  catalogue.add(Film('The Matrix', 136));
  catalogue.add(Livre('vol de nuit', 'Antoine de Saint-Exupéry'));
  for (var media in catalogue) {
    media.afficherType();
  }
}