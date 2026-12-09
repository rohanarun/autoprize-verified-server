namespace Autoprize

def PCtMontgomerySwap8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PCtMontgomerySwap8AllValid xs = true → PCtMontgomerySwap8AllValid (xs ++ [true]) = true

end Autoprize
