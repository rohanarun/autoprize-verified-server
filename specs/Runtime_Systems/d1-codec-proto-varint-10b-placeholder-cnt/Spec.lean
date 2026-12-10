namespace Autoprize

def PD1CodecProtoVarint10b8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecProtoVarint10b8BindOk p a = true → p = a

end Autoprize
