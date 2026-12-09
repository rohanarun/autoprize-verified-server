namespace Autoprize

def PBtreeLatchCrab9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PBtreeLatchCrab9BackendFetches w ≤ 1 ∧ (0 < w → PBtreeLatchCrab9BackendFetches w = 1)

end Autoprize
