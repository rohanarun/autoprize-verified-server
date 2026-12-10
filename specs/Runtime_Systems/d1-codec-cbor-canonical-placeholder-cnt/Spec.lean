namespace Autoprize

def PD1CodecCborCanonical8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecCborCanonical8BindOk p a = true → p = a

end Autoprize
