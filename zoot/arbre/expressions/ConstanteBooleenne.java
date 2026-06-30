package zoot.arbre.expressions;

public class ConstanteBooleenne extends Constante {
    public ConstanteBooleenne(String texte, int n) {
        super(texte, n);
    }

    @Override
    public String toMIPS() {
        return "li $v0 , " + (cste.equals("vrai") ? "1" : "0") + "    # Stocker la valeur booléenne dans $v0\n";
    }

    @Override
    public String getType() {
        return "booleen";
    }

}
