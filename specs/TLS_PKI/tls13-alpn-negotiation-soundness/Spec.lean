namespace Autoprize

def negotiateAlpn (serverPrefs clientOffers : List Nat) : Option Nat :=
  serverPrefs.find? (fun p => clientOffers.contains p)

def Statement : Prop :=
  (∀ sp co p, negotiateAlpn sp co = some p -> p ∈ sp ∧ p ∈ co) ∧
  (∀ sp co, negotiateAlpn sp co = none ↔ ∀ p, p ∈ sp -> p ∉ co) ∧
  (∀ sp co p, negotiateAlpn sp co = some p ->
    ∃ pre suf, sp = pre ++ p :: suf ∧ ∀ q ∈ pre, q ∉ co)

end Autoprize
