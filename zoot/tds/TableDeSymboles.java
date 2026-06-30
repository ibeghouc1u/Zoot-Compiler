package zoot.tds;

import zoot.arbre.expressions.ConstanteChaine;
import zoot.exceptions.AnalyseSemantiqueException;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

public class TableDeSymboles {
    private static final TableDeSymboles instance = new TableDeSymboles();

    protected ArrayList<ConstanteChaine> cstChaine = new ArrayList<>();
    private HashMap<String, String> variablesGlobales = new HashMap<>();
    private HashMap<String, Boolean> variablesGlobalesInitialisees = new HashMap<>();
    private HashMap<String, String> variablesLocales = new HashMap<>();
    private HashMap<String, Boolean> variablesLocalesInitialisees = new HashMap<>();
    private HashMap<String, String> fonctions = new HashMap<>();
    private HashMap<String, ArrayList<String>> signaturesFonctions = new HashMap<>();

    private HashMap<String, HashMap<String, String>> variablesLocalesParFonction = new HashMap<>();
    private HashMap<String, ArrayList<String>> parametresParFonction = new HashMap<>();

    private boolean contexteLocal = false;
    private String fonctionCourante = null;
    private ArrayList<String> parametresCourants = new ArrayList<>();

    private TableDeSymboles() {}

    public static TableDeSymboles getInstance() {
        return instance;
    }


    public void ajouter(ConstanteChaine c) {
        if (!cstChaine.contains(c)) {
            cstChaine.add(c);
        }
    }

    public String toMIPSSegmentData() {
        StringBuilder sb = new StringBuilder("");
        for (ConstanteChaine c : cstChaine) {
            sb.append(c.toMIPSSegmentData());
        }
        return sb.toString();
    }

    public boolean ajouterVariable(String nom, String type) {



        if (contexteLocal) {
            if (variablesLocales.containsKey(nom)) {
                new AnalyseSemantiqueException(-1,
                        "La variable locale '" + nom + "' est déjà déclarée dans cette fonction !");
            }
            variablesLocales.put(nom, type);
            variablesLocalesInitialisees.put(nom, false);
            if (fonctionCourante != null) {
                variablesLocalesParFonction
                        .computeIfAbsent(fonctionCourante, k -> new HashMap<>())
                        .put(nom, type);
            }

        } else {
            if (variablesGlobales.containsKey(nom)) {
                new AnalyseSemantiqueException(-1,
                        "Variable globale '" + nom + "' déjà déclarée !");
            }
            variablesGlobales.put(nom, type);
            variablesGlobalesInitialisees.put(nom, false);

        }

        return true;
    }



    public String getTypeVariable(String nom) {
        if (contexteLocal) {
            if (variablesLocales.containsKey(nom)) {
                return variablesLocales.get(nom);
            }
            if (fonctionCourante != null) {
                ArrayList<String> nomsParametres = getNomsParametresFonction(fonctionCourante);
                ArrayList<String> typesParametres = getTypesParametresFonction(fonctionCourante, nomsParametres.size());
                int index = nomsParametres.indexOf(nom);
                if (index != -1) {
                    return typesParametres.get(index);
                }
            }
        }

        if (variablesGlobales.containsKey(nom)) {
            return variablesGlobales.get(nom);
        }

        throw new RuntimeException(" Variable '" + nom + "' non déclarée.");
    }


    public boolean contientVariable(String nom) {
        if (contexteLocal) {
            if (variablesLocales.containsKey(nom)) {
                return true;
            }
            if (fonctionCourante != null) {
                ArrayList<String> nomsParametres = getNomsParametresFonction(fonctionCourante);
                if (nomsParametres.contains(nom)) {
                    return true;
                }
            }
        }
        if (variablesGlobales.containsKey(nom)) {
            return true;
        }
        return false;
    }

    public void initialiserVariable(String nom) {
        if (contexteLocal && variablesLocales.containsKey(nom)) {
            variablesLocalesInitialisees.put(nom, true);
        } else if (variablesGlobales.containsKey(nom)) {
            variablesGlobalesInitialisees.put(nom, true);
        } else {
             new AnalyseSemantiqueException(-1,
                    "Tentative d'initialiser une variable non déclarée : '" + nom + "'");
        }
    }


    public boolean estInitialisee(String nom) {
        if (contexteLocal) {
            if (variablesLocalesInitialisees.getOrDefault(nom, false)) {
                return true;
            }
            return variablesGlobalesInitialisees.getOrDefault(nom, false);
        }
        return variablesGlobalesInitialisees.getOrDefault(nom, false);
    }

