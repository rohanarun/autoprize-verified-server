namespace Autoprize

structure TLSARec where
  usable : Bool
  pin : Nat
  deriving DecidableEq, Repr

def recMatches (certPin : Nat) (r : TLSARec) : Bool :=
  r.usable && (r.pin == certPin)

def rrsetMatches (certPin : Nat) (rrset : List TLSARec) : Bool :=
  rrset.any (recMatches certPin)

def Statement : Prop :=
  (∀ (p : Nat), rrsetMatches p [] = false) ∧
  (∀ (p : Nat) (r1 r2 : List TLSARec),
    rrsetMatches p (r1 ++ r2) = (rrsetMatches p r1 || rrsetMatches p r2)) ∧
  (∀ (p : Nat) (r : TLSARec) (rs : List TLSARec),
    rrsetMatches p rs = true → rrsetMatches p (r :: rs) = true)

end Autoprize
