namespace Autoprize

def PH2UppercaseHdrRej2Refill (tokens added : Nat) : Nat := min (tokens + added) 64

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 64 →
    t ≤ PH2UppercaseHdrRej2Refill t a ∧ PH2UppercaseHdrRej2Refill t a ≤ 64

end Autoprize
