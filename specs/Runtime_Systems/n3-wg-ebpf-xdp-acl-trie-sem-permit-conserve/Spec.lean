namespace Autoprize

structure PXdpAclTrie6Sem where
  avail : Nat
  inUse : Nat

def PXdpAclTrie6Acquire (s : PXdpAclTrie6Sem) : PXdpAclTrie6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PXdpAclTrie6Release (s : PXdpAclTrie6Sem) : PXdpAclTrie6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PXdpAclTrie6Sem,
    (PXdpAclTrie6Acquire s).avail + (PXdpAclTrie6Acquire s).inUse = s.avail + s.inUse ∧
    (PXdpAclTrie6Release s).avail + (PXdpAclTrie6Release s).inUse = s.avail + s.inUse

end Autoprize
