package zoot.arbre.expressions;

public class ConstanteEntiere extends Constante {
    public ConstanteEntiere(String texte, int n) {
        super(texte, n);
    }

    @Override
    public String toMIPS() {
        return "li $v0 , "+this.cste+"    #mettre la valeur "+ this.cste+" dans le registre $v0\n";
    }
    /**
     * getteur type
     * @return "entier"
     */
    @Override
    public String getType() {
        return "entier";
    }
    public int getValeur() {
        return Integer.parseInt(cste);
    }

}
