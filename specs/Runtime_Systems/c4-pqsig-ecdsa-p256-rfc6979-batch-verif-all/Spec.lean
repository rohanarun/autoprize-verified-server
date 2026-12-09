namespace Autoprize

def PEcdsaP256Rfc69798AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PEcdsaP256Rfc69798AllValid xs = true → PEcdsaP256Rfc69798AllValid (xs ++ [true]) = true

end Autoprize
