namespace Autoprize

def PEd448Goldilocks1CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PEd448Goldilocks1CSwap bit a b
    PEd448Goldilocks1CSwap bit p.1 p.2 = (a, b)

end Autoprize
