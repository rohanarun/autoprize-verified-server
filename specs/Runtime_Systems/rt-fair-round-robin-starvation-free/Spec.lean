namespace Autoprize

def scheduledAt (n cur step : Nat) : Nat :=
  (cur + step) % n

def Statement : Prop :=
  ∀ (n cur t : Nat),
    n > 0 →
    cur < n →
    t < n →
    ∃ k, k < n ∧ scheduledAt n cur k = t

end Autoprize