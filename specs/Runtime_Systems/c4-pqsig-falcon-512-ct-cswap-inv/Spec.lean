namespace Autoprize

def PFalcon5121CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PFalcon5121CSwap bit a b
    PFalcon5121CSwap bit p.1 p.2 = (a, b)

end Autoprize
