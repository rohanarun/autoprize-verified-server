namespace Autoprize

structure Ep where
  ip : Nat
  port : Nat
  deriving DecidableEq, Repr

structure TrackedFlow where
  localEp : Ep
  remoteEp : Ep
  deriving DecidableEq, Repr

def recordOutbound (f : TrackedFlow) (tbl : List TrackedFlow) : List TrackedFlow :=
  f :: tbl

def allowInbound (src dst : Ep) (tbl : List TrackedFlow) : Prop :=
  { localEp := dst, remoteEp := src } ∈ tbl

def Statement : Prop :=
  (∀ src dst : Ep, ¬ allowInbound src dst []) ∧
  (∀ (f : TrackedFlow) (tbl : List TrackedFlow),
    allowInbound f.remoteEp f.localEp (recordOutbound f tbl)) ∧
  (∀ (f : TrackedFlow) (src dst : Ep) (tbl : List TrackedFlow),
    (dst ≠ f.localEp ∨ src ≠ f.remoteEp) →
    (allowInbound src dst (recordOutbound f tbl) ↔ allowInbound src dst tbl))

end Autoprize