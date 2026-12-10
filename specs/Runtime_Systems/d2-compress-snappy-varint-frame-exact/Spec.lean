namespace Autoprize

def PD2CompressSnappyVarint7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressSnappyVarint7FinishOk d e = true → d = e

end Autoprize
