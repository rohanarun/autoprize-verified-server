namespace Autoprize

def PM1MemsafeUtf8SliceChar2CheckedAdd (a b maxV : Nat) : Option Nat :=
  if a + b ≤ maxV then some (a + b) else none

def Statement : Prop :=
  ∀ a b m r : Nat, PM1MemsafeUtf8SliceChar2CheckedAdd a b m = some r → r = a + b ∧ r ≤ m

end Autoprize
