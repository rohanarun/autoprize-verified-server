namespace Autoprize

def verifyDual (M : Nat -> Nat -> Nat) (activeSecret prevSecret graceEnd now msg sig : Nat) : Bool :=
  decide (sig = M activeSecret msg) ||
  (decide (now < graceEnd) && decide (sig = M prevSecret msg))

def Statement : Prop :=
  ∀ (M : Nat -> Nat -> Nat),
    (∀ k1 m1 k2 m2, M k1 m1 = M k2 m2 -> k1 = k2 ∧ m1 = m2) ->
    ∀ activeSecret prevSecret graceEnd now msg,
      verifyDual M activeSecret prevSecret graceEnd now msg (M activeSecret msg) = true ∧
      (now < graceEnd ->
        verifyDual M activeSecret prevSecret graceEnd now msg (M prevSecret msg) = true) ∧
      (graceEnd ≤ now -> activeSecret ≠ prevSecret ->
        verifyDual M activeSecret prevSecret graceEnd now msg (M prevSecret msg) = false)

end Autoprize
