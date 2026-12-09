namespace Autoprize

def PCtTableSelect1CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PCtTableSelect1CSwap bit a b
    PCtTableSelect1CSwap bit p.1 p.2 = (a, b)

end Autoprize
