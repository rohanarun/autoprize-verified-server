namespace Autoprize

def PK2VmmFsFsJournalTx3DecRef (rc : Nat) : Nat × Bool :=
  if rc ≤ 1 then (0, true) else (rc - 1, false)

def Statement : Prop :=
  ∀ rc : Nat, 1 < rc → (PK2VmmFsFsJournalTx3DecRef rc).2 = false ∧ (PK2VmmFsFsJournalTx3DecRef rc).1 + 1 = rc

end Autoprize
