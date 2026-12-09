namespace Autoprize

def PSlhDsa256s8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PSlhDsa256s8AllValid xs = true → PSlhDsa256s8AllValid (xs ++ [true]) = true

end Autoprize
