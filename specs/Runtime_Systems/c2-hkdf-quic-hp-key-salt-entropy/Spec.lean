namespace Autoprize

def PQuicHpKey5NormSalt (saltLen : Nat) : Nat :=
  if saltLen < 16 then 16 else if saltLen = 16 then 16 else 16

def PQuicHpKey5PadNeeded (saltLen : Nat) : Nat :=
  if saltLen ≤ 16 then 16 - saltLen else 0

def Statement : Prop :=
  ∀ s : Nat, s ≤ 16 → s + PQuicHpKey5PadNeeded s = 16

end Autoprize
