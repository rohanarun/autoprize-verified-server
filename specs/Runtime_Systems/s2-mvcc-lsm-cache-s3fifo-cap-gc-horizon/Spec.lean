namespace Autoprize

def PCacheS3fifoCap2CanGC (xmax oldestSnap : Nat) : Bool := decide (xmax ≤ oldestSnap)

def Statement : Prop :=
  ∀ xmax oldest active : Nat, oldest ≤ active →
    PCacheS3fifoCap2CanGC xmax oldest = true → xmax ≤ active

end Autoprize
