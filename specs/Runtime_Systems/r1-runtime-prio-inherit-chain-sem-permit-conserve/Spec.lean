namespace Autoprize

structure PPrioInheritChain6Sem where
  avail : Nat
  inUse : Nat

def PPrioInheritChain6Acquire (s : PPrioInheritChain6Sem) : PPrioInheritChain6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PPrioInheritChain6Release (s : PPrioInheritChain6Sem) : PPrioInheritChain6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PPrioInheritChain6Sem,
    (PPrioInheritChain6Acquire s).avail + (PPrioInheritChain6Acquire s).inUse = s.avail + s.inUse ∧
    (PPrioInheritChain6Release s).avail + (PPrioInheritChain6Release s).inUse = s.avail + s.inUse

end Autoprize
