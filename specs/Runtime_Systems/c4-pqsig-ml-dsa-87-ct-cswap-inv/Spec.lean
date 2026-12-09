namespace Autoprize

def PMlDsa871CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PMlDsa871CSwap bit a b
    PMlDsa871CSwap bit p.1 p.2 = (a, b)

end Autoprize
