namespace Autoprize

structure X509Ext where
  oid : Nat
  critical : Bool
  deriving DecidableEq, Repr

def extOk (supported : List Nat) (e : X509Ext) : Bool :=
  (!e.critical) || supported.contains e.oid

def extsAccepted (supported : List Nat) (exts : List X509Ext) : Bool :=
  exts.all (extOk supported)

def Statement : Prop :=
  (∀ (sup : List Nat) (exts : List X509Ext),
    extsAccepted sup exts = true ↔ ∀ e, e ∈ exts → e.critical = true → sup.contains e.oid = true) ∧
  (∀ (sup : List Nat) (exts : List X509Ext) (oid : Nat),
    extsAccepted sup ({ oid := oid, critical := false } :: exts) = extsAccepted sup exts)

end Autoprize
