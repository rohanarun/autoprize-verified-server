namespace Autoprize

def PHttp11MethodToken3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PHttp11MethodToken3SumChunks (cs ++ [c]) = PHttp11MethodToken3SumChunks cs + c

end Autoprize
