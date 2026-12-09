namespace Autoprize

def PDohRfc8484Wire3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDohRfc8484Wire3SumChunks (cs ++ [c]) = PDohRfc8484Wire3SumChunks cs + c

end Autoprize
