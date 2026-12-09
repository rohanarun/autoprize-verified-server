namespace Autoprize

def PProxyGrpcTrailers2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyGrpcTrailers2CanSendApp ph = false

end Autoprize
