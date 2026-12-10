namespace Autoprize

def PD1CodecMsgpackStrLen8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecMsgpackStrLen8BindOk p a = true → p = a

end Autoprize
