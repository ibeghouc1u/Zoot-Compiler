package zoot.arbre.expressions;

import zoot.tds.TableDeSymboles;
import zoot.exceptions.AnalyseSemantiqueException;

public class Variable extends Expression {
    private String nom;

    public Variable(String nom, int n) {
        super(n);
        this.nom = nom;
    }

    @Override
    public void verifier() {
        if (!TableDeSymboles.getInstance().contientVariable(nom)) {
             new AnalyseSemantiqueException(noLigne, "Variable '" + nom + "' utilisée sans être déclarée.");
        }
    }



    @Override
    public String getType() {
        String type = TableDeSymboles.getInstance().getTypeVariable(nom);

        return (type != null) ? type : "inconnu";
    }

    @Override

    public String toMIPS() {
        StringBuilder sb = new StringBuilder();
        TableDeSymboles tds = TableDeSymboles.getInstance();
        int deplacement = tds.getDeplacementVariableLocale(nom);

        if (deplacement == -1) {
            sb.append("lw $v0, ").append(nom).append("   # Chargement variable globale\n");
        } else {
            sb.append("lw $v0, ").append(deplacement).append("($s7)   # Chargement variable locale/paramètre\n");
        }
        return sb.toString();
    }



    public String getNom() {
        return nom;
    }

}
