namespace Autoprize

def PCacheS3fifoCap9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PCacheS3fifoCap9BackendFetches w ≤ 1 ∧ (0 < w → PCacheS3fifoCap9BackendFetches w = 1)

end Autoprize
