namespace Autoprize

def PDnsEdns0Udp3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnsEdns0Udp3SumChunks (cs ++ [c]) = PDnsEdns0Udp3SumChunks cs + c

end Autoprize
