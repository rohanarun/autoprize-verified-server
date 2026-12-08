namespace Autoprize

inductive TLSASelector where
  | fullCert
  | spki
  deriving DecidableEq, Repr

inductive TLSAMatchType where
  | exact
  | sha256
  | sha512
  deriving DecidableEq, Repr

structure CertData where
  fullBytes : Nat
  spkiBytes : Nat
  deriving DecidableEq, Repr

def applyMatchType (h256 h512 : Nat → Nat) (mt : TLSAMatchType) (x : Nat) : Nat :=
  match mt with
  | TLSAMatchType.exact => x
  | TLSAMatchType.sha256 => h256 x
  | TLSAMatchType.sha512 => h512 x

def tlsaDigest (h256 h512 : Nat → Nat) (sel : TLSASelector) (mt : TLSAMatchType) (c : CertData) : Nat :=
  let raw := match sel with
    | TLSASelector.fullCert => c.fullBytes
    | TLSASelector.spki => c.spkiBytes
  applyMatchType h256 h512 mt raw

def Statement : Prop :=
  ∀ (h256 h512 : Nat → Nat) (mt : TLSAMatchType) (c1 c2 : CertData) (pin : Nat),
    c1.spkiBytes = c2.spkiBytes →
    (tlsaDigest h256 h512 TLSASelector.spki mt c1 == pin) =
      (tlsaDigest h256 h512 TLSASelector.spki mt c2 == pin)

end Autoprize
