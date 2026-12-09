namespace Autoprize

def PTls13RecordAead5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PTls13RecordAead5Mask iv (PTls13RecordAead5Mask iv seq) = seq

end Autoprize
