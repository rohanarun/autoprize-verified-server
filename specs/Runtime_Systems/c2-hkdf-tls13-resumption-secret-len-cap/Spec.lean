namespace Autoprize

def PTls13ResumptionSecret2Blocks (outLen : Nat) : Option Nat :=
  if outLen ≤ 255 * 32 then some ((outLen + 32 - 1) / 32) else none

def Statement : Prop :=
  ∀ L b : Nat, PTls13ResumptionSecret2Blocks L = some b → b ≤ 255 ∧ L ≤ 255 * 32

end Autoprize
