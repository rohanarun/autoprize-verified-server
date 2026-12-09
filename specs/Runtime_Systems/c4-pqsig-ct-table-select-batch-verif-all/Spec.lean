namespace Autoprize

def PCtTableSelect8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PCtTableSelect8AllValid xs = true → PCtTableSelect8AllValid (xs ++ [true]) = true

end Autoprize
