namespace Autoprize

def PDoqRfc9250Stream3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDoqRfc9250Stream3SumChunks (cs ++ [c]) = PDoqRfc9250Stream3SumChunks cs + c

end Autoprize
