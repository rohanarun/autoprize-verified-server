namespace Autoprize

def PM2RefineWasmFuelTerm2Encode (a b : Nat) : Nat := a * 10000 + b
def PM2RefineWasmFuelTerm2Decode (w : Nat) : Nat × Nat := (w / 10000, w % 10000)

def Statement : Prop :=
  ∀ a b : Nat, b < 10000 → PM2RefineWasmFuelTerm2Decode (PM2RefineWasmFuelTerm2Encode a b) = (a, b)

end Autoprize
