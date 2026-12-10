namespace Autoprize

def PD2CompressLz4BlockBounds7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressLz4BlockBounds7FinishOk d e = true → d = e

end Autoprize
