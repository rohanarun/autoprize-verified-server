namespace Autoprize

structure ClientHello where
  nonce   : Nat
  suites  : List Nat
  dhPub   : Nat
  deriving DecidableEq

structure ServerHello where
  nonce   : Nat
  suite   : Nat
  dhPub   : Nat
  deriving DecidableEq

structure Transcript where
  ch       : ClientHello
  sh       : ServerHello
  serverId : Nat
  deriving DecidableEq

inductive Msg where
  | ch   (m : ClientHello)
  | sh   (m : ServerHello)
  | cert (serverId : Nat)
  | cv   (serverId : Nat) (sig : Nat)
  | fin  (mac : Nat)
  deriving DecidableEq

/-- Abstract cryptographic primitives: hash, signature, DH shared secret, KDF, and MAC. -/
structure Crypto where
  thash  : Transcript -> Nat
  sign   : Nat -> Nat -> Nat        -- sign serverId hash
  dh     : Nat -> Nat -> Nat        -- dh priv pub
  kdf    : Nat -> Nat -> Nat        -- kdf sharedSecret thash
  finMac : Nat -> Nat -> Nat        -- finMac key thash

structure ServerSession where
  serverId : Nat
  dhPriv   : Nat
  tr       : Transcript
  key      : Nat
  deriving DecidableEq

structure ClientSession where
  dhPriv   : Nat
  tr       : Transcript
  key      : Nat
  deriving DecidableEq

structure NetState where
  net     : List Msg
  servers : List ServerSession
  clients : List ClientSession

def initNet : NetState :=
  { net := [], servers := [], clients := [] }

def mkServerStep (C : Crypto) (s : NetState) (serverId dhPriv sNonce suite : Nat) (ch : ClientHello) : NetState :=
  let sh : ServerHello := { nonce := sNonce, suite := suite, dhPub := dhPriv }
  let tr : Transcript := { ch := ch, sh := sh, serverId := serverId }
  let th := C.thash tr
  let k  := C.kdf (C.dh dhPriv ch.dhPub) th
  let sess : ServerSession := { serverId := serverId, dhPriv := dhPriv, tr := tr, key := k }
  { net := .fin (C.finMac k th) :: .cv serverId (C.sign serverId th) :: .cert serverId :: .sh sh :: s.net
    servers := sess :: s.servers
    clients := s.clients }

def mkClientStep (C : Crypto) (s : NetState) (cPriv serverId : Nat) (ch : ClientHello) (sh : ServerHello) : NetState :=
  let tr : Transcript := { ch := ch, sh := sh, serverId := serverId }
  let k  := C.kdf (C.dh cPriv sh.dhPub) (C.thash tr)
  { s with clients := { dhPriv := cPriv, tr := tr, key := k } :: s.clients }

inductive Step (C : Crypto) (honest : Nat -> Prop) : NetState -> NetState -> Prop where
  | sendCH (s : NetState) (ch : ClientHello) :
      Step C honest s { s with net := .ch ch :: s.net }
  | serverRespond (s : NetState) (serverId dhPriv sNonce suite : Nat) (ch : ClientHello)
      (hHonest : honest serverId)
      (hSuite : suite ∈ ch.suites) :
      Step C honest s (mkServerStep C s serverId dhPriv sNonce suite ch)
  | clientFinish (s : NetState) (cPriv serverId : Nat) (ch : ClientHello) (sh : ServerHello)
      (hPub : ch.dhPub = cPriv)
      (hSuite : sh.suite ∈ ch.suites)
      (hSH : .sh sh ∈ s.net)
      (hCert : .cert serverId ∈ s.net)
      (hCV : .cv serverId (C.sign serverId (C.thash { ch := ch, sh := sh, serverId := serverId })) ∈ s.net)
      (hFin : .fin (C.finMac (C.kdf (C.dh cPriv sh.dhPub) (C.thash { ch := ch, sh := sh, serverId := serverId }))
                             (C.thash { ch := ch, sh := sh, serverId := serverId })) ∈ s.net) :
      Step C honest s (mkClientStep C s cPriv serverId ch sh)
  | advInject (s : NetState) (m : Msg)
      -- Active Dolev-Yao adversary may inject ANY message except forging an honest server's signature
      (hNoForge : ∀ sid sig, m = .cv sid sig -> honest sid -> ∃ ss ∈ s.servers, ss.serverId = sid ∧ sig = C.sign sid (C.thash ss.tr)) :
      Step C honest s { s with net := m :: s.net }

inductive Reachable (C : Crypto) (honest : Nat -> Prop) : NetState -> Prop where
  | init : Reachable C honest initNet
  | step {s s' : NetState} : Reachable C honest s -> Step C honest s s' -> Reachable C honest s'

/-- TLS 1.3 Authentication, Downgrade Immunity, and Key Agreement under an active MITM adversary. -/
def Statement : Prop :=
  ∀ (C : Crypto) (honest : Nat -> Prop) (s : NetState),
    (∀ t1 t2, C.thash t1 = C.thash t2 -> t1 = t2) ->
    (∀ sid h1 h2, C.sign sid h1 = C.sign sid h2 -> h1 = h2) ->
    (∀ a b, C.dh a b = C.dh b a) ->
    Reachable C honest s ->
    ∀ cs ∈ s.clients,
      honest cs.tr.serverId ->
      ∃ ss ∈ s.servers,
        ss.serverId = cs.tr.serverId ∧
        ss.tr = cs.tr ∧
        ss.tr.sh.suite ∈ cs.tr.ch.suites ∧
        ss.key = cs.key

end Autoprize
