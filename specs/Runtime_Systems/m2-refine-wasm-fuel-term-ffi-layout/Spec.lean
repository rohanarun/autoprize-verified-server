namespace Autoprize

def PM2RefineWasmFuelTerm6Off2 (sz1 : Nat) : Nat := ((sz1 + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz1 sz2 : Nat, sz1 ≤ PM2RefineWasmFuelTerm6Off2 sz1 ∧ PM2RefineWasmFuelTerm6Off2 sz1 + sz2 ≤ PM2RefineWasmFuelTerm6Off2 sz1 + sz2 ∧ PM2RefineWasmFuelTerm6Off2 sz1 % 1 = 0

end Autoprize
