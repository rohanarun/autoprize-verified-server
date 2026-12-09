namespace Autoprize

structure PEbpfRegTnumRange6Sem where
  avail : Nat
  inUse : Nat

def PEbpfRegTnumRange6Acquire (s : PEbpfRegTnumRange6Sem) : PEbpfRegTnumRange6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbpfRegTnumRange6Release (s : PEbpfRegTnumRange6Sem) : PEbpfRegTnumRange6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbpfRegTnumRange6Sem,
    (PEbpfRegTnumRange6Acquire s).avail + (PEbpfRegTnumRange6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbpfRegTnumRange6Release s).avail + (PEbpfRegTnumRange6Release s).inUse = s.avail + s.inUse

end Autoprize
