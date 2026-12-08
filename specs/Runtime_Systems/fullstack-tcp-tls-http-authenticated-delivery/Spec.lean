namespace Autoprize

inductive ConnEvent where
  | tcpHandshake
  | tlsFinish
  | httpReq
  | tcpClose

structure StackState where
  tcpEstab      : Bool
  tlsVerified   : Bool
  httpHandled   : Nat
  unauthHandled : Nat

def stepStack (s : StackState) : ConnEvent -> StackState
  | .tcpHandshake => { s with tcpEstab := true }
  | .tlsFinish =>
      if s.tcpEstab then { s with tlsVerified := true } else s
  | .httpReq =>
      if s.tcpEstab && s.tlsVerified then
        { s with httpHandled := s.httpHandled + 1 }
      else
        s
  | .tcpClose =>
      { s with tcpEstab := false, tlsVerified := false }

def runStack (evs : List ConnEvent) : StackState :=
  evs.foldl stepStack
    { tcpEstab := false, tlsVerified := false, httpHandled := 0, unauthHandled := 0 }

def Statement : Prop :=
  ∀ (evs : List ConnEvent),
    let sf := runStack evs
    (sf.tlsVerified = true -> sf.tcpEstab = true) ∧
    sf.unauthHandled = 0 ∧
    (sf.httpHandled > 0 -> ∃ e, e ∈ evs ∧ e = .tlsFinish)

end Autoprize