    public boolean ajouterFonction(String nom, String typeRetour, ArrayList<String> typesParametres, int ligne) {
        String cle = nom + "#" + typesParametres.size();

        if (variablesGlobales.containsKey(nom)) {
            throw new AnalyseSemantiqueException(ligne,
                    "Le nom '" + nom + "' est déjà utilisé comme variable globale, impossible de déclarer une fonction.");
        }

        for (HashMap<String, String> vars : variablesLocalesParFonction.values()) {
            if (vars.containsKey(nom)) {
                throw new AnalyseSemantiqueException(ligne,
                        "Le nom '" + nom + "' est déjà utilisé comme variable locale dans une autre fonction.");
            }
        }

        if (fonctions.containsKey(cle)) {
            throw new AnalyseSemantiqueException(ligne,
                    "La fonction '" + nom + "' avec " + typesParametres.size() + " paramètre(s) est déjà déclarée.");
        }

        fonctions.put(cle, typeRetour);
        signaturesFonctions.put(cle, typesParametres);
        parametresParFonction.put(cle, new ArrayList<>());

        return true;
    }



    public boolean contientFonction(String nom, int nbParams) {
        return fonctions.containsKey(nom + "#" + nbParams);
    }


    public String getTypeFonction(String nom, int nbParams) {
        return fonctions.get(nom + "#" + nbParams);
    }

    public ArrayList<String> getTypesParametresFonction(String nom, int nbParams) {
        return signaturesFonctions.get(nom + "#" + nbParams);
    }


    public void entrerDansFonction(String nom, ArrayList<String> nomsParametres, ArrayList<String> typesParametres) {
        contexteLocal = true;
        fonctionCourante = nom;
        parametresCourants.clear();
        variablesLocales.clear();
        variablesLocalesInitialisees.clear();
        for (int i = 0; i < nomsParametres.size(); i++) {
            String param = nomsParametres.get(i);
            variablesLocales.put(param, typesParametres.get(i));
            variablesLocalesInitialisees.put(param, true);
            parametresCourants.add(param);

            parametresParFonction.get(nom).add(param);

        }
    }



    public ArrayList<String> getNomsParametresFonction(String nom) {
        if (!signaturesFonctions.containsKey(nom)) {
            throw new RuntimeException("Erreur : Fonction '" + nom + "' non déclarée.");
        }
        return new ArrayList<>(parametresParFonction.getOrDefault(nom, new ArrayList<>()));
    }

    public void sortirDeFonction() {
        contexteLocal = false;
        fonctionCourante = null;
        variablesLocales.clear();
        variablesLocalesInitialisees.clear();
        parametresCourants.clear();

    }

    public boolean estDansFonction() {
        return contexteLocal;
    }

    public String getTypeFonctionCourante() {
        if (fonctionCourante == null) {
            throw new RuntimeException("Erreur : Aucune fonction en cours d'exécution.");
        }
        return fonctions.get(fonctionCourante);
    }

    public int getDeplacementVariableLocale(String nom) {
        if (contexteLocal && fonctionCourante != null) {

            ArrayList<String> params = parametresParFonction.getOrDefault(fonctionCourante, new ArrayList<>());
            int paramIndex = params.indexOf(nom);
            if (paramIndex != -1) {
                int offset = 12 + paramIndex * 4;

                return offset;
            }

            HashMap<String, String> locals = variablesLocalesParFonction.getOrDefault(fonctionCourante, new HashMap<>());
            List<String> localNames = new ArrayList<>(locals.keySet());
            int localIndex = localNames.indexOf(nom);
            if (localIndex != -1) {
                int offset = -(localIndex + 1) * 4;

                return offset;
            }
        }
        if (variablesGlobales.containsKey(nom)) {
            return -1;
        }

        throw new RuntimeException("Erreur : Variable '" + nom + "' non déclarée.");
    }

    public int getTailleZoneDesVariablesLocales() {
        if (contexteLocal && fonctionCourante != null) {
            int paramCount = parametresParFonction.getOrDefault(fonctionCourante, new ArrayList<>()).size();
            int localVarCount = variablesLocalesParFonction.getOrDefault(fonctionCourante, new HashMap<>()).size();
            return (paramCount + localVarCount) * 4;
        }
        return 0;
    }

    public HashMap<String, String> getVariablesGlobales() {
        return variablesGlobales;
    }


}