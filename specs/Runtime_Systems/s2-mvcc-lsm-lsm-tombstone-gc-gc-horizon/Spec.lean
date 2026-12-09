namespace Autoprize

def PLsmTombstoneGc2CanGC (xmax oldestSnap : Nat) : Bool := decide (xmax ≤ oldestSnap)

def Statement : Prop :=
  ∀ xmax oldest active : Nat, oldest ≤ active →
    PLsmTombstoneGc2CanGC xmax oldest = true → xmax ≤ active

end Autoprize
