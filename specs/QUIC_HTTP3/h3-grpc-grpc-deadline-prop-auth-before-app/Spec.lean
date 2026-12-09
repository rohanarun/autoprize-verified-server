namespace Autoprize

def PGrpcDeadlineProp2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PGrpcDeadlineProp2CanSendApp ph = false

end Autoprize
