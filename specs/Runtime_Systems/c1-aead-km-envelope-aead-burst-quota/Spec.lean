namespace Autoprize

def PKmEnvelopeAead7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PKmEnvelopeAead7Apply (used chunk cap : Nat) : Nat :=
  if PKmEnvelopeAead7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PKmEnvelopeAead7Apply used chunk cap ≤ cap ∧ used ≤ PKmEnvelopeAead7Apply used chunk cap

end Autoprize
