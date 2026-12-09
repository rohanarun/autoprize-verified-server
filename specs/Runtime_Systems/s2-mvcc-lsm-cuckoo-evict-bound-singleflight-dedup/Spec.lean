namespace Autoprize

def PCuckooEvictBound9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PCuckooEvictBound9BackendFetches w ≤ 1 ∧ (0 < w → PCuckooEvictBound9BackendFetches w = 1)

end Autoprize
