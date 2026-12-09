namespace Autoprize

def PMvccSsiRwCycle9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PMvccSsiRwCycle9BackendFetches w ≤ 1 ∧ (0 < w → PMvccSsiRwCycle9BackendFetches w = 1)

end Autoprize
