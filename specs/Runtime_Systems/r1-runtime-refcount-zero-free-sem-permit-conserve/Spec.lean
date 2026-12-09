namespace Autoprize

structure PRefcountZeroFree6Sem where
  avail : Nat
  inUse : Nat

def PRefcountZeroFree6Acquire (s : PRefcountZeroFree6Sem) : PRefcountZeroFree6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PRefcountZeroFree6Release (s : PRefcountZeroFree6Sem) : PRefcountZeroFree6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PRefcountZeroFree6Sem,
    (PRefcountZeroFree6Acquire s).avail + (PRefcountZeroFree6Acquire s).inUse = s.avail + s.inUse ∧
    (PRefcountZeroFree6Release s).avail + (PRefcountZeroFree6Release s).inUse = s.avail + s.inUse

end Autoprize
