namespace Autoprize

def PM2RefineWasmMemBounds7Trans (st inp : Nat) : Nat := (st + inp) % 65536

def Statement : Prop :=
  ∀ s1 s2 i1 i2 : Nat, s1 = s2 → i1 = i2 →
    PM2RefineWasmMemBounds7Trans s1 i1 = PM2RefineWasmMemBounds7Trans s2 i2 ∧ PM2RefineWasmMemBounds7Trans s1 i1 < 65536

end Autoprize
