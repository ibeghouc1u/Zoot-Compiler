package zoot.arbre;

import zoot.arbre.instructions.Instruction;
import java.util.ArrayList;
import java.util.List;

public class BlocDInstructions extends ArbreAbstrait {
    protected ArrayList<Instruction> instructions = new ArrayList<>();

    public BlocDInstructions(int n) {
        super(n);
    }

    public void ajouter(Instruction i) {
        instructions.add(i);
    }

    @Override
    public void verifier() {
        for (Instruction inst : instructions) {

            inst.verifier();
        }
    }

    @Override
    public String toMIPS() {
        StringBuilder strBuilder = new StringBuilder();
        for (Instruction inst : instructions) {
            strBuilder.append(inst.toMIPS()).append("\n");
        }
        return strBuilder.toString();
    }

    public ArrayList<Instruction> getInstructions() {
        return instructions;
    }


}
