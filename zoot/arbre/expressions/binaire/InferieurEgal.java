package zoot.arbre.expressions.binaire;


import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;

public class InferieurEgal extends Expression {
    private Expression gauche, droite;

    public InferieurEgal(Expression gauche, Expression droite, int ligne) {
        super(ligne);
        this.gauche = gauche;
        this.droite = droite;
    }

    @Override
    public void verifier() {
        gauche.verifier();
        droite.verifier();
        if (!gauche.getType().equals("entier") || !droite.getType().equals("entier")) {
            new AnalyseSemantiqueException(noLigne, "L'opérateur <= ne s'applique qu'à des entiers.");
        }
    }


    @Override
    public String getType() {
        return "booleen";
    }

    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();
        sb.append(gauche.toMIPS());
        sb.append("addi $sp, $sp, -4 \n");
        sb.append("sw $v0, 0($sp)  \n");
        sb.append(droite.toMIPS());
        sb.append("lw $t1, 0($sp)   \n");
        sb.append("addi $sp, $sp, 4     # Libérer la place\n");
        sb.append("sle $v0, $t1, $v0   # Met 1 si gauche <= droite, sinon 0\n");

        return sb.toString();
    }


}
