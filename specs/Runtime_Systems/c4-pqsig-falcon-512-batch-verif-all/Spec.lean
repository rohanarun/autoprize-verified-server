namespace Autoprize

def PFalcon5128AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PFalcon5128AllValid xs = true → PFalcon5128AllValid (xs ++ [true]) = true

end Autoprize
