namespace Autoprize

def PMlDsa441CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PMlDsa441CSwap bit a b
    PMlDsa441CSwap bit p.1 p.2 = (a, b)

end Autoprize
