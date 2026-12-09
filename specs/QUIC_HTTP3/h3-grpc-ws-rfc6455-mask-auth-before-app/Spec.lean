namespace Autoprize

def PWsRfc6455Mask2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PWsRfc6455Mask2CanSendApp ph = false

end Autoprize
