namespace Autoprize

def PM2RefineWasmFuelTerm7Trans (st inp : Nat) : Nat := (st + inp) % 10000

def Statement : Prop :=
  ∀ s1 s2 i1 i2 : Nat, s1 = s2 → i1 = i2 →
    PM2RefineWasmFuelTerm7Trans s1 i1 = PM2RefineWasmFuelTerm7Trans s2 i2 ∧ PM2RefineWasmFuelTerm7Trans s1 i1 < 10000

end Autoprize
