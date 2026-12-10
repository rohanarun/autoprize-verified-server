namespace Autoprize

def PM2RefineWasmMemBounds9MemOk (addr len pages : Nat) : Bool := decide (addr + len ≤ pages * 65536)

def Statement : Prop :=
  ∀ a l p : Nat, PM2RefineWasmMemBounds9MemOk a l p = true → a ≤ p * 65536 ∧ a + l ≤ p * 65536

end Autoprize
