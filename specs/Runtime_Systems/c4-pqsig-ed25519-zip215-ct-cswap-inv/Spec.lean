namespace Autoprize

def PEd25519Zip2151CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PEd25519Zip2151CSwap bit a b
    PEd25519Zip2151CSwap bit p.1 p.2 = (a, b)

end Autoprize
