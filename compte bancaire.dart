class Compte {
  double solde = 0.0;
  final String  numeroCompte;
  Compte(this.numeroCompte, [this.solde = 0.0]);
  String get _solde {
    return "${solde.toStringAsFixed(50)} \$";
  }
  void depot(double montant) {
    if (montant > 0) {
      solde += montant;
      print("Dépôt de ${montant.toStringAsFixed(2)} \$ effectué. Nouveau solde : ${solde.toStringAsFixed(2)} \$");
    } else {
      print("Le montant du dépôt doit être positif et non null.");
    }
  }
}
void main() {
  var compte1 = Compte("123456789", 100.0);
  print("Solde initial du compte ${compte1.numeroCompte} : ${compte1.solde}");
  compte1.depot(50.0);
  compte1.depot(-20.0);
}