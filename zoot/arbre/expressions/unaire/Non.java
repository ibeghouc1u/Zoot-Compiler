package zoot.arbre.expressions.unaire;


import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;

public class Non extends Expression {
    private Expression exp;

    public Non(Expression exp, int ligne) {
        super(ligne);
        this.exp = exp;
    }

    @Override
    public void verifier() {
        exp.verifier();
        if (!exp.getType().equals("booleen")) {
            new AnalyseSemantiqueException(noLigne, "L'opérateur NON ne peut être appliqué qu'à un booléen.");
        }
    }


    @Override
    public String getType() {
        return "booleen";
    }

    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();
        sb.append(exp.toMIPS());
        sb.append("xori $v0, $v0, 1   # Appliquer NON logique : 1 -> 0, 0 -> 1\n");

        return sb.toString();
    }

}
