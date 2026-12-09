namespace Autoprize

def PTls13ServerAts5NormSalt (saltLen : Nat) : Nat :=
  if saltLen < 48 then 48 else if saltLen = 48 then 48 else 48

def PTls13ServerAts5PadNeeded (saltLen : Nat) : Nat :=
  if saltLen ≤ 48 then 48 - saltLen else 0

def Statement : Prop :=
  ∀ s : Nat, s ≤ 48 → s + PTls13ServerAts5PadNeeded s = 48

end Autoprize
