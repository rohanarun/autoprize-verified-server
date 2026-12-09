namespace Autoprize

def PEcdsaP256Rfc69791CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PEcdsaP256Rfc69791CSwap bit a b
    PEcdsaP256Rfc69791CSwap bit p.1 p.2 = (a, b)

end Autoprize
