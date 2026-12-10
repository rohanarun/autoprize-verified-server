namespace Autoprize

def PD1CodecDnsPunycode8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecDnsPunycode8BindOk p a = true → p = a

end Autoprize
