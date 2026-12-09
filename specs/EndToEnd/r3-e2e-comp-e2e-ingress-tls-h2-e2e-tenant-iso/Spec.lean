namespace Autoprize

def PE2eIngressTlsH21RouteOk (tIn tProxy tCache tDb : Nat) : Prop :=
  tIn = tProxy ∧ tProxy = tCache ∧ tCache = tDb

def Statement : Prop :=
  ∀ a b c d : Nat, PE2eIngressTlsH21RouteOk a b c d → a = d

end Autoprize
