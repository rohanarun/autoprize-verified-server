namespace Autoprize

def PDnssecNsec3Iter3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnssecNsec3Iter3SumChunks (cs ++ [c]) = PDnssecNsec3Iter3SumChunks cs + c

end Autoprize
