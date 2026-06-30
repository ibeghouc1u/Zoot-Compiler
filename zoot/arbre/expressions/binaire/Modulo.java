package zoot.arbre.expressions.binaire;


import zoot.FabriqueDEtiquettes;
import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;

public class Modulo extends Expression {
    private Expression gauche, droite;

    public Modulo(Expression gauche, Expression droite, int ligne) {
        super(ligne);
        this.gauche = gauche;
        this.droite = droite;
    }

    @Override
    public void verifier() {
        gauche.verifier();
        droite.verifier();
        if (!gauche.getType().equals("entier") || !droite.getType().equals("entier")) {
            new AnalyseSemantiqueException(noLigne, "Le modulo (%) ne s'applique qu'aux entiers.");
        }
    }


    @Override
    public String getType() {
        return "entier";
    }

    @Override
    public String toMIPS() {
        String etqErreur = FabriqueDEtiquettes.nouvelleEtiquette();
        String etqFin = FabriqueDEtiquettes.nouvelleEtiquette();

        StringBuilder sb = new StringBuilder();
        sb.append(gauche.toMIPS());
        sb.append("addi $sp, $sp, -4\n");
        sb.append("sw $v0, 0($sp)\n");
        sb.append(droite.toMIPS());
        sb.append("beq $v0, $zero, " + etqErreur + "\n");
        sb.append("lw $t1, 0($sp)\n");
        sb.append("addi $sp, $sp, 4\n");
        sb.append("div $t1, $v0 \n");
        sb.append("mfhi $v0 \n");
        sb.append("j " + etqFin + "\n");
        sb.append(etqErreur + ":\n");
        sb.append("li $v0, 4\n");
        sb.append("la $a0, msg_modulo_zero\n");
        sb.append("syscall\n");
        sb.append("li $v0, 10\n");
        sb.append("syscall\n");

        sb.append(etqFin + ":\n");

        return sb.toString();
    }


}
