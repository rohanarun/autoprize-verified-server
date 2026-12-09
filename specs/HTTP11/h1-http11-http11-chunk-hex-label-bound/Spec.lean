namespace Autoprize

def PHttp11ChunkHex1ParseField (fieldLen used : Nat) : Option Nat :=
  if fieldLen ≤ 32 ∧ used + fieldLen ≤ 65536 then some (used + fieldLen) else none

def Statement : Prop :=
  ∀ f u u' : Nat, PHttp11ChunkHex1ParseField f u = some u' → f ≤ 32 ∧ u' ≤ 65536 ∧ u ≤ u'

end Autoprize
