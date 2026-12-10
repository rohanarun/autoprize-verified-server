namespace Autoprize

def PD1CodecJsonDepthCap8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecJsonDepthCap8BindOk p a = true → p = a

end Autoprize
