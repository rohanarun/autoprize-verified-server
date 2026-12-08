namespace Autoprize

structure IdemEntry where
  keyId       : Nat
  payloadHash : Nat
  respId      : Nat
  deriving DecidableEq

inductive IdemOutcome where
  | executed (respId : Nat)
  | replayed (respId : Nat)
  | conflict
  deriving DecidableEq

structure IdemState where
  entries   : List IdemEntry
  execCount : Nat

def findEntry : List IdemEntry -> Nat -> Option IdemEntry
  | [], _ => none
  | e :: rest, k => if e.keyId = k then some e else findEntry rest k

def handleIdem (compute : Nat -> Nat) (s : IdemState) (k pHash : Nat) :
    IdemState × IdemOutcome :=
  match findEntry s.entries k with
  | none =>
      let r := compute pHash
      ({ entries := { keyId := k, payloadHash := pHash, respId := r } :: s.entries
         execCount := s.execCount + 1 }, .executed r)
  | some e =>
      if e.payloadHash = pHash then
        (s, .replayed e.respId)
      else
        (s, .conflict)

def Statement : Prop :=
  ∀ (compute : Nat -> Nat) (s : IdemState) (k pHash : Nat) (e : IdemEntry),
    findEntry s.entries k = some e ->
    e.payloadHash ≠ pHash ->
    handleIdem compute s k pHash = (s, .conflict)

end Autoprize
