namespace Autoprize

def PHpkeBaseAead7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PHpkeBaseAead7Apply (used chunk cap : Nat) : Nat :=
  if PHpkeBaseAead7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PHpkeBaseAead7Apply used chunk cap ≤ cap ∧ used ≤ PHpkeBaseAead7Apply used chunk cap

end Autoprize
