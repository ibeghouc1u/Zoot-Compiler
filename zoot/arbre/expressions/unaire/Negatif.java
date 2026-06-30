package zoot.arbre.expressions.unaire;

import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;

public class Negatif extends Expression {
    private Expression exp;

    public Negatif(Expression exp, int ligne) {
        super(ligne);
        this.exp = exp;
    }

    @Override
    public void verifier() {
        exp.verifier();
        if (!exp.getType().equals("entier")) {
            new AnalyseSemantiqueException(noLigne, "L'opérateur '-' unaire ne peut s'appliquer qu'à un entier.");
        }
    }


    @Override
    public String getType() {
        return "entier";
    }

    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();
        sb.append(exp.toMIPS());
        sb.append("neg $v0, $v0 \n");

        return sb.toString();
    }


}