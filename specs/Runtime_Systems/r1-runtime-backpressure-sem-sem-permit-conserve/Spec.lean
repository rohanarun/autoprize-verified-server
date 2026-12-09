namespace Autoprize

structure PBackpressureSem6Sem where
  avail : Nat
  inUse : Nat

def PBackpressureSem6Acquire (s : PBackpressureSem6Sem) : PBackpressureSem6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PBackpressureSem6Release (s : PBackpressureSem6Sem) : PBackpressureSem6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PBackpressureSem6Sem,
    (PBackpressureSem6Acquire s).avail + (PBackpressureSem6Acquire s).inUse = s.avail + s.inUse ∧
    (PBackpressureSem6Release s).avail + (PBackpressureSem6Release s).inUse = s.avail + s.inUse

end Autoprize
