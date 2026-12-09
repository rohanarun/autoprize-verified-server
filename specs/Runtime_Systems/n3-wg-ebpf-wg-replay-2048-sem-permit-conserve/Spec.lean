namespace Autoprize

structure PWgReplay20486Sem where
  avail : Nat
  inUse : Nat

def PWgReplay20486Acquire (s : PWgReplay20486Sem) : PWgReplay20486Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PWgReplay20486Release (s : PWgReplay20486Sem) : PWgReplay20486Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PWgReplay20486Sem,
    (PWgReplay20486Acquire s).avail + (PWgReplay20486Acquire s).inUse = s.avail + s.inUse ∧
    (PWgReplay20486Release s).avail + (PWgReplay20486Release s).inUse = s.avail + s.inUse

end Autoprize
