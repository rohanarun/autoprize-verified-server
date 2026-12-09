namespace Autoprize

def PMvccWwConflict9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PMvccWwConflict9BackendFetches w ≤ 1 ∧ (0 < w → PMvccWwConflict9BackendFetches w = 1)

end Autoprize
