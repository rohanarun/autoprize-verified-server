namespace Autoprize

def PD1CodecTlvLengthExact6AddCost (used c maxC : Nat) : Nat :=
  if used + c ≤ maxC then used + c else used

def PD1CodecTlvLengthExact6FoldCost (used maxC : Nat) (cs : List Nat) : Nat :=
  cs.foldl (fun acc c => PD1CodecTlvLengthExact6AddCost acc c maxC) used

def Statement : Prop :=
  ∀ cs : List Nat, ∀ used maxC : Nat, used ≤ maxC → PD1CodecTlvLengthExact6FoldCost used maxC cs ≤ maxC

end Autoprize
