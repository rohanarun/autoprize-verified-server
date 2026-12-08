namespace Autoprize

structure TcbEntry where
  clientId : Nat
  cookieTs : Nat
  allocTime : Nat
  deriving DecidableEq, Repr

structure CookieServer where
  now : Nat
  maxAge : Nat
  tcbs : List TcbEntry
  synCount : Nat
  deriving DecidableEq, Repr

def computeCookie (secret clientId ts : Nat) : Nat :=
  (secret * 31 + clientId * 17 + ts * 13) % 1000003

inductive CookieStep (secret : Nat) : CookieServer → CookieServer → Prop where
  | recvSyn (s : CookieServer) (clientId : Nat) :
      CookieStep secret s { s with synCount := s.synCount + 1 }
  | tick (s : CookieServer) (dt : Nat) :
      CookieStep secret s { s with now := s.now + dt }
  | recvAck (s : CookieServer) (clientId ackNum ts : Nat)
      (hCookie : ackNum = computeCookie secret clientId ts + 1)
      (hLe : ts ≤ s.now)
      (hFresh : s.now - ts ≤ s.maxAge) :
      CookieStep secret s {
        s with tcbs := { clientId := clientId, cookieTs := ts, allocTime := s.now } :: s.tcbs
      }

inductive CookieReach (secret : Nat) : CookieServer → CookieServer → Prop where
  | refl (s : CookieServer) : CookieReach secret s s
  | step {s1 s2 s3 : CookieServer} : CookieStep secret s1 s2 → CookieReach secret s2 s3 → CookieReach secret s1 s3

def Statement : Prop :=
  ∀ (secret maxAge t0 : Nat) (s : CookieServer),
    CookieReach secret { now := t0, maxAge := maxAge, tcbs := [], synCount := 0 } s →
    (∀ e : TcbEntry, e ∈ s.tcbs → e.cookieTs ≤ e.allocTime ∧ e.allocTime - e.cookieTs ≤ maxAge ∧ e.allocTime ≤ s.now)

end Autoprize