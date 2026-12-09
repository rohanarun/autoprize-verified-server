namespace Autoprize

def PRsaPss40968AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PRsaPss40968AllValid xs = true → PRsaPss40968AllValid (xs ++ [true]) = true

end Autoprize
