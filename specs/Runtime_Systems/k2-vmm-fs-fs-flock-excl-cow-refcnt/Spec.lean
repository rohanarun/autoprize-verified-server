namespace Autoprize

def PK2VmmFsFsFlockExcl3DecRef (rc : Nat) : Nat × Bool :=
  if rc ≤ 1 then (0, true) else (rc - 1, false)

def Statement : Prop :=
  ∀ rc : Nat, 1 < rc → (PK2VmmFsFsFlockExcl3DecRef rc).2 = false ∧ (PK2VmmFsFsFlockExcl3DecRef rc).1 + 1 = rc

end Autoprize
