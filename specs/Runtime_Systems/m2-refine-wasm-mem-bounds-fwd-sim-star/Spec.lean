namespace Autoprize

def PM2RefineWasmMemBounds1Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineWasmMemBounds1ConcN : Nat → Nat × Nat → Nat × Nat
  | 0, c => c
  | n + 1, c => PM2RefineWasmMemBounds1ConcN n (c.1 + 1, c.2)
def PM2RefineWasmMemBounds1SpecN : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PM2RefineWasmMemBounds1SpecN n (s + 1)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : Nat × Nat, PM2RefineWasmMemBounds1Abs (PM2RefineWasmMemBounds1ConcN n c) = PM2RefineWasmMemBounds1SpecN n (PM2RefineWasmMemBounds1Abs c)

end Autoprize
