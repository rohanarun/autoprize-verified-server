namespace Autoprize

def PD1CodecProtoVarint10b6AddCost (used c maxC : Nat) : Nat :=
  if used + c ≤ maxC then used + c else used

def PD1CodecProtoVarint10b6FoldCost (used maxC : Nat) (cs : List Nat) : Nat :=
  cs.foldl (fun acc c => PD1CodecProtoVarint10b6AddCost acc c maxC) used

def Statement : Prop :=
  ∀ cs : List Nat, ∀ used maxC : Nat, used ≤ maxC → PD1CodecProtoVarint10b6FoldCost used maxC cs ≤ maxC

end Autoprize
