namespace Autoprize

def PWsControlNoFrag2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PWsControlNoFrag2CanSendApp ph = false

end Autoprize
