namespace Autoprize

def PD2CompressHttpCeChain7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressHttpCeChain7FinishOk d e = true → d = e

end Autoprize
