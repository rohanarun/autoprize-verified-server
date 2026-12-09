namespace Autoprize

def PPromLabelCard6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PPromLabelCard6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PPromLabelCard6Drain n n = 0

end Autoprize
