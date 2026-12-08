namespace Autoprize

def InRange (addr lo hi : Nat) : Prop :=
  lo ≤ addr ∧ addr < hi

def Statement : Prop :=
  ∀ (guardBase guardSize stackTop sp frameSize addr : Nat),
    guardBase + guardSize ≤ sp →
    sp + frameSize ≤ stackTop →
    InRange addr sp (sp + frameSize) →
    ¬ InRange addr guardBase (guardBase + guardSize)

end Autoprize