namespace Autoprize

structure HttpHeader where
  hid : Nat
  val : Nat
  deriving DecidableEq

def sanitizeHeaders (authHid verifiedUid : Nat) (hs : List HttpHeader) : List HttpHeader :=
  { hid := authHid, val := verifiedUid } :: hs.filter (fun h => decide (h.hid ≠ authHid))

def lookupHeader (target : Nat) : List HttpHeader -> Option Nat
  | [] => none
  | h :: rest => if h.hid = target then some h.val else lookupHeader target rest

def Statement : Prop :=
  ∀ (authHid verifiedUid : Nat) (hs : List HttpHeader),
    let out := sanitizeHeaders authHid verifiedUid hs
    lookupHeader authHid out = some verifiedUid ∧
    ∀ h, h ∈ out -> h.hid = authHid -> h.val = verifiedUid

end Autoprize
