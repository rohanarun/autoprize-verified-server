namespace Autoprize

def PE2e0rttIdempGet1RouteOk (tIn tProxy tCache tDb : Nat) : Prop :=
  tIn = tProxy ∧ tProxy = tCache ∧ tCache = tDb

def Statement : Prop :=
  ∀ a b c d : Nat, PE2e0rttIdempGet1RouteOk a b c d → a = d

end Autoprize
