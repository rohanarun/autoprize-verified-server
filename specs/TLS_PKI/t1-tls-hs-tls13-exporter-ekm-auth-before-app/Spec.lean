namespace Autoprize

def PTls13ExporterEkm2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PTls13ExporterEkm2CanSendApp ph = false

end Autoprize
