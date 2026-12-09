namespace Autoprize

structure PPrioInheritChain2Ring where
  head : Nat
  tail : Nat

def PPrioInheritChain2Pop (r : PPrioInheritChain2Ring) : PPrioInheritChain2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PPrioInheritChain2Ring, r.head ≤ r.tail →
    (PPrioInheritChain2Pop r).head ≤ (PPrioInheritChain2Pop r).tail ∧ r.head ≤ (PPrioInheritChain2Pop r).head

end Autoprize
