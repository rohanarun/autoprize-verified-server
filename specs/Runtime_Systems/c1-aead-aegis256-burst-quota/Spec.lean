namespace Autoprize

def PAegis2567CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PAegis2567Apply (used chunk cap : Nat) : Nat :=
  if PAegis2567CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PAegis2567Apply used chunk cap ≤ cap ∧ used ≤ PAegis2567Apply used chunk cap

end Autoprize
