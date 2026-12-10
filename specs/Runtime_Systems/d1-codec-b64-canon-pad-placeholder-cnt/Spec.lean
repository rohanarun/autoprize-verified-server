namespace Autoprize

def PD1CodecB64CanonPad8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecB64CanonPad8BindOk p a = true → p = a

end Autoprize
