namespace Autoprize

def varyKey (varyHeaders : List Nat) (req : Nat -> Option Nat) : List (Option Nat) :=
  varyHeaders.map req

def Statement : Prop :=
  (∀ varyHeaders req1 req2 h,
    h ∈ varyHeaders ->
    req1 h ≠ req2 h ->
    varyKey varyHeaders req1 ≠ varyKey varyHeaders req2) ∧
  (∀ varyHeaders req1 req2,
    varyKey varyHeaders req1 = varyKey varyHeaders req2 ↔
    ∀ h ∈ varyHeaders, req1 h = req2 h)

end Autoprize
