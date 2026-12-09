namespace Autoprize

def PHpkeKeySchedule5NormSalt (saltLen : Nat) : Nat :=
  if saltLen < 32 then 32 else if saltLen = 32 then 32 else 32

def PHpkeKeySchedule5PadNeeded (saltLen : Nat) : Nat :=
  if saltLen ≤ 32 then 32 - saltLen else 0

def Statement : Prop :=
  ∀ s : Nat, s ≤ 32 → s + PHpkeKeySchedule5PadNeeded s = 32

end Autoprize
