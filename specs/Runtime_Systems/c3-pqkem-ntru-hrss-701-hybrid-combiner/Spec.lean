namespace Autoprize

def PNtruHrss7016Combine (ssClassic ssPQ : Nat) : Nat :=
  ssClassic * 8192 + ssPQ

def Statement : Prop :=
  ∀ c1 c2 p1 p2 : Nat, p1 < 8192 → p2 < 8192 →
    PNtruHrss7016Combine c1 p1 = PNtruHrss7016Combine c2 p2 → c1 = c2 ∧ p1 = p2

end Autoprize
