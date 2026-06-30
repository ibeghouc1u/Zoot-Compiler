package zoot.arbre.instructions;

import zoot.arbre.ArbreAbstrait;
import zoot.arbre.expressions.Expression;

public abstract class Instruction extends ArbreAbstrait {
    protected Instruction(int n) {
        super(n);
    }

    public boolean estEcrire() {
        return false; // Par défaut, l'instruction n'est pas une Ecrire
    }
    public abstract Expression getexpression();
}
