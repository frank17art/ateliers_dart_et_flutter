abstract class Connectable {
  void connecter(String utilisateur);
  void deconnecter();
}
class ServeurAPI implements Connectable {
  @override
  void connecter(String utilisateur) {
    print("ServeurAPI : Connexion etablie pour$utilisateur");
  }
  @override
  void deconnecter() {
    print("ServeurAPI : Deconnexion reussie");
  }
}
class BaseDeDonnees implements Connectable {
  @override
  void connecter(String utilisateur) {
    print("BaseDeDonnees : Connexion etablie pour $utilisateur");
  }
  @override
  void deconnecter() {
    print("BaseDeDonnees : Deconnexion reussie");
  }
}
void main(){
  var serveur = ServeurAPI();
  var baseDeDonnees = BaseDeDonnees();
  List<Connectable> services = [];
  services.add(serveur);
  services.add(baseDeDonnees);
  for (var service in services) {
    service.connecter("Admin");
    service.deconnecter();
  }
}