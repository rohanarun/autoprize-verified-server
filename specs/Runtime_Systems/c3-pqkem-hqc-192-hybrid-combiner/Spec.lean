namespace Autoprize

def PHqc1926Combine (ssClassic ssPQ : Nat) : Nat :=
  ssClassic * 257 + ssPQ

def Statement : Prop :=
  ∀ c1 c2 p1 p2 : Nat, p1 < 257 → p2 < 257 →
    PHqc1926Combine c1 p1 = PHqc1926Combine c2 p2 → c1 = c2 ∧ p1 = p2

end Autoprize
