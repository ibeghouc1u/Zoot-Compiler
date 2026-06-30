package zoot.arbre.instructions;

import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;
import zoot.tds.TableDeSymboles;

public class Retourne extends Instruction {
    protected Expression exp;

    public Retourne(Expression exp, int ligne) {
        super(ligne);
        this.exp = exp;
    }

    @Override
    public void verifier() {
        exp.verifier();
        if (!TableDeSymboles.getInstance().estDansFonction()) {
             new AnalyseSemantiqueException(noLigne,
                    "L'instruction 'retourne' ne peut être utilisée que dans une fonction.");
        }
    }


    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();

        sb.append(exp.toMIPS());
        int tailleZone = TableDeSymboles.getInstance().getTailleZoneDesVariablesLocales();
        if (tailleZone > 0) {
            sb.append("\taddi $sp, $sp, ").append(tailleZone).append("   # Libération zone variables locales\n");
        }
        sb.append("\tlw $ra, 4($s7)\n");
        sb.append("\tlw $s7, 0($s7)\n");
        sb.append("\taddi $sp, $sp, 8\n");
        sb.append("\tjr $ra\n");

        return sb.toString();
    }




    @Override
    public Expression getexpression() {
        return exp;
    }
}
