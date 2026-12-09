namespace Autoprize

def PBloomNoFalseNeg2CanGC (xmax oldestSnap : Nat) : Bool := decide (xmax ≤ oldestSnap)

def Statement : Prop :=
  ∀ xmax oldest active : Nat, oldest ≤ active →
    PBloomNoFalseNeg2CanGC xmax oldest = true → xmax ≤ active

end Autoprize
