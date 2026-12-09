namespace Autoprize

def PWgTransportAead7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PWgTransportAead7Apply (used chunk cap : Nat) : Nat :=
  if PWgTransportAead7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PWgTransportAead7Apply used chunk cap ≤ cap ∧ used ≤ PWgTransportAead7Apply used chunk cap

end Autoprize
