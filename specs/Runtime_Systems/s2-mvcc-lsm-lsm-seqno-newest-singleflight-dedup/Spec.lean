namespace Autoprize

def PLsmSeqnoNewest9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PLsmSeqnoNewest9BackendFetches w ≤ 1 ∧ (0 < w → PLsmSeqnoNewest9BackendFetches w = 1)

end Autoprize
