namespace Autoprize

def PLmsHssOts8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PLmsHssOts8AllValid xs = true → PLmsHssOts8AllValid (xs ++ [true]) = true

end Autoprize
