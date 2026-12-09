namespace Autoprize

def PDnssecNsecCover3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnssecNsecCover3SumChunks (cs ++ [c]) = PDnssecNsecCover3SumChunks cs + c

end Autoprize
