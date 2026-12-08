namespace Autoprize

def pruneQueue (pending acked : List (Nat × Nat)) : List (Nat × Nat) :=
  pending.filter (fun recId => !acked.contains recId)

def Statement : Prop :=
  ∀ (pending acked : List (Nat × Nat)) (r : Nat × Nat),
    (pruneQueue pending acked).length ≤ pending.length ∧
    (r ∈ pruneQueue pending acked ↔ (r ∈ pending ∧ r ∉ acked))

end Autoprize