namespace Autoprize

def maxSeq : Nat := 18446744073709551615   -- 2^64 - 1

structure Record where
  epoch   : Nat
  seq     : Nat
  nonce   : Nat
  payload : Nat
  deriving DecidableEq

structure State where
  iv        : Nat
  txEpoch   : Nat
  txSeq     : Nat
  rxEpoch   : Nat
  rxNextSeq : Nat
  sent      : List Record
  net       : List Record
  decrypted : List Record

def initState (iv : Nat) : State :=
  { iv := iv
    txEpoch := 0
    txSeq := 0
    rxEpoch := 0
    rxNextSeq := 0
    sent := []
    net := []
    decrypted := [] }

def mkSendRecord (s : State) (payload : Nat) : State :=
  let pkt : Record := { epoch := s.txEpoch, seq := s.txSeq, nonce := s.iv ^^^ s.txSeq, payload := payload }
  { s with
    txSeq := s.txSeq + 1
    sent  := pkt :: s.sent
    net   := pkt :: s.net }

inductive Step : State -> State -> Prop where
  | sendRecord (s : State) (payload : Nat)
      (hNoWrap : s.txSeq < maxSeq) :
      Step s (mkSendRecord s payload)
  | txKeyUpdate (s : State) :
      Step s { s with txEpoch := s.txEpoch + 1, txSeq := 0 }
  | netDup (s : State) (r : Record)
      (hMem : r ∈ s.net) :
      Step s { s with net := r :: s.net }
  | rxKeyUpdate (s : State) :
      Step s { s with rxEpoch := s.rxEpoch + 1, rxNextSeq := 0 }
  | recvRecord (s : State) (r : Record)
      (hNet : r ∈ s.net)
      (hEpoch : r.epoch = s.rxEpoch)
      (hSeq : r.seq = s.rxNextSeq)
      (hNonce : r.nonce = s.iv ^^^ r.seq) :
      Step s
        { s with
          rxNextSeq := s.rxNextSeq + 1
          decrypted := r :: s.decrypted }

inductive Reachable (iv : Nat) : State -> Prop where
  | init : Reachable iv (initState iv)
  | step {s s' : State} : Reachable iv s -> Step s s' -> Reachable iv s'

/-- Pairwise distinct (epoch, nonce) across a list of records. -/
def UniqueEpochNonces : List Record -> Prop
  | [] => True
  | r :: rs => (∀ r' ∈ rs, r'.epoch = r.epoch -> r'.nonce ≠ r.nonce) ∧ UniqueEpochNonces rs

/-- Strictly decreasing (epoch, seq) order in reverse-chronological decrypted log (no replays / no reordering). -/
def StrictlyOrderedDecrypted : List Record -> Prop
  | [] => True
  | r :: rs =>
      (∀ r' ∈ rs, r'.epoch < r.epoch ∨ (r'.epoch = r.epoch ∧ r'.seq < r.seq)) ∧
      StrictlyOrderedDecrypted rs

/-- TLS 1.3 Record Layer Safety:
    (1) Sender never reuses an AEAD (epoch, nonce) pair;
    (2) Every decrypted record was genuinely sent, in strictly increasing (epoch, seq) order with zero replays. -/
def Statement : Prop :=
  ∀ (iv : Nat) (s : State), Reachable iv s ->
    UniqueEpochNonces s.sent ∧
    StrictlyOrderedDecrypted s.decrypted ∧
    (∀ r ∈ s.decrypted, r ∈ s.sent)

end Autoprize
