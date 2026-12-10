namespace Autoprize

def PM2RefineBwdSimSafety4StepFuel (fuel : Nat) : Option Nat :=
  if 0 < fuel then some (fuel - 1) else none

def Statement : Prop :=
  ∀ f f' : Nat, PM2RefineBwdSimSafety4StepFuel f = some f' → f' < f

end Autoprize
