namespace Autoprize

def PM2RefineWasmMemBounds2Encode (a b : Nat) : Nat := a * 65536 + b
def PM2RefineWasmMemBounds2Decode (w : Nat) : Nat × Nat := (w / 65536, w % 65536)

def Statement : Prop :=
  ∀ a b : Nat, b < 65536 → PM2RefineWasmMemBounds2Decode (PM2RefineWasmMemBounds2Encode a b) = (a, b)

end Autoprize
