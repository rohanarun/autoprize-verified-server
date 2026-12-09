namespace Autoprize

def PWalRingTailWrap6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalRingTailWrap6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalRingTailWrap6Drain n n = 0

end Autoprize
