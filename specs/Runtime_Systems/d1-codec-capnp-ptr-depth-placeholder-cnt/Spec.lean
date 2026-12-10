namespace Autoprize

def PD1CodecCapnpPtrDepth8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecCapnpPtrDepth8BindOk p a = true → p = a

end Autoprize
