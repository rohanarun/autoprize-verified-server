namespace Autoprize

def PMvccReadYourOwn9BackendFetches (waiters : Nat) : Nat := if waiters = 0 then 0 else 1

def Statement : Prop :=
  ∀ w : Nat, PMvccReadYourOwn9BackendFetches w ≤ 1 ∧ (0 < w → PMvccReadYourOwn9BackendFetches w = 1)

end Autoprize
