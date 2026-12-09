namespace Autoprize

def PW3cTraceparent6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PW3cTraceparent6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PW3cTraceparent6Drain n n = 0

end Autoprize
