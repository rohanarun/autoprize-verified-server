namespace Autoprize

def PD1CodecCborIndefClose8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecCborIndefClose8BindOk p a = true → p = a

end Autoprize
