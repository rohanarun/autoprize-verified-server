namespace Autoprize

structure MediaOffer where
  mediaId : Nat
  qval    : Nat
  deriving DecidableEq

def selectBestMedia : List MediaOffer -> Option MediaOffer
  | [] => none
  | m :: rest =>
      match selectBestMedia rest with
      | none => if m.qval > 0 then some m else none
      | some best =>
          if m.qval > 0 && m.qval ≥ best.qval then some m else some best

def Statement : Prop :=
  (∀ offers m, selectBestMedia offers = some m ->
    m ∈ offers ∧ m.qval > 0 ∧ ∀ m' ∈ offers, m'.qval ≤ m.qval) ∧
  (∀ offers, selectBestMedia offers = none ↔ ∀ m ∈ offers, m.qval = 0)

end Autoprize
