namespace Autoprize

structure PWgCryptokeyRoute6Sem where
  avail : Nat
  inUse : Nat

def PWgCryptokeyRoute6Acquire (s : PWgCryptokeyRoute6Sem) : PWgCryptokeyRoute6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PWgCryptokeyRoute6Release (s : PWgCryptokeyRoute6Sem) : PWgCryptokeyRoute6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PWgCryptokeyRoute6Sem,
    (PWgCryptokeyRoute6Acquire s).avail + (PWgCryptokeyRoute6Acquire s).inUse = s.avail + s.inUse ∧
    (PWgCryptokeyRoute6Release s).avail + (PWgCryptokeyRoute6Release s).inUse = s.avail + s.inUse

end Autoprize
