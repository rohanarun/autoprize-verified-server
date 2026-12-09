namespace Autoprize

def PAes256Gcm7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PAes256Gcm7Apply (used chunk cap : Nat) : Nat :=
  if PAes256Gcm7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PAes256Gcm7Apply used chunk cap ≤ cap ∧ used ≤ PAes256Gcm7Apply used chunk cap

end Autoprize
