namespace Autoprize

def PEd25519Zip2158AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PEd25519Zip2158AllValid xs = true → PEd25519Zip2158AllValid (xs ++ [true]) = true

end Autoprize
