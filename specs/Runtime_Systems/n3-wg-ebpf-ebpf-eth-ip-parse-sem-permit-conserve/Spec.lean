namespace Autoprize

structure PEbpfEthIpParse6Sem where
  avail : Nat
  inUse : Nat

def PEbpfEthIpParse6Acquire (s : PEbpfEthIpParse6Sem) : PEbpfEthIpParse6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbpfEthIpParse6Release (s : PEbpfEthIpParse6Sem) : PEbpfEthIpParse6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbpfEthIpParse6Sem,
    (PEbpfEthIpParse6Acquire s).avail + (PEbpfEthIpParse6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbpfEthIpParse6Release s).avail + (PEbpfEthIpParse6Release s).inUse = s.avail + s.inUse

end Autoprize
