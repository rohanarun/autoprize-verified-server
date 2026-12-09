namespace Autoprize

def PClassicMceliece3488646Combine (ssClassic ssPQ : Nat) : Nat :=
  ssClassic * 4096 + ssPQ

def Statement : Prop :=
  ∀ c1 c2 p1 p2 : Nat, p1 < 4096 → p2 < 4096 →
    PClassicMceliece3488646Combine c1 p1 = PClassicMceliece3488646Combine c2 p2 → c1 = c2 ∧ p1 = p2

end Autoprize
