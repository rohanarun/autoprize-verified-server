namespace Autoprize

structure PEbpfMapNullChk6Sem where
  avail : Nat
  inUse : Nat

def PEbpfMapNullChk6Acquire (s : PEbpfMapNullChk6Sem) : PEbpfMapNullChk6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbpfMapNullChk6Release (s : PEbpfMapNullChk6Sem) : PEbpfMapNullChk6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbpfMapNullChk6Sem,
    (PEbpfMapNullChk6Acquire s).avail + (PEbpfMapNullChk6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbpfMapNullChk6Release s).avail + (PEbpfMapNullChk6Release s).inUse = s.avail + s.inUse

end Autoprize
