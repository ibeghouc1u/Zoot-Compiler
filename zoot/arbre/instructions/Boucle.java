package zoot.arbre.instructions;

import zoot.arbre.BlocDInstructions;
import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;

public class Boucle extends Instruction {
    protected BlocDInstructions bloc;
    protected Expression condition;

    public Boucle(BlocDInstructions bloc, Expression condition, int ligne) {
        super(ligne);
        this.bloc = bloc;
        this.condition = condition;
    }

    @Override
    public void verifier() {
        condition.verifier();
        if (!condition.getType().equals("booleen")) {
            new AnalyseSemantiqueException(noLigne, "L'expression après 'jusqua' doit être un booléen.");
        }
        bloc.verifier();
    }


    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();
        String etiqDebut = "debut_boucle_" + noLigne;
        String etiqFin = "fin_boucle_" + noLigne;
        sb.append(etiqDebut + ":\n");
        sb.append(bloc.toMIPS());
        sb.append(condition.toMIPS());
        sb.append("bne $v0, $zero, " + etiqFin + "   # Si condition vraie, sortir\n");
        sb.append("j " + etiqDebut + "\n");
        sb.append(etiqFin + ":\n");

        return sb.toString();
    }



    @Override
    public Expression getexpression() {
        return condition;
    }
}
