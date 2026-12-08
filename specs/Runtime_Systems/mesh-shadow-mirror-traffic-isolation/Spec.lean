namespace Autoprize

structure MeshMetrics where
  primaryOk : Nat
  primaryErr : Nat
  shadowOk : Nat
  shadowErr : Nat
  deriving DecidableEq, Repr

inductive ShadowEvent : MeshMetrics → MeshMetrics → Prop where
  | shadowSuccess (m : MeshMetrics) :
      ShadowEvent m { m with shadowOk := m.shadowOk + 1 }
  | shadowFailure (m : MeshMetrics) :
      ShadowEvent m { m with shadowErr := m.shadowErr + 1 }

inductive ShadowReach : MeshMetrics → MeshMetrics → Prop where
  | refl (m : MeshMetrics) : ShadowReach m m
  | step {m1 m2 m3 : MeshMetrics} : ShadowEvent m1 m2 → ShadowReach m2 m3 → ShadowReach m1 m3

def clientResponse (primaryStatus _shadowStatus : Nat) : Nat := primaryStatus

def Statement : Prop :=
  (∀ m0 m1 : MeshMetrics, ShadowReach m0 m1 →
    m1.primaryOk = m0.primaryOk ∧ m1.primaryErr = m0.primaryErr) ∧
  (∀ p s1 s2 : Nat, clientResponse p s1 = clientResponse p s2)

end Autoprize