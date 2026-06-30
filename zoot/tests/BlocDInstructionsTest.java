package zoot.tests;
import org.junit.jupiter.api.Test;
import zoot.arbre.BlocDInstructions;
import zoot.arbre.expressions.ConstanteChaine;
import zoot.arbre.instructions.Ecrire;

import static org.junit.jupiter.api.Assertions.*;

public class BlocDInstructionsTest {

    @Test
    public void testToMIPS() {
        ConstanteChaine constanteChaine = new ConstanteChaine("Hello", 1);
        Ecrire ecrire = new Ecrire(constanteChaine, 1);

        BlocDInstructions bloc = new BlocDInstructions(1);
        bloc.ajouter(ecrire);

        String mipsCode = bloc.toMIPS();
        assertNotNull(mipsCode);
        assertTrue(mipsCode.contains("la $v0,"));
        assertTrue(mipsCode.contains("syscall"));
    }
}
