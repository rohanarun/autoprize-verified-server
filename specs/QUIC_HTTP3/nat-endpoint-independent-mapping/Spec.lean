namespace Autoprize

structure IntEp where
  srcIp : Nat
  srcPort : Nat
  deriving DecidableEq, Repr

structure ExtDst where
  dstIp : Nat
  dstPort : Nat
  deriving DecidableEq, Repr

structure EimEntry where
  internal : IntEp
  extPort : Nat
  deriving DecidableEq, Repr

def lookupEim (ep : IntEp) : List EimEntry → Option Nat
  | [] => none
  | e :: es => if e.internal = ep then some e.extPort else lookupEim ep es

def translateEim (tbl : List EimEntry) (nextPort : Nat) (ep : IntEp) (_dst : ExtDst) : Nat :=
  match lookupEim ep tbl with
  | some p => p
  | none => nextPort

def Statement : Prop :=
  ∀ (tbl : List EimEntry) (nextPort : Nat) (ep : IntEp) (d1 d2 : ExtDst),
    translateEim tbl nextPort ep d1 = translateEim tbl nextPort ep d2

end Autoprize