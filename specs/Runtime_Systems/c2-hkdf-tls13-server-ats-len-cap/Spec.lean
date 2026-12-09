namespace Autoprize

def PTls13ServerAts2Blocks (outLen : Nat) : Option Nat :=
  if outLen ≤ 255 * 48 then some ((outLen + 48 - 1) / 48) else none

def Statement : Prop :=
  ∀ L b : Nat, PTls13ServerAts2Blocks L = some b → b ≤ 255 ∧ L ≤ 255 * 48

end Autoprize
