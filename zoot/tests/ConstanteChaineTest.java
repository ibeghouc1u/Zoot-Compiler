package zoot.tests;
import org.junit.jupiter.api.Test;
import zoot.arbre.expressions.ConstanteChaine;

import static org.junit.jupiter.api.Assertions.*;

public class ConstanteChaineTest {

    @Test
    public void testToMIPS() {
        ConstanteChaine constante = new ConstanteChaine("Hello", 1);

        String mipsCode = constante.toMIPS();
        assertTrue(mipsCode.contains("la $v0,"));
    }

    @Test
    public void testToMIPSSegmentData() {
        ConstanteChaine constante = new ConstanteChaine("Hello", 1);

        String segmentData = constante.toMIPSSegmentData();
        assertTrue(segmentData.contains("Hello"));
        assertTrue(segmentData.contains(".asciiz"));
    }
}
