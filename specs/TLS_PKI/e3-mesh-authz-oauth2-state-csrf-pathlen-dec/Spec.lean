namespace Autoprize

def POauth2StateCsrf2StepCA (rem : Nat) (isCA : Bool) : Option Nat :=
  if isCA && rem > 0 then some (rem - 1) else none

def Statement : Prop :=
  ∀ rem rem' : Nat, ∀ isCA : Bool,
    POauth2StateCsrf2StepCA rem isCA = some rem' → isCA = true ∧ rem' < rem

end Autoprize
