namespace Autoprize

def PK2VmmFsVmmIommuDma3DecRef (rc : Nat) : Nat × Bool :=
  if rc ≤ 1 then (0, true) else (rc - 1, false)

def Statement : Prop :=
  ∀ rc : Nat, 1 < rc → (PK2VmmFsVmmIommuDma3DecRef rc).2 = false ∧ (PK2VmmFsVmmIommuDma3DecRef rc).1 + 1 = rc

end Autoprize
