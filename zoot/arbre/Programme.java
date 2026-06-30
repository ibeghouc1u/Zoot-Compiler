package zoot.arbre;

import zoot.arbre.BlocDInstructions;
import zoot.arbre.instructions.Declaration;
import zoot.arbre.instructions.Fonction;
import zoot.exceptions.AnalyseSemantiqueException;
import zoot.tds.TableDeSymboles;

import java.util.ArrayList;

public class Programme extends ArbreAbstrait {
    protected BlocDInstructions instructions;
    private ArrayList<Fonction> fonctions;
    private ArrayList<Declaration> variablesGlobales;

    public Programme(ArrayList<Declaration> variables, BlocDInstructions li, ArrayList<Fonction> fonctions) {
        super(-1);
        this.instructions = li;
        this.fonctions = fonctions;
        this.variablesGlobales = variables;
    }

    @Override
    public void verifier() {
        TableDeSymboles tds = TableDeSymboles.getInstance();
        for (Declaration d : variablesGlobales) {
            tds.ajouterVariable(d.getNom(), d.getType());
        }
        instructions.verifier();
        for (Fonction f : fonctions) {
            f.verifier();
        }
        if (AnalyseSemantiqueException.aDesErreurs()) {
            AnalyseSemantiqueException.afficherErreurs();
            System.exit(1);
        }
    }

    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();

        sb.append(".data\n");
        ajouterConstantesChaines(sb);
        sb.append("vrai_str: .asciiz \"vrai\"\n");
        sb.append("faux_str: .asciiz \"faux\"\n");
        sb.append("msg_modulo_zero: .asciiz \"ERREUR: Division par zéro\\n\"\n");
        sb.append("erreur_div_zero: .asciiz \"ERREUR: Division par zéro\\n\"\n");

        ajouterVariables(sb);

        sb.append(".text\n");
        sb.append("main:\n");

        int tailleZone = TableDeSymboles.getInstance().getVariablesGlobales().size() * 4;

        if (tailleZone > 0) {
            sb.append("move $s7, $sp\n");
            sb.append("addi $sp, $sp, -").append(tailleZone).append("   # Réserver ").append(tailleZone).append(" octets pour les variables\n");
        }

        sb.append(instructions.toMIPS());

        if (tailleZone > 0) {
            sb.append("addi $sp, $sp, ").append(tailleZone).append("   # Libérer l'espace réservé\n");
        }

        sb.append("li $v0, 10\n");
        sb.append("syscall\n");
        for (Fonction f : fonctions) {
            String nomUnique = f.getNom() + "_" + f.getParametres().size();
            sb.append("\n# ----- Fonction : ").append(nomUnique).append(" -----\n");
            sb.append(f.toMIPS());
        }

        return sb.toString();
    }

    private void ajouterConstantesChaines(StringBuilder sb) {
        sb.append(TableDeSymboles.getInstance().toMIPSSegmentData());
    }

    private void ajouterVariables(StringBuilder sb) {
        for (String var : TableDeSymboles.getInstance().getVariablesGlobales().keySet()) {
            sb.append(var).append(": .word 0\n");
        }
    }
}
