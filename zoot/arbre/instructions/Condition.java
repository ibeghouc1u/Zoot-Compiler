package zoot.arbre.instructions;

import zoot.arbre.BlocDInstructions;
import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;

public class Condition extends Instruction {
    protected Expression condition;
    protected BlocDInstructions blocAlors;
    protected BlocDInstructions blocSinon; // Peut être null

    public Condition(Expression condition, BlocDInstructions blocAlors, BlocDInstructions blocSinon, int ligne) {
        super(ligne);
        this.condition = condition;
        this.blocAlors = blocAlors;
        this.blocSinon = blocSinon;
    }
    @Override
    public void verifier() {
        condition.verifier();
        if (!condition.getType().equals("booleen")) {
            new AnalyseSemantiqueException(noLigne, "La condition doit être un booléen.");
        }
        blocAlors.verifier();
        if (blocSinon != null) {
            blocSinon.verifier();
        }
    }



    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();
        String etiqSinon = "sinon_" + noLigne;
        String etiqFin = "finsi_" + noLigne;
        sb.append(condition.toMIPS());
        sb.append("beq $v0, $zero, " + etiqSinon + "   # Si condition fausse, aller à sinon\n");
        sb.append(blocAlors.toMIPS());
        if (blocSinon != null) {
            sb.append("j " + etiqFin + "   # Sauter à la fin de la condition\n");
        }
        sb.append(etiqSinon + ":\n");
        if (blocSinon != null) {
            sb.append(blocSinon.toMIPS());
        }
        sb.append(etiqFin + ":\n");

        return sb.toString();
    }



    @Override
    public Expression getexpression() {
        return condition;
    }
}
