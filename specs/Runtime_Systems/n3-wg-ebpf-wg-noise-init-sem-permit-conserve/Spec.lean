namespace Autoprize

structure PWgNoiseInit6Sem where
  avail : Nat
  inUse : Nat

def PWgNoiseInit6Acquire (s : PWgNoiseInit6Sem) : PWgNoiseInit6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PWgNoiseInit6Release (s : PWgNoiseInit6Sem) : PWgNoiseInit6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PWgNoiseInit6Sem,
    (PWgNoiseInit6Acquire s).avail + (PWgNoiseInit6Acquire s).inUse = s.avail + s.inUse ∧
    (PWgNoiseInit6Release s).avail + (PWgNoiseInit6Release s).inUse = s.avail + s.inUse

end Autoprize
