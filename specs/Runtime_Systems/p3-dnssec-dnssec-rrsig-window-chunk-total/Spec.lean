namespace Autoprize

def PDnssecRrsigWindow3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnssecRrsigWindow3SumChunks (cs ++ [c]) = PDnssecRrsigWindow3SumChunks cs + c

end Autoprize
