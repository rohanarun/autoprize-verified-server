namespace Autoprize

inductive Scheme where
  | http
  | https
  deriving DecidableEq, Repr

def defaultPort : Scheme → Nat
  | Scheme.http => 80
  | Scheme.https => 443

structure RawOrigin where
  scheme : Scheme
  host : String
  port : Option Nat
  deriving DecidableEq, Repr

def normalizeOrigin (o : RawOrigin) : RawOrigin :=
  { scheme := o.scheme, host := o.host, port := some (o.port.getD (defaultPort o.scheme)) }

def Statement : Prop :=
  (∀ o : RawOrigin, normalizeOrigin (normalizeOrigin o) = normalizeOrigin o) ∧
  (∀ h : String, normalizeOrigin { scheme := Scheme.http, host := h, port := none } =
                 normalizeOrigin { scheme := Scheme.http, host := h, port := some 80 }) ∧
  (∀ h : String, normalizeOrigin { scheme := Scheme.https, host := h, port := none } =
                 normalizeOrigin { scheme := Scheme.https, host := h, port := some 443 }) ∧
  (∀ (h1 h2 : String) (p1 p2 : Option Nat),
    normalizeOrigin { scheme := Scheme.http, host := h1, port := p1 } ≠
    normalizeOrigin { scheme := Scheme.https, host := h2, port := p2 })

end Autoprize
