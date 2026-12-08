namespace Autoprize

inductive LitKind where
  | incremental
  | withoutIndex
  | neverIndexed
  deriving DecidableEq, Repr

structure LitHeader where
  kind : LitKind
  val : Nat
  deriving DecidableEq, Repr

def proxyProcess (dyn : List Nat) (h : LitHeader) : List Nat × LitHeader :=
  match h.kind with
  | LitKind.incremental => (h.val :: dyn, h)
  | LitKind.withoutIndex => (dyn, h)
  | LitKind.neverIndexed => (dyn, { kind := LitKind.neverIndexed, val := h.val })

def proxyForwardAll (dyn : List Nat) : List LitHeader → List Nat × List LitHeader
  | [] => (dyn, [])
  | h :: hs =>
    let (dyn1, h1) := proxyProcess dyn h
    let (dyn2, hs2) := proxyForwardAll dyn1 hs
    (dyn2, h1 :: hs2)

def Statement : Prop :=
  ∀ (dyn : List Nat) (hs : List LitHeader),
    (∀ h, h ∈ hs → h.kind = LitKind.neverIndexed) →
    (proxyForwardAll dyn hs).1 = dyn ∧
    (∀ h', h' ∈ (proxyForwardAll dyn hs).2 → h'.kind = LitKind.neverIndexed)

end Autoprize
