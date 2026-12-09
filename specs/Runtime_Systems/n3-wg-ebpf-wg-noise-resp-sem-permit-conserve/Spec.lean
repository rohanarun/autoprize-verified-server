namespace Autoprize

structure PWgNoiseResp6Sem where
  avail : Nat
  inUse : Nat

def PWgNoiseResp6Acquire (s : PWgNoiseResp6Sem) : PWgNoiseResp6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PWgNoiseResp6Release (s : PWgNoiseResp6Sem) : PWgNoiseResp6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PWgNoiseResp6Sem,
    (PWgNoiseResp6Acquire s).avail + (PWgNoiseResp6Acquire s).inUse = s.avail + s.inUse ∧
    (PWgNoiseResp6Release s).avail + (PWgNoiseResp6Release s).inUse = s.avail + s.inUse

end Autoprize
