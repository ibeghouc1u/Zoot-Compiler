package zoot.arbre.expressions;

import zoot.arbre.ArbreAbstrait;

public abstract class Expression extends ArbreAbstrait {
    protected Expression(int n) {
        super(n);
    }
    /**
     * getteur type de l'expression
     * @return String chaine vide
     */
    public String getType(){
        return  "";
    }
}
