namespace Autoprize

structure PWgRekeyAfterMsg6Sem where
  avail : Nat
  inUse : Nat

def PWgRekeyAfterMsg6Acquire (s : PWgRekeyAfterMsg6Sem) : PWgRekeyAfterMsg6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PWgRekeyAfterMsg6Release (s : PWgRekeyAfterMsg6Sem) : PWgRekeyAfterMsg6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PWgRekeyAfterMsg6Sem,
    (PWgRekeyAfterMsg6Acquire s).avail + (PWgRekeyAfterMsg6Acquire s).inUse = s.avail + s.inUse ∧
    (PWgRekeyAfterMsg6Release s).avail + (PWgRekeyAfterMsg6Release s).inUse = s.avail + s.inUse

end Autoprize
