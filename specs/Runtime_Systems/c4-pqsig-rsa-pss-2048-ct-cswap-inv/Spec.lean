namespace Autoprize

def PRsaPss20481CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PRsaPss20481CSwap bit a b
    PRsaPss20481CSwap bit p.1 p.2 = (a, b)

end Autoprize
