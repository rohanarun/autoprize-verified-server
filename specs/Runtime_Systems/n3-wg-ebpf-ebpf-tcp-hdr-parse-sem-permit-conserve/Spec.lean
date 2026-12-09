namespace Autoprize

structure PEbpfTcpHdrParse6Sem where
  avail : Nat
  inUse : Nat

def PEbpfTcpHdrParse6Acquire (s : PEbpfTcpHdrParse6Sem) : PEbpfTcpHdrParse6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbpfTcpHdrParse6Release (s : PEbpfTcpHdrParse6Sem) : PEbpfTcpHdrParse6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbpfTcpHdrParse6Sem,
    (PEbpfTcpHdrParse6Acquire s).avail + (PEbpfTcpHdrParse6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbpfTcpHdrParse6Release s).avail + (PEbpfTcpHdrParse6Release s).inUse = s.avail + s.inUse

end Autoprize
