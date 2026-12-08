namespace Autoprize

structure AlpnCert where
  alpn : String
  sans : List String
  acmeExtCritical : Bool
  acmeExtDigest : Option Nat
  deriving DecidableEq, Repr

def validAlpn01 (targetDomain : String) (expectedDigest : Nat) (c : AlpnCert) : Bool :=
  (c.alpn == "acme-tls/1") &&
  (c.sans == [targetDomain]) &&
  c.acmeExtCritical &&
  (c.acmeExtDigest == some expectedDigest)

def Statement : Prop :=
  (∀ (dom : String) (dig : Nat) (c : AlpnCert),
    validAlpn01 dom dig c = true →
    c.alpn = "acme-tls/1" ∧ c.sans = [dom] ∧ c.acmeExtCritical = true ∧ c.acmeExtDigest = some dig) ∧
  (∀ (dom extra : String) (dig : Nat) (c : AlpnCert),
    validAlpn01 dom dig { c with sans := dom :: extra :: c.sans } = false)

end Autoprize
