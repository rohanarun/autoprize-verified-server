namespace Autoprize

def PCookieSamesiteSec2StepCA (rem : Nat) (isCA : Bool) : Option Nat :=
  if isCA && rem > 0 then some (rem - 1) else none

def Statement : Prop :=
  ∀ rem rem' : Nat, ∀ isCA : Bool,
    PCookieSamesiteSec2StepCA rem isCA = some rem' → isCA = true ∧ rem' < rem

end Autoprize
