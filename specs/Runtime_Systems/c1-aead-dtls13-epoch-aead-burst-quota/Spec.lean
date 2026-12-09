namespace Autoprize

def PDtls13EpochAead7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PDtls13EpochAead7Apply (used chunk cap : Nat) : Nat :=
  if PDtls13EpochAead7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PDtls13EpochAead7Apply used chunk cap ≤ cap ∧ used ≤ PDtls13EpochAead7Apply used chunk cap

end Autoprize
