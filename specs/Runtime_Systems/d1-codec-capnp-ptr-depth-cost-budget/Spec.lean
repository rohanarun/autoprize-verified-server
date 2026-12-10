namespace Autoprize

def PD1CodecCapnpPtrDepth6AddCost (used c maxC : Nat) : Nat :=
  if used + c ≤ maxC then used + c else used

def PD1CodecCapnpPtrDepth6FoldCost (used maxC : Nat) (cs : List Nat) : Nat :=
  cs.foldl (fun acc c => PD1CodecCapnpPtrDepth6AddCost acc c maxC) used

def Statement : Prop :=
  ∀ cs : List Nat, ∀ used maxC : Nat, used ≤ maxC → PD1CodecCapnpPtrDepth6FoldCost used maxC cs ≤ maxC

end Autoprize
