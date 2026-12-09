namespace Autoprize

def PQuicHpKey2Blocks (outLen : Nat) : Option Nat :=
  if outLen ≤ 255 * 16 then some ((outLen + 16 - 1) / 16) else none

def Statement : Prop :=
  ∀ L b : Nat, PQuicHpKey2Blocks L = some b → b ≤ 255 ∧ L ≤ 255 * 16

end Autoprize
