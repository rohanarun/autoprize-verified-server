namespace Autoprize

structure PTimerWheelSlot6Sem where
  avail : Nat
  inUse : Nat

def PTimerWheelSlot6Acquire (s : PTimerWheelSlot6Sem) : PTimerWheelSlot6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PTimerWheelSlot6Release (s : PTimerWheelSlot6Sem) : PTimerWheelSlot6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PTimerWheelSlot6Sem,
    (PTimerWheelSlot6Acquire s).avail + (PTimerWheelSlot6Acquire s).inUse = s.avail + s.inUse ∧
    (PTimerWheelSlot6Release s).avail + (PTimerWheelSlot6Release s).inUse = s.avail + s.inUse

end Autoprize
