namespace Autoprize

def PBtreeMergeBal2CanGC (xmax oldestSnap : Nat) : Bool := decide (xmax ≤ oldestSnap)

def Statement : Prop :=
  ∀ xmax oldest active : Nat, oldest ≤ active →
    PBtreeMergeBal2CanGC xmax oldest = true → xmax ≤ active

end Autoprize
