namespace Autoprize

def PDnssecKskZskRoll3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnssecKskZskRoll3SumChunks (cs ++ [c]) = PDnssecKskZskRoll3SumChunks cs + c

end Autoprize
