namespace Autoprize

def PWal2pcPrepare6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWal2pcPrepare6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWal2pcPrepare6Drain n n = 0

end Autoprize
