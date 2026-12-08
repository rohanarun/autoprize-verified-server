namespace Autoprize

def negotiateAlpn (serverAlpn clientAlpn : List String) : Option String :=
  serverAlpn.find? (fun p => !p.isEmpty && clientAlpn.contains p)

def Statement : Prop :=
  ∀ (sAlpn cAlpn : List String) (p : String),
    negotiateAlpn sAlpn cAlpn = some p →
    p ≠ "" ∧ p ∈ sAlpn ∧ p ∈ cAlpn

end Autoprize