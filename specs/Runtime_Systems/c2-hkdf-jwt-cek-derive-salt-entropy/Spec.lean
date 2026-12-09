namespace Autoprize

def PJwtCekDerive5NormSalt (saltLen : Nat) : Nat :=
  if saltLen < 32 then 32 else if saltLen = 32 then 32 else 32

def PJwtCekDerive5PadNeeded (saltLen : Nat) : Nat :=
  if saltLen ≤ 32 then 32 - saltLen else 0

def Statement : Prop :=
  ∀ s : Nat, s ≤ 32 → s + PJwtCekDerive5PadNeeded s = 32

end Autoprize
