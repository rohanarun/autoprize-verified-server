namespace Autoprize

def PD1CodecUtf8Overlong8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecUtf8Overlong8BindOk p a = true → p = a

end Autoprize
