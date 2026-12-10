namespace Autoprize

def PD1CodecSqlParamBind8BindOk (placeholders args : Nat) : Bool := decide (placeholders = args)

def Statement : Prop :=
  ∀ p a : Nat, PD1CodecSqlParamBind8BindOk p a = true → p = a

end Autoprize
