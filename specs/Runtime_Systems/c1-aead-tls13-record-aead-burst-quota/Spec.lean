namespace Autoprize

def PTls13RecordAead7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PTls13RecordAead7Apply (used chunk cap : Nat) : Nat :=
  if PTls13RecordAead7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PTls13RecordAead7Apply used chunk cap ≤ cap ∧ used ≤ PTls13RecordAead7Apply used chunk cap

end Autoprize
