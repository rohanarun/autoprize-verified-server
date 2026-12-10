namespace Autoprize

def PM2RefineWasmMemBounds5Trace (pubLen secretVal : Nat) : Nat := pubLen * 4 + (secretVal - secretVal)

def Statement : Prop :=
  ∀ p s1 s2 : Nat, PM2RefineWasmMemBounds5Trace p s1 = PM2RefineWasmMemBounds5Trace p s2

end Autoprize
