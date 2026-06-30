package zoot.tests;
import org.junit.jupiter.api.Test;
import zoot.arbre.expressions.ConstanteEntiere;

import static org.junit.jupiter.api.Assertions.*;

public class ConstanteEntiereTest {

    @Test
    public void testToMIPS() {
        ConstanteEntiere constante = new ConstanteEntiere("10", 1);

        String mipsCode = constante.toMIPS();
        assertTrue(mipsCode.contains("li $v0 , 10"));
        assertTrue(mipsCode.contains("mettre la valeur 10"));
    }
}
