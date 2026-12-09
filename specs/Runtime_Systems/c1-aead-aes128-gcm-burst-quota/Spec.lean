namespace Autoprize

def PAes128Gcm7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PAes128Gcm7Apply (used chunk cap : Nat) : Nat :=
  if PAes128Gcm7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PAes128Gcm7Apply used chunk cap ≤ cap ∧ used ≤ PAes128Gcm7Apply used chunk cap

end Autoprize
