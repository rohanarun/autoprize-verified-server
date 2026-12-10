namespace Autoprize

def PM2RefineRuntimeExtract9MemOk (addr len pages : Nat) : Bool := decide (addr + len ≤ pages * 65536)

def Statement : Prop :=
  ∀ a l p : Nat, PM2RefineRuntimeExtract9MemOk a l p = true → a ≤ p * 65536 ∧ a + l ≤ p * 65536

end Autoprize
