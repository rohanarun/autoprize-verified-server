namespace Autoprize

def PLsmTombstoneGc9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PLsmTombstoneGc9BackendFetches w ≤ 1 ∧ (0 < w → PLsmTombstoneGc9BackendFetches w = 1)

end Autoprize
