namespace Autoprize

inductive H2TlsEvent where
  | sendData (n : Nat)
  | windowUpdate (w : Nat)
  | tlsKeyUpdate

structure H2TlsState where
  winRem      : Nat
  totalCredit : Nat
  bytesSent   : Nat
  keyEpoch    : Nat

def stepH2Tls (s : H2TlsState) : H2TlsEvent -> H2TlsState
  | .sendData n =>
      if n ≤ s.winRem then
        { s with winRem := s.winRem - n, bytesSent := s.bytesSent + n }
      else s
  | .windowUpdate w =>
      { s with winRem := s.winRem + w, totalCredit := s.totalCredit + w }
  | .tlsKeyUpdate =>
      { s with keyEpoch := s.keyEpoch + 1 }

def countKeyUpdates : List H2TlsEvent -> Nat
  | [] => 0
  | .tlsKeyUpdate :: rest => 1 + countKeyUpdates rest
  | _ :: rest => countKeyUpdates rest

def runH2Tls (initWin : Nat) (evs : List H2TlsEvent) : H2TlsState :=
  evs.foldl stepH2Tls
    { winRem := initWin, totalCredit := initWin, bytesSent := 0, keyEpoch := 0 }

def Statement : Prop :=
  ∀ (initWin : Nat) (evs : List H2TlsEvent),
    let sf := runH2Tls initWin evs
    sf.winRem + sf.bytesSent = sf.totalCredit ∧
    sf.keyEpoch = countKeyUpdates evs

end Autoprize
