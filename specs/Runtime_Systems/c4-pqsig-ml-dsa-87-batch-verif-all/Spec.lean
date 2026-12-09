namespace Autoprize

def PMlDsa878AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PMlDsa878AllValid xs = true → PMlDsa878AllValid (xs ++ [true]) = true

end Autoprize
