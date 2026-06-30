package zoot.arbre.expressions;

import zoot.exceptions.AnalyseSemantiqueException;
import zoot.tds.TableDeSymboles;

import java.util.ArrayList;

public class AppelFonction extends Expression {
    private String nom;
    private ArrayList<Expression> parametres;
    private String cleUnique;

    public AppelFonction(String nom, ArrayList<Expression> parametres, int ligne) {
        super(ligne);
        this.nom = nom;
        this.parametres = parametres;
        this.cleUnique = nom + "#" + parametres.size();
    }

    @Override
    public void verifier() {
        TableDeSymboles tds = TableDeSymboles.getInstance();

        if (!tds.contientFonction(nom, parametres.size())) {
             new AnalyseSemantiqueException(noLigne, "Appel à une fonction '" + nom + "' avec " + parametres.size() + " paramètre(s) non déclarée.");
        }

        ArrayList<String> typesAttendus = tds.getTypesParametresFonction(nom, parametres.size());

        for (int i = 0; i < parametres.size(); i++) {
            parametres.get(i).verifier();
            String typeParam = parametres.get(i).getType();
            String attendu = typesAttendus.get(i);

            if (!typeParam.equals(attendu)) {
                 new AnalyseSemantiqueException(noLigne,
                        "Type du paramètre " + (i + 1) + " incorrect dans l’appel à '" + nom +
                                "'. Attendu : " + attendu + ", Obtenu : " + typeParam);
            }
        }
    }

    @Override
    public String getType() {
        return TableDeSymboles.getInstance().getTypeFonction(nom, parametres.size());
    }

    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();

        String labelMIPS = nom + "_" + parametres.size();

        sb.append("# Appel fonction : ").append(nom).append("\n");
        for (int i = parametres.size() - 1; i >= 0; i--) {
            sb.append("# Évaluation du paramètre ").append(i + 1).append("\n");
            sb.append(parametres.get(i).toMIPS());
            sb.append("addi $sp, $sp, -4\n");
            sb.append("sw $v0, 0($sp)   # Empilement paramètre\n");
        }

        // 🔽 2. Sauvegarde de $ra
        sb.append("# Sauvegarde de $ra\n");
        sb.append("addi $sp, $sp, -4\n");
        sb.append("sw $ra, 0($sp)\n");
        sb.append("jal ").append(labelMIPS).append("\n");
        sb.append("# Restauration de $ra\n");
        sb.append("lw $ra, 0($sp)\n");
        sb.append("addi $sp, $sp, 4\n");
        if (!parametres.isEmpty()) {
            sb.append("# Nettoyage des paramètres de la pile\n");
            sb.append("addi $sp, $sp, ").append(parametres.size() * 4).append("\n");
        }

        return sb.toString();
    }

}
