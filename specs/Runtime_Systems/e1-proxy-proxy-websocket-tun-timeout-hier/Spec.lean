namespace Autoprize

def PProxyWebsocketTun8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyWebsocketTun8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyWebsocketTun8ChildBudget parent elapsed cap ≤ cap

end Autoprize
