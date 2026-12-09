namespace Autoprize

structure PSeqlockEvenRead6Sem where
  avail : Nat
  inUse : Nat

def PSeqlockEvenRead6Acquire (s : PSeqlockEvenRead6Sem) : PSeqlockEvenRead6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PSeqlockEvenRead6Release (s : PSeqlockEvenRead6Sem) : PSeqlockEvenRead6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PSeqlockEvenRead6Sem,
    (PSeqlockEvenRead6Acquire s).avail + (PSeqlockEvenRead6Acquire s).inUse = s.avail + s.inUse ∧
    (PSeqlockEvenRead6Release s).avail + (PSeqlockEvenRead6Release s).inUse = s.avail + s.inUse

end Autoprize
