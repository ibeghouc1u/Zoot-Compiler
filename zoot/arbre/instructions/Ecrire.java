package zoot.arbre.instructions;

import zoot.FabriqueDEtiquettes;
import zoot.arbre.expressions.ConstanteChaine;
import zoot.arbre.expressions.ConstanteEntiere;
import zoot.arbre.expressions.Expression;
import zoot.arbre.expressions.Variable;
import zoot.exceptions.AnalyseSemantiqueException;
import zoot.tds.TableDeSymboles;

public class Ecrire extends Instruction {
    protected Expression exp;

    public Ecrire(Expression e, int n) {
        super(n);
        exp = e;
    }

    @Override
    public void verifier() {
        exp.verifier();

        String type = exp.getType();
        if (!type.equals("entier") && !type.equals("chaine") && !type.equals("booleen")) {
            new AnalyseSemantiqueException(noLigne, "Type non supporté pour ecrire : " + type);
        }


        if (exp instanceof Variable) {
            String nomVar = ((Variable) exp).getNom();
            if (!TableDeSymboles.getInstance().estInitialisee(nomVar)) {
                new AnalyseSemantiqueException(noLigne, "Variable '" + nomVar + "' utilisée sans être initialisée.");
            }
        }
    }



    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();
        TableDeSymboles tds = TableDeSymboles.getInstance();


        if (exp instanceof Variable) {
            String nomVar = ((Variable) exp).getNom();
            int deplacement = tds.getDeplacementVariableLocale(nomVar);

            if (deplacement == -1) {
                sb.append("lw $v0, ").append(nomVar).append("   # Chargement variable globale\n");
            } else {
                sb.append("lw $v0, ").append(deplacement).append("($s7)   # Chargement variable locale/paramètre\n");
            }
        } else {
            sb.append(exp.toMIPS());
        }

        String type = exp.getType();
        String etqFaux = "faux_label_" + FabriqueDEtiquettes.nouvelleEtiquette();
        String etqPrint = "print_bool_" + FabriqueDEtiquettes.nouvelleEtiquette();

        switch (type) {
            case "entier":
                sb.append("move $a0, $v0   # Affichage entier\n");
                sb.append("li $v0, 1\n");
                break;

            case "booleen":
                sb.append("move $a0, $v0   # Affichage booléen\n");
                sb.append("beq $a0, $zero, ").append(etqFaux).append("\n");
                sb.append("la $a0, vrai_str\n");
                sb.append("j ").append(etqPrint).append("\n");
                sb.append(etqFaux).append(":\n");
                sb.append("la $a0, faux_str\n");
                sb.append(etqPrint).append(":\n");
                sb.append("li $v0, 4\n");
                break;

            case "chaine":
                if (exp instanceof ConstanteChaine) {
                    sb.append("la $a0, ").append(((ConstanteChaine) exp).getEtiquetteMIPS()).append("   # Affichage chaîne\n");
                } else {
                    sb.append("move $a0, $v0\n");
                }
                sb.append("li $v0, 4\n");
                break;
        }

        sb.append("syscall\n");
        return sb.toString();
    }







    public boolean estEcrire() {
        return true;
    }

    @Override
    public Expression getexpression() {
        return this.exp;
    }
}
