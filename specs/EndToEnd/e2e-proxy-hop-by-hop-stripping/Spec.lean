namespace Autoprize

def stdHopByHop (k : Nat) : Bool :=
  k == 1 || k == 2 || k == 3 || k == 4 || k == 5 || k == 6

def stripHopByHop (connListed : List Nat) (hs : List (Nat × Nat)) : List (Nat × Nat) :=
  hs.filter (fun kv => !stdHopByHop kv.1 && !connListed.contains kv.1)

def Statement : Prop :=
  ∀ connListed hs kv,
    (kv ∈ stripHopByHop connListed hs ->
      kv ∈ hs ∧ stdHopByHop kv.1 = false ∧ kv.1 ∉ connListed) ∧
    (kv ∈ hs -> stdHopByHop kv.1 = false -> kv.1 ∉ connListed ->
      kv ∈ stripHopByHop connListed hs)

end Autoprize
