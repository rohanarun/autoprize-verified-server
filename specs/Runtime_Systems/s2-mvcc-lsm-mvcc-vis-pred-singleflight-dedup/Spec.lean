namespace Autoprize

def PMvccVisPred9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PMvccVisPred9BackendFetches w ≤ 1 ∧ (0 < w → PMvccVisPred9BackendFetches w = 1)

end Autoprize
