namespace Autoprize

def PEd448Goldilocks8AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PEd448Goldilocks8AllValid xs = true → PEd448Goldilocks8AllValid (xs ++ [true]) = true

end Autoprize
