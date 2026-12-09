namespace Autoprize

def PE2eAcmeCtOcsp4ApplyOnce (applied : Bool) (count : Nat) : Bool × Nat :=
  if applied then (true, count) else (true, count + 1)

def PE2eAcmeCtOcsp4RetryN : Nat → Bool × Nat → Bool × Nat
  | 0, st => st
  | k + 1, st => PE2eAcmeCtOcsp4RetryN k (PE2eAcmeCtOcsp4ApplyOnce st.1 st.2)

def Statement : Prop :=
  ∀ k c : Nat, 0 < k → (PE2eAcmeCtOcsp4RetryN k (false, c)).2 = c + 1

end Autoprize
