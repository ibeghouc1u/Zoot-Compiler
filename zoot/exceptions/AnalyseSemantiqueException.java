package zoot.exceptions;

import java.util.ArrayList;
import java.util.List;

public class AnalyseSemantiqueException extends AnalyseException {
    private static final List<String> erreurs = new ArrayList<>();

    public AnalyseSemantiqueException(int ligne, String message) {
        super(" ERREUR SÉMANTIQUE : Ligne " + ligne + " ➝ " + message);
        erreurs.add("ERREUR SÉMANTIQUE : Ligne " + ligne + " ➝ " + message);
    }


    public static boolean aDesErreurs() {
        return !erreurs.isEmpty();
    }


    public static void afficherErreurs() {
        for (String erreur : erreurs) {
            System.err.println(erreur);
        }
    }


    public static void reinitialiserErreurs() {
        erreurs.clear();
    }
}
