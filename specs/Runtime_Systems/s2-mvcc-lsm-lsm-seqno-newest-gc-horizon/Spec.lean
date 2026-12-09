namespace Autoprize

def PLsmSeqnoNewest2CanGC (xmax oldestSnap : Nat) : Bool := decide (xmax ≤ oldestSnap)

def Statement : Prop :=
  ∀ xmax oldest active : Nat, oldest ≤ active →
    PLsmSeqnoNewest2CanGC xmax oldest = true → xmax ≤ active

end Autoprize
