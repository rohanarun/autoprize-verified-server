namespace Autoprize

def PMlDsa651CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PMlDsa651CSwap bit a b
    PMlDsa651CSwap bit p.1 p.2 = (a, b)

end Autoprize
