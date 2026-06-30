package zoot.analyse;

import java_cup.runtime.*;
import zoot.exceptions.AnalyseLexicaleException;

%%

%class AnalyseurLexical
%public

%line
%column

%type Symbol
%eofval{
        return symbole(CodesLexicaux.EOF);
%eofval}

%cup

%{
    private StringBuilder chaine = new StringBuilder();
    private int dernierToken = -1;

    private Symbol symbole(int type) {
        dernierToken = type;
        return new Symbol(type, yyline, yycolumn);
    }

    private Symbol symbole(int type, Object value) {
        dernierToken = type;
        return new Symbol(type, yyline, yycolumn, value);
    }
%}

csteE = [0-9]+
idf = [a-zA-Z][a-zA-Z0-9]*
finDeLigne = \r|\n|\r\n
espace = {finDeLigne} | [ \t\f]

%state CSTCHAINE

%%

/* Gestion des chaînes */

<YYINITIAL> {
  \"                  { yybegin(CSTCHAINE); chaine.setLength(0); }
}

<CSTCHAINE> {
  \"                  { yybegin(YYINITIAL); return symbole(CodesLexicaux.CSTCHAINE, chaine.toString()); }

  [^\r\n\"\\]+        { chaine.append( yytext() ); }
  "\\b"               { chaine.append( '\b' ); }
  "\\t"               { chaine.append( '\t' ); }
  "\\n"               { chaine.append( '\n' ); }
  "\\f"               { chaine.append( '\f' ); }
  "\\r"               { chaine.append( '\r' ); }
  "\\\""              { chaine.append( '\"' ); }
  "\\'"               { chaine.append( '\'' ); }
  "\\\\"              { chaine.append( '\\' ); }

  \\.                 { throw new AnalyseLexicaleException(yyline, yycolumn, "Illegal escape sequence \""+yytext()+"\""); }
  {finDeLigne}        { throw new AnalyseLexicaleException(yyline, yycolumn, "Unterminated string at end of line"); }
}

/* Commentaires */
"//".*                { /* Ignorer */ }

/* Mots-clés */
"debut"               { return symbole(CodesLexicaux.DEBUT); }
"fin"                 { return symbole(CodesLexicaux.FIN); }
"ecrire"              { return symbole(CodesLexicaux.ECRIRE); }
"variables"           { return symbole(CodesLexicaux.VARIABLES); }
"entier"              { return symbole(CodesLexicaux.ENTIER); }
"booleen"             { return symbole(CodesLexicaux.BOOLEEN); }
"vrai"                { return new Symbol(CodesLexicaux.CSTBOOLEEN, "vrai"); }
"faux"                { return new Symbol(CodesLexicaux.CSTBOOLEEN, "faux"); }
"jusqua"              { return symbole(CodesLexicaux.JUSQUA); }
"repeter"             { return symbole(CodesLexicaux.REPETER); }
"finrepeter"          { return symbole(CodesLexicaux.FINREPETER); }
"si"                  { return symbole(CodesLexicaux.SI); }
"alors"               { return symbole(CodesLexicaux.ALORS); }
"sinon"               { return symbole(CodesLexicaux.SINON); }
"finsi"               { return symbole(CodesLexicaux.FINSI); }
"fonctions"          { return symbole(CodesLexicaux.FONCTIONS); }
"retourne"           { return symbole(CodesLexicaux.RETOURNE); }







/* Symboles spéciaux */
"="                   { return symbole(CodesLexicaux.EGAL); }
";"                   { return symbole(CodesLexicaux.POINTVIRGULE); }

/* Opérateurs binaires */
"+"                    { return symbole(CodesLexicaux.PLUS); }
"-" {
    /* Si le token précédent est une expression ou une parenthèse fermante, c'est un MOINS binaire */
    if (dernierToken == CodesLexicaux.CSTENTIERE || dernierToken == CodesLexicaux.IDF || dernierToken == CodesLexicaux.PARENTHESEFERMANTE) {
        return symbole(CodesLexicaux.MOINS);
    } else {
        return symbole(CodesLexicaux.UMOINS);
    }
}

"*"                    { return symbole(CodesLexicaux.MULT); }
"/"                    { return symbole(CodesLexicaux.DIV); }
"%"                    { return symbole(CodesLexicaux.MOD); }
"<"                    { return symbole(CodesLexicaux.INF); }
"<="                   { return symbole(CodesLexicaux.INFEGAL); }
">"                    { return symbole(CodesLexicaux.SUP); }
">="                   { return symbole(CodesLexicaux.SUPEGAL); }
"=="                   { return symbole(CodesLexicaux.DOUBLEEGAL); }
"!="                   { return symbole(CodesLexicaux.DIFFERENT); }
"et"                   { return symbole(CodesLexicaux.ET); }
"ou"                   { return symbole(CodesLexicaux.OU); }
"("                   { return symbole(CodesLexicaux.PARENTHESEOUVRANTE); }
")"                   { return symbole(CodesLexicaux.PARENTHESEFERMANTE); }
","                   { return symbole(CodesLexicaux.VIRGULE); }

/* Opérateurs unaires */
"non"                  { return symbole(CodesLexicaux.NON); }


/* Identificateurs et constantes */
{csteE}               { return symbole(CodesLexicaux.CSTENTIERE,yytext()); }
{idf}                 { return symbole(CodesLexicaux.IDF, yytext()); }

/* Espaces */
{espace}              { /* Ignorer les espaces et retours à la ligne */ }

/* Erreurs lexicales */
.                     { throw new AnalyseLexicaleException(yyline, yycolumn, yytext()); }
