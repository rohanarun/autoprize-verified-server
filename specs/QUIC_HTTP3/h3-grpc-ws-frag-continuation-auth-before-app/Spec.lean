namespace Autoprize

def PWsFragContinuation2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PWsFragContinuation2CanSendApp ph = false

end Autoprize
