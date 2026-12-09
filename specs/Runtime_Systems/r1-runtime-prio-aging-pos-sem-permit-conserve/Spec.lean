namespace Autoprize

structure PPrioAgingPos6Sem where
  avail : Nat
  inUse : Nat

def PPrioAgingPos6Acquire (s : PPrioAgingPos6Sem) : PPrioAgingPos6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PPrioAgingPos6Release (s : PPrioAgingPos6Sem) : PPrioAgingPos6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PPrioAgingPos6Sem,
    (PPrioAgingPos6Acquire s).avail + (PPrioAgingPos6Acquire s).inUse = s.avail + s.inUse ∧
    (PPrioAgingPos6Release s).avail + (PPrioAgingPos6Release s).inUse = s.avail + s.inUse

end Autoprize
