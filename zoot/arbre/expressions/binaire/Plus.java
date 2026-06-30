package zoot.arbre.expressions.binaire;

import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;

public class Plus extends Expression {
    private Expression gauche, droite;

    public Plus(Expression gauche, Expression droite, int ligne) {
        super(ligne);
        this.gauche = gauche;
        this.droite = droite;
    }

    @Override
    public void verifier() {
        gauche.verifier();
        droite.verifier();
        if (!gauche.getType().equals("entier") || !droite.getType().equals("entier")) {
            new AnalyseSemantiqueException(noLigne, "L'addition (+) ne s'applique qu'aux entiers.");
        }
    }


    @Override
    public String getType() {
        return "entier";
    }



    @Override

    public String toMIPS() {
        StringBuilder sb = new StringBuilder();

        // Générer le code pour l'opérande gauche et empiler correctement
        sb.append(gauche.toMIPS());
        sb.append("addi $sp, $sp, -4   # Réserver espace pile\n");
        sb.append("sw $v0, 0($sp)       # Empiler la valeur gauche\n");

        // Générer le code pour l'opérande droite
        sb.append(droite.toMIPS());

        // Dépiler l'opérande gauche dans $t1
        sb.append("lw $t1, 0($sp)       # Dépiler la valeur gauche\n");
        sb.append("addi $sp, $sp, 4     # Libérer la place\n");

        // Additionner et stocker le résultat dans $v0
        sb.append("add $v0, $t1, $v0    # Additionner les deux valeurs\n");

        return sb.toString();
    }



}