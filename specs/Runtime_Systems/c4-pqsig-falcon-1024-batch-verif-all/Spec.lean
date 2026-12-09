namespace Autoprize

def PFalcon10248AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PFalcon10248AllValid xs = true → PFalcon10248AllValid (xs ++ [true]) = true

end Autoprize
