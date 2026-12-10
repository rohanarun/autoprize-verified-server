namespace Autoprize

def PD1CodecProtoFieldNum8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecProtoFieldNum8BindOk p a = true → p = a

end Autoprize
