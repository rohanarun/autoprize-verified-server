namespace Autoprize

def PDns0x20CaseBind3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDns0x20CaseBind3SumChunks (cs ++ [c]) = PDns0x20CaseBind3SumChunks cs + c

end Autoprize
