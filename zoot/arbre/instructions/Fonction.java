package zoot.arbre.instructions;

import zoot.arbre.BlocDInstructions;
import zoot.arbre.expressions.Expression;
import zoot.exceptions.AnalyseSemantiqueException;
import zoot.tds.TableDeSymboles;

import java.util.ArrayList;

public class Fonction extends Instruction {
    private String nom;
    private String type;
    private BlocDInstructions bloc;
    private ArrayList<Declaration> parametres;
    private ArrayList<Declaration> variablesLocales;


    public Fonction(String nom, String type, ArrayList<Declaration> parametres, ArrayList<Declaration> variablesLocales, BlocDInstructions bloc, int ligne) {
        super(ligne);
        this.nom = nom;
        this.type = type;
        this.parametres = parametres;
        this.variablesLocales = variablesLocales != null ? variablesLocales : new ArrayList<>(); // Par défaut, liste vide si null
        this.bloc = bloc;
    }

    @Override

    public void verifier() {
        TableDeSymboles tds = TableDeSymboles.getInstance();


        ArrayList<String> noms = new ArrayList<>();
        ArrayList<String> types = new ArrayList<>();
        for (Declaration d : parametres) {
            noms.add(d.getNom());
            types.add(d.getType());
        }


        String cleFonction = nom + "#" + parametres.size();


        if (!tds.contientFonction(nom, parametres.size())) {
            tds.ajouterFonction(nom, type, types, noLigne);
        }


        tds.entrerDansFonction(cleFonction, noms, types);


        for (Declaration var : variablesLocales) {
            tds.ajouterVariable(var.getNom(), var.getType());
        }


        bloc.verifier();


        if (!contientAuMoinsUnRetourne(bloc) && !type.equals("vide")) {
            throw new AnalyseSemantiqueException(noLigne,
                    "La fonction '" + nom + "' doit contenir au moins une instruction retourne.");
        }


        for (Instruction inst : bloc.getInstructions()) {
            if (inst instanceof Retourne) {
                Retourne ret = (Retourne) inst;
                String typeRetourne = ret.getexpression().getType();
                if (!typeRetourne.equals(type)) {
                    throw new AnalyseSemantiqueException(noLigne,
                            "Type de retour invalide dans la fonction '" + nom +
                                    "'. Attendu : '" + type + "', Obtenu : '" + typeRetourne + "'");
                }
            }
        }


        tds.sortirDeFonction();
    }


    @Override
    public String toMIPS() {
        StringBuilder sb = new StringBuilder();

        String nomComplet = nom + "#" + parametres.size();
        String labelMIPS = nom + "_" + parametres.size();

        sb.append(labelMIPS).append(":\n");
        sb.append("# Début de la fonction ").append(nomComplet).append("\n");

        sb.append("\taddi $sp, $sp, -8\n");
        sb.append("\tsw $ra, 4($sp)\n");
        sb.append("\tsw $s7, 0($sp)\n");
        sb.append("\tmove $s7, $sp\n");

        ArrayList<String> noms = new ArrayList<>();
        ArrayList<String> types = new ArrayList<>();
        for (Declaration d : parametres) {
            noms.add(d.getNom());
            types.add(d.getType());
        }

        TableDeSymboles tds = TableDeSymboles.getInstance();
        tds.entrerDansFonction(nomComplet, noms, types);
        for (Declaration var : variablesLocales) {
            tds.ajouterVariable(var.getNom(), var.getType());
        }

        int tailleZone = tds.getTailleZoneDesVariablesLocales();
        if (tailleZone > 0) {
            sb.append("\taddi $sp, $sp, -").append(tailleZone).append("   # Réserver variables locales\n");
        }

        sb.append(bloc.toMIPS());
        if (tailleZone > 0) {
            sb.append("\taddi $sp, $sp, ").append(tailleZone).append("   # Libération variables locales\n");
        }

        sb.append("\tlw $ra, 4($s7)\n");
        sb.append("\tlw $s7, 0($s7)\n");
        sb.append("\taddi $sp, $sp, 8\n");
        sb.append("\tjr $ra\n");

        tds.sortirDeFonction();

        return sb.toString();
    }


    @Override
    public Expression getexpression() {
        return null;
    }

    public String getType() {
        return type;
    }

    public String getNom() {
        return nom;
    }

    public ArrayList<Declaration> getVariablesLocales() {
        return variablesLocales;
    }

    private boolean contientAuMoinsUnRetourne(BlocDInstructions bloc) {
        for (Instruction inst : bloc.getInstructions()) {
            if (inst instanceof Retourne) {
                return true;
            } else if (inst instanceof Condition) {
                Condition cond = (Condition) inst;
                if (contientAuMoinsUnRetourne(cond.blocAlors)) {
                    return true;
                }
                if (cond.blocSinon != null && contientAuMoinsUnRetourne(cond.blocSinon)) {
                    return true;
                }
            }

        }
        return false;
    }


    public ArrayList<Declaration> getParametres() {
        return parametres;
    }

}