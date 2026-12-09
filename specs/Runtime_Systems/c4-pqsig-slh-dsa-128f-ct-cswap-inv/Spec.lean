namespace Autoprize

def PSlhDsa128f1CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PSlhDsa128f1CSwap bit a b
    PSlhDsa128f1CSwap bit p.1 p.2 = (a, b)

end Autoprize
