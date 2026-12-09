namespace Autoprize

def PMlDsa448AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PMlDsa448AllValid xs = true → PMlDsa448AllValid (xs ++ [true]) = true

end Autoprize
