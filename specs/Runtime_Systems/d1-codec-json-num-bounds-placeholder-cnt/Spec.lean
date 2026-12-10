namespace Autoprize

def PD1CodecJsonNumBounds8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecJsonNumBounds8BindOk p a = true → p = a

end Autoprize
