namespace Autoprize

def PLsmMemtableFreeze9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PLsmMemtableFreeze9BackendFetches w ≤ 1 ∧ (0 < w → PLsmMemtableFreeze9BackendFetches w = 1)

end Autoprize
