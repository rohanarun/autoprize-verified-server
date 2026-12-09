namespace Autoprize

structure PEbrGracePeriod6Sem where
  avail : Nat
  inUse : Nat

def PEbrGracePeriod6Acquire (s : PEbrGracePeriod6Sem) : PEbrGracePeriod6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbrGracePeriod6Release (s : PEbrGracePeriod6Sem) : PEbrGracePeriod6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbrGracePeriod6Sem,
    (PEbrGracePeriod6Acquire s).avail + (PEbrGracePeriod6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbrGracePeriod6Release s).avail + (PEbrGracePeriod6Release s).inUse = s.avail + s.inUse

end Autoprize
