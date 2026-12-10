namespace Autoprize

def PD1CodecTlvLengthExact8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecTlvLengthExact8BindOk p a = true → p = a

end Autoprize
