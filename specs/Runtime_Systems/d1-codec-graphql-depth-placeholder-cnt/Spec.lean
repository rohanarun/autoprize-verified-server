namespace Autoprize

def PD1CodecGraphqlDepth8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecGraphqlDepth8BindOk p a = true → p = a

end Autoprize
