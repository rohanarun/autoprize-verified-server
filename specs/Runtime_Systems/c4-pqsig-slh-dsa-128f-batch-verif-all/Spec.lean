namespace Autoprize

def PSlhDsa128f8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PSlhDsa128f8AllValid xs = true → PSlhDsa128f8AllValid (xs ++ [true]) = true

end Autoprize
