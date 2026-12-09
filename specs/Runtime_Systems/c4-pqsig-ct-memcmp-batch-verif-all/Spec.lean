namespace Autoprize

def PCtMemcmp8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PCtMemcmp8AllValid xs = true → PCtMemcmp8AllValid (xs ++ [true]) = true

end Autoprize
