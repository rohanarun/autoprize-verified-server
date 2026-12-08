namespace Autoprize

structure HKDF where
  extract     : Nat -> Nat -> Nat            -- salt -> ikm -> prk
  expandLabel : Nat -> Nat -> Nat -> Nat     -- prk -> labelId -> transcriptHash -> secret

-- Distinct RFC 8446 §7.1 label identifiers
def lblDerived   : Nat := 1
def lblCHs       : Nat := 2
def lblSHs       : Nat := 3
def lblCAp       : Nat := 4
def lblSAp       : Nat := 5

structure Keys where
  cHs : Nat
  sHs : Nat
  cAp : Nat
  sAp : Nat

def deriveKeys (H : HKDF) (psk dhShared thSH thSF : Nat) : Keys :=
  let early   := H.extract 0 psk
  let d1      := H.expandLabel early lblDerived 0
  let hsSec   := H.extract d1 dhShared
  let cHs     := H.expandLabel hsSec lblCHs thSH
  let sHs     := H.expandLabel hsSec lblSHs thSH
  let d2      := H.expandLabel hsSec lblDerived 0
  let master  := H.extract d2 0
  let cAp     := H.expandLabel master lblCAp thSF
  let sAp     := H.expandLabel master lblSAp thSF
  { cHs := cHs, sHs := sHs, cAp := cAp, sAp := sAp }

/-- TLS 1.3 Key Schedule Domain Separation & Transcript Binding. -/
def Statement : Prop :=
  ∀ (H : HKDF),
    (∀ s1 i1 s2 i2, H.extract s1 i1 = H.extract s2 i2 -> s1 = s2 ∧ i1 = i2) ->
    (∀ p1 l1 t1 p2 l2 t2, H.expandLabel p1 l1 t1 = H.expandLabel p2 l2 t2 -> p1 = p2 ∧ l1 = l2 ∧ t1 = t2) ->
    (∀ psk dh thSH thSF,
      let k := deriveKeys H psk dh thSH thSF
      k.cHs ≠ k.sHs ∧ k.cHs ≠ k.cAp ∧ k.cHs ≠ k.sAp ∧
      k.sHs ≠ k.cAp ∧ k.sHs ≠ k.sAp ∧ k.cAp ≠ k.sAp) ∧
    (∀ psk1 dh1 thSH1 thSF1 psk2 dh2 thSH2 thSF2,
      (deriveKeys H psk1 dh1 thSH1 thSF1).cAp = (deriveKeys H psk2 dh2 thSH2 thSF2).cAp ->
      psk1 = psk2 ∧ dh1 = dh2 ∧ thSF1 = thSF2)

end Autoprize
