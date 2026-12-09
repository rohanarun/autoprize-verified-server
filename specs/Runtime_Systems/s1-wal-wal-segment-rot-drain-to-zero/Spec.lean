namespace Autoprize

def PWalSegmentRot6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalSegmentRot6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalSegmentRot6Drain n n = 0

end Autoprize
