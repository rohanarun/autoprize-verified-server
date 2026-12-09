namespace Autoprize

def PRsaPss40961CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PRsaPss40961CSwap bit a b
    PRsaPss40961CSwap bit p.1 p.2 = (a, b)

end Autoprize
