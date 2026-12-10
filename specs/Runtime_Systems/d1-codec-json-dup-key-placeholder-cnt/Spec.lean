namespace Autoprize

def PD1CodecJsonDupKey8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecJsonDupKey8BindOk p a = true → p = a

end Autoprize
