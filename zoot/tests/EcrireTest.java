package zoot.tests;
import org.junit.jupiter.api.Test;
import zoot.arbre.expressions.ConstanteChaine;
import zoot.arbre.expressions.ConstanteEntiere;
import zoot.arbre.instructions.Ecrire;

import static org.junit.jupiter.api.Assertions.*;

public class EcrireTest {

    @Test
    public void testToMIPS() {

        ConstanteEntiere constanteEntiere = new ConstanteEntiere("10", 1);
        Ecrire ecrireEntier = new Ecrire(constanteEntiere, 1);

        String mipsCodeEntier = ecrireEntier.toMIPS();
        assertTrue(mipsCodeEntier.contains("li $v0 , 10"));
        assertTrue(mipsCodeEntier.contains("move $a0 , $v0"));

        ConstanteChaine constanteChaine = new ConstanteChaine("Hello", 1);
        Ecrire ecrireChaine = new Ecrire(constanteChaine, 1);


        String mipsCodeChaine = ecrireChaine.toMIPS();
        assertTrue(mipsCodeChaine.contains("la $v0,"));
        assertTrue(mipsCodeChaine.contains("syscall"));
    }
}
