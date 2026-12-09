namespace Autoprize

def PAes128Ccm87CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PAes128Ccm87Apply (used chunk cap : Nat) : Nat :=
  if PAes128Ccm87CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PAes128Ccm87Apply used chunk cap ≤ cap ∧ used ≤ PAes128Ccm87Apply used chunk cap

end Autoprize
