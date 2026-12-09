namespace Autoprize

def PFrodokem13446Combine (ssClassic ssPQ : Nat) : Nat :=
  ssClassic * 65536 + ssPQ

def Statement : Prop :=
  ∀ c1 c2 p1 p2 : Nat, p1 < 65536 → p2 < 65536 →
    PFrodokem13446Combine c1 p1 = PFrodokem13446Combine c2 p2 → c1 = c2 ∧ p1 = p2

end Autoprize
