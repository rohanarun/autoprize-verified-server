namespace Autoprize

def PFrodokem6406Combine (ssClassic ssPQ : Nat) : Nat :=
  ssClassic * 32768 + ssPQ

def Statement : Prop :=
  ∀ c1 c2 p1 p2 : Nat, p1 < 32768 → p2 < 32768 →
    PFrodokem6406Combine c1 p1 = PFrodokem6406Combine c2 p2 → c1 = c2 ∧ p1 = p2

end Autoprize
