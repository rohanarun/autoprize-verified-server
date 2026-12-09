namespace Autoprize

structure PPrioInheritChain1Ring where
  head : Nat
  tail : Nat

def PPrioInheritChain1Push (r : PPrioInheritChain1Ring) : PPrioInheritChain1Ring :=
  if r.tail - r.head < 64 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PPrioInheritChain1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 64 →
    (PPrioInheritChain1Push r).head ≤ (PPrioInheritChain1Push r).tail ∧
    (PPrioInheritChain1Push r).tail - (PPrioInheritChain1Push r).head ≤ 64

end Autoprize
