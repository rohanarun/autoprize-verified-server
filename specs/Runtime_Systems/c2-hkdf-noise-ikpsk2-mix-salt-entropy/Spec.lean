namespace Autoprize

def PNoiseIkpsk2Mix5NormSalt (saltLen : Nat) : Nat :=
  if saltLen < 32 then 32 else if saltLen = 32 then 32 else 32

def PNoiseIkpsk2Mix5PadNeeded (saltLen : Nat) : Nat :=
  if saltLen ≤ 32 then 32 - saltLen else 0

def Statement : Prop :=
  ∀ s : Nat, s ≤ 32 → s + PNoiseIkpsk2Mix5PadNeeded s = 32

end Autoprize
