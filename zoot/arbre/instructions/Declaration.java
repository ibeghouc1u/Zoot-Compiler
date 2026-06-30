package zoot.arbre.instructions;

import zoot.arbre.ArbreAbstrait;
import zoot.tds.TableDeSymboles;
import zoot.exceptions.AnalyseSemantiqueException;

public class Declaration extends ArbreAbstrait {
    private String nom;
    private String type;

    public Declaration(String nom, String type, int n) {
        super(n);
        this.nom = nom;
        this.type = type;
    }

    @Override
    public void verifier() {

        TableDeSymboles tds = TableDeSymboles.getInstance();


        tds.ajouterVariable(nom, type);
    }


    @Override
    public String toMIPS() {
        return "# Déclaration de " + nom + " en mémoire\n";
    }
    public String getNom() {
        return nom;
    }

    public String getType() {
        return type;
    }
}
