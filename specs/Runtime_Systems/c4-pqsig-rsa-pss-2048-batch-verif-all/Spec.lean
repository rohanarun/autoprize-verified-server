namespace Autoprize

def PRsaPss20488AllValid (xs : List Bool) : Bool := xs.foldl (fun a b => a && b) true

def Statement : Prop :=
  ∀ xs : List Bool, PRsaPss20488AllValid xs = true → PRsaPss20488AllValid (xs ++ [true]) = true

end Autoprize
