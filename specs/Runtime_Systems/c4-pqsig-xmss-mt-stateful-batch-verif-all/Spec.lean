namespace Autoprize

def PXmssMtStateful8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PXmssMtStateful8AllValid xs = true → PXmssMtStateful8AllValid (xs ++ [true]) = true

end Autoprize
