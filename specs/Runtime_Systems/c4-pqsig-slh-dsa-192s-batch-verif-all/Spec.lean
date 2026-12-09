namespace Autoprize

def PSlhDsa192s8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PSlhDsa192s8AllValid xs = true → PSlhDsa192s8AllValid (xs ++ [true]) = true

end Autoprize
