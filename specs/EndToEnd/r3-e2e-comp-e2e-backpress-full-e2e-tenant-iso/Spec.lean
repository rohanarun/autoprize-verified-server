namespace Autoprize

def PE2eBackpressFull1RouteOk (tIn tProxy tCache tDb : Nat) : Prop :=
  tIn = tProxy ∧ tProxy = tCache ∧ tCache = tDb

def Statement : Prop :=
  ∀ a b c d : Nat, PE2eBackpressFull1RouteOk a b c d → a = d

end Autoprize
