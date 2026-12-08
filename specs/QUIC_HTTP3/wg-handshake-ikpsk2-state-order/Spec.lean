namespace Autoprize

inductive WgPhase where
  | idle
  | initSent
  | respVerified
  | transport
  deriving DecidableEq, Repr

structure WgHs where
  phase : WgPhase
  mac1Valid : Bool
  dhRespValid : Bool
  transportPackets : Nat
  deriving DecidableEq, Repr

inductive WgHsStep : WgHs → WgHs → Prop where
  | sendInit (s : WgHs) (h : s.phase = .idle) :
      WgHsStep s { s with phase := .initSent, mac1Valid := true }
  | verifyResp (s : WgHs) (h : s.phase = .initSent) (hMac : s.mac1Valid = true) :
      WgHsStep s { s with phase := .respVerified, dhRespValid := true }
  | deriveKeys (s : WgHs) (h : s.phase = .respVerified) :
      WgHsStep s { s with phase := .transport }
  | sendTransport (s : WgHs) (h : s.phase = .transport) :
      WgHsStep s { s with transportPackets := s.transportPackets + 1 }

inductive WgHsReach : WgHs → WgHs → Prop where
  | refl (s : WgHs) : WgHsReach s s
  | step {s1 s2 s3 : WgHs} : WgHsStep s1 s2 → WgHsReach s2 s3 → WgHsReach s1 s3

def Statement : Prop :=
  ∀ s : WgHs,
    WgHsReach { phase := .idle, mac1Valid := false, dhRespValid := false, transportPackets := 0 } s →
    (s.phase = .transport ∨ 0 < s.transportPackets) →
    s.mac1Valid = true ∧ s.dhRespValid = true

end Autoprize