namespace Autoprize

def PHttp11ChunkCrlf3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PHttp11ChunkCrlf3SumChunks (cs ++ [c]) = PHttp11ChunkCrlf3SumChunks cs + c

end Autoprize
