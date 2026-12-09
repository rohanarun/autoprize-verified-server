namespace Autoprize

def PSlhDsa256s1CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PSlhDsa256s1CSwap bit a b
    PSlhDsa256s1CSwap bit p.1 p.2 = (a, b)

end Autoprize
