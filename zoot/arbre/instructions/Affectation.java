package zoot.arbre.instructions;

import zoot.arbre.expressions.Expression;
import zoot.tds.TableDeSymboles;
import zoot.exceptions.AnalyseSemantiqueException;

public class Affectation extends Instruction {
    private String nomVar;
    private Expression exp;

    public Affectation(String nomVar, Expression exp, int n) {
        super(n);
        this.nomVar = nomVar;
        this.exp = exp;
    }


    @Override

    public void verifier() {
        if (!TableDeSymboles.getInstance().contientVariable(nomVar)) {
            new AnalyseSemantiqueException(noLigne, "La variable '" + nomVar + "' n'est pas déclarée.");
        }
        exp.verifier();

        String typeVar = TableDeSymboles.getInstance().getTypeVariable(nomVar);
        String typeExp = exp.getType();
        if (typeExp.equals("inconnu")) {
            new AnalyseSemantiqueException(noLigne,
                    "Expression de type inconnu dans l'affectation de '" + nomVar + "'.");
        }
        if (!typeVar.equals(typeExp)) {
            new AnalyseSemantiqueException(noLigne,
                    "Incompatibilité de types dans l'affectation. Attendu : "
                            + typeVar + ", Obtenu : " + typeExp);
        }
        TableDeSymboles.getInstance().initialiserVariable(nomVar);
    }





    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();

        sb.append(exp.toMIPS());

        int deplacement = TableDeSymboles.getInstance().getDeplacementVariableLocale(nomVar);

        if (deplacement == -1) {

            sb.append("\tla $t0, ").append(nomVar).append("   # Adresse variable globale\n");
            sb.append("\tsw $v0, 0($t0)       # Stocker la valeur\n");
        } else {

            sb.append("\tsw $v0, ").append(deplacement).append("($s7)   # Stocker dans la pile (variable locale ").append(nomVar).append(")\n");
        }

        return sb.toString();
    }

    public Expression getexpression() {
        return this.exp;
    }
}
