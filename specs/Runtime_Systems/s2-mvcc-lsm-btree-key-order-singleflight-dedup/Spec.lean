namespace Autoprize

def PBtreeKeyOrder9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PBtreeKeyOrder9BackendFetches w ≤ 1 ∧ (0 < w → PBtreeKeyOrder9BackendFetches w = 1)

end Autoprize
