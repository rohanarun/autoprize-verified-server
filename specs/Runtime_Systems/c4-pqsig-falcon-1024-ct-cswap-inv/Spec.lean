namespace Autoprize

def PFalcon10241CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PFalcon10241CSwap bit a b
    PFalcon10241CSwap bit p.1 p.2 = (a, b)

end Autoprize
