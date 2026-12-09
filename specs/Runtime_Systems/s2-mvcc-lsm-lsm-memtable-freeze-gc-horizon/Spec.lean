namespace Autoprize

def PLsmMemtableFreeze2CanGC (xmax oldestSnap : Nat) : Bool := decide (xmax ≤ oldestSnap)

def Statement : Prop :=
  ∀ xmax oldest active : Nat, oldest ≤ active →
    PLsmMemtableFreeze2CanGC xmax oldest = true → xmax ≤ active

end Autoprize
