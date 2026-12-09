namespace Autoprize

structure PXdpSynproxyChk6Sem where
  avail : Nat
  inUse : Nat

def PXdpSynproxyChk6Acquire (s : PXdpSynproxyChk6Sem) : PXdpSynproxyChk6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PXdpSynproxyChk6Release (s : PXdpSynproxyChk6Sem) : PXdpSynproxyChk6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PXdpSynproxyChk6Sem,
    (PXdpSynproxyChk6Acquire s).avail + (PXdpSynproxyChk6Acquire s).inUse = s.avail + s.inUse ∧
    (PXdpSynproxyChk6Release s).avail + (PXdpSynproxyChk6Release s).inUse = s.avail + s.inUse

end Autoprize
