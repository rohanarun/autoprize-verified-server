namespace Autoprize

def PSpanDagAcyclic6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PSpanDagAcyclic6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PSpanDagAcyclic6Drain n n = 0

end Autoprize
