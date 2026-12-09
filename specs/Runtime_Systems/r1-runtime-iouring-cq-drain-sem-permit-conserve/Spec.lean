namespace Autoprize

structure PIouringCqDrain6Sem where
  avail : Nat
  inUse : Nat

def PIouringCqDrain6Acquire (s : PIouringCqDrain6Sem) : PIouringCqDrain6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PIouringCqDrain6Release (s : PIouringCqDrain6Sem) : PIouringCqDrain6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PIouringCqDrain6Sem,
    (PIouringCqDrain6Acquire s).avail + (PIouringCqDrain6Acquire s).inUse = s.avail + s.inUse ∧
    (PIouringCqDrain6Release s).avail + (PIouringCqDrain6Release s).inUse = s.avail + s.inUse

end Autoprize
