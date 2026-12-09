namespace Autoprize

def PE2eTenantIsoFull4ApplyOnce (applied : Bool) (count : Nat) : Bool × Nat :=
  if applied then (true, count) else (true, count + 1)

def PE2eTenantIsoFull4RetryN : Nat → Bool × Nat → Bool × Nat
  | 0, st => st
  | k + 1, st => PE2eTenantIsoFull4RetryN k (PE2eTenantIsoFull4ApplyOnce st.1 st.2)

def Statement : Prop :=
  ∀ k c : Nat, 0 < k → (PE2eTenantIsoFull4RetryN k (false, c)).2 = c + 1

end Autoprize
