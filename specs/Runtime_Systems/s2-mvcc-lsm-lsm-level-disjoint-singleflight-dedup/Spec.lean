namespace Autoprize

def PLsmLevelDisjoint9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PLsmLevelDisjoint9BackendFetches w ≤ 1 ∧ (0 < w → PLsmLevelDisjoint9BackendFetches w = 1)

end Autoprize
