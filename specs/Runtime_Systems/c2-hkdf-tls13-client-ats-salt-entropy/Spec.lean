namespace Autoprize

def PTls13ClientAts5NormSalt (saltLen : Nat) : Nat :=
  if saltLen < 48 then 48 else if saltLen = 48 then 48 else 48

def PTls13ClientAts5PadNeeded (saltLen : Nat) : Nat :=
  if saltLen ≤ 48 then 48 - saltLen else 0

def Statement : Prop :=
  ∀ s : Nat, s ≤ 48 → s + PTls13ClientAts5PadNeeded s = 48

end Autoprize
