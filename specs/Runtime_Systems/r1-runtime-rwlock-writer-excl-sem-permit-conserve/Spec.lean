namespace Autoprize

structure PRwlockWriterExcl6Sem where
  avail : Nat
  inUse : Nat

def PRwlockWriterExcl6Acquire (s : PRwlockWriterExcl6Sem) : PRwlockWriterExcl6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PRwlockWriterExcl6Release (s : PRwlockWriterExcl6Sem) : PRwlockWriterExcl6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PRwlockWriterExcl6Sem,
    (PRwlockWriterExcl6Acquire s).avail + (PRwlockWriterExcl6Acquire s).inUse = s.avail + s.inUse ∧
    (PRwlockWriterExcl6Release s).avail + (PRwlockWriterExcl6Release s).inUse = s.avail + s.inUse

end Autoprize
