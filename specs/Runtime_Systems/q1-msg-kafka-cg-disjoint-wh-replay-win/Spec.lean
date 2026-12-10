namespace Autoprize

def PQ1MsgKafkaCgDisjoint5Fresh (now ts : Nat) : Bool := decide (ts ≤ now ∧ now - ts ≤ 64)

def Statement : Prop :=
  ∀ now ts : Nat, ts + 64 < now → PQ1MsgKafkaCgDisjoint5Fresh now ts = false

end Autoprize
