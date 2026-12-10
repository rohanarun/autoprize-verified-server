namespace Autoprize

def PD1CodecUtf8Surrogate8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecUtf8Surrogate8BindOk p a = true → p = a

end Autoprize
