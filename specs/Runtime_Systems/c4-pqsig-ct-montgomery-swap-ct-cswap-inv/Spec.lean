namespace Autoprize

def PCtMontgomerySwap1CSwap (bit : Bool) (a b : Nat) : Nat × Nat :=
  if bit then (b, a) else (a, b)

def Statement : Prop :=
  ∀ bit : Bool, ∀ a b : Nat,
    let p := PCtMontgomerySwap1CSwap bit a b
    PCtMontgomerySwap1CSwap bit p.1 p.2 = (a, b)

end Autoprize
