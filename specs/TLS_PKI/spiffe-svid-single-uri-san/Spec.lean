namespace Autoprize

structure X509SVID where
  uriSANs : List String
  isCA : Bool
  keyCertSign : Bool
  crlSign : Bool
  digitalSignature : Bool
  deriving DecidableEq, Repr

def validX509SVID (c : X509SVID) : Bool :=
  (c.uriSANs.length == 1) &&
  (!c.isCA) &&
  (!c.keyCertSign) &&
  (!c.crlSign) &&
  c.digitalSignature

def Statement : Prop :=
  (∀ (c : X509SVID),
    validX509SVID c = true →
    (∃ u, c.uriSANs = [u]) ∧ c.isCA = false ∧ c.keyCertSign = false ∧ c.crlSign = false) ∧
  (∀ (c : X509SVID) (u1 u2 : String),
    validX509SVID { c with uriSANs := u1 :: u2 :: c.uriSANs } = false) ∧
  (∀ (c : X509SVID),
    validX509SVID { c with isCA := true } = false)

end Autoprize
