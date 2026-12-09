namespace Autoprize

def PCuckooEvictBound5Resolve (s1 v1 s2 v2 : Nat) : Nat × Nat :=
  if s1 ≥ s2 then (s1, v1) else (s2, v2)

def Statement : Prop :=
  ∀ s1 v1 s2 v2 : Nat,
    (PCuckooEvictBound5Resolve s1 v1 s2 v2).1 = max s1 s2

end Autoprize
