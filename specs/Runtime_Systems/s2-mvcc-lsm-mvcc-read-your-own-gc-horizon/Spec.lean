namespace Autoprize

def PMvccReadYourOwn2CanGC (xmax oldestSnap : Nat) : Bool := decide (xmax ≤ oldestSnap)

def Statement : Prop :=
  ∀ xmax oldest active : Nat, oldest ≤ active →
    PMvccReadYourOwn2CanGC xmax oldest = true → xmax ≤ active

end Autoprize
