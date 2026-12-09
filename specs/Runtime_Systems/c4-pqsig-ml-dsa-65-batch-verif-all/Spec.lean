namespace Autoprize

def PMlDsa658AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PMlDsa658AllValid xs = true → PMlDsa658AllValid (xs ++ [true]) = true

end Autoprize
