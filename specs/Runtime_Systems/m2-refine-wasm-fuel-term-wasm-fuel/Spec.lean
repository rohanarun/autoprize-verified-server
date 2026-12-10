namespace Autoprize

def PM2RefineWasmFuelTerm4StepFuel (fuel : Nat) : Option Nat :=
  if 0 < fuel then some (fuel - 1) else none

def Statement : Prop :=
  ∀ f f' : Nat, PM2RefineWasmFuelTerm4StepFuel f = some f' → f' < f

end Autoprize
