namespace Autoprize

def combineKey (K : Nat -> Nat -> Nat -> Nat) (ssC ssQ ctx : Nat) : Nat :=
  K ssC ssQ ctx

def Statement : Prop :=
  ∀ (K : Nat -> Nat -> Nat -> Nat),
    (∀ c1 q1 t1 c2 q2 t2, K c1 q1 t1 = K c2 q2 t2 -> c1 = c2 ∧ q1 = q2 ∧ t1 = t2) ->
    (∀ c1 q1 t1 c2 q2 t2,
      (c1 ≠ c2 ∨ q1 ≠ q2 ∨ t1 ≠ t2) ->
      combineKey K c1 q1 t1 ≠ combineKey K c2 q2 t2) ∧
    (∀ c1 q1 t1 c2 q2 t2,
      combineKey K c1 q1 t1 = combineKey K c2 q2 t2 ->
      c1 = c2 ∧ q1 = q2 ∧ t1 = t2)

end Autoprize
