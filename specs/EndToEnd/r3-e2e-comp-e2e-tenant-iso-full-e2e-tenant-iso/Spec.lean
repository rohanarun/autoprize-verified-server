namespace Autoprize

def PE2eTenantIsoFull1RouteOk (tIn tProxy tCache tDb : Nat) : Prop :=
  tIn = tProxy ∧ tProxy = tCache ∧ tCache = tDb

def Statement : Prop :=
  ∀ a b c d : Nat, PE2eTenantIsoFull1RouteOk a b c d → a = d

end Autoprize
