namespace Autoprize

def PAegis128l7CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def PAegis128l7Apply (used chunk cap : Nat) : Nat :=
  if PAegis128l7CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    PAegis128l7Apply used chunk cap ≤ cap ∧ used ≤ PAegis128l7Apply used chunk cap

end Autoprize
