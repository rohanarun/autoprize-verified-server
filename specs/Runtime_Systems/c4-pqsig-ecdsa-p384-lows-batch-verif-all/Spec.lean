namespace Autoprize

def PEcdsaP384Lows8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PEcdsaP384Lows8AllValid xs = true → PEcdsaP384Lows8AllValid (xs ++ [true]) = true

end Autoprize
