namespace Autoprize

structure EchServerState where
  echAccepted : Bool
  fellBackToOuter : Bool
  sentRetryConfigs : Bool

inductive EchServerStep : EchServerState → EchServerState → Prop where
  | acceptInner (s : EchServerState) (h1 : s.echAccepted = false) (h2 : s.fellBackToOuter = false) :
      EchServerStep s { echAccepted := true, fellBackToOuter := false, sentRetryConfigs := false }
  | fallbackOuter (s : EchServerState) (h1 : s.echAccepted = false) (h2 : s.fellBackToOuter = false) :
      EchServerStep s { echAccepted := false, fellBackToOuter := true, sentRetryConfigs := false }
  | emitRetryConfigs (s : EchServerState) (h : s.fellBackToOuter = true) :
      EchServerStep s { echAccepted := false, fellBackToOuter := true, sentRetryConfigs := true }

inductive EchServerReach : EchServerState → Prop where
  | init : EchServerReach { echAccepted := false, fellBackToOuter := false, sentRetryConfigs := false }
  | step {s1 s2} : EchServerReach s1 → EchServerStep s1 s2 → EchServerReach s2

def Statement : Prop :=
  ∀ s : EchServerState,
    EchServerReach s →
    (s.sentRetryConfigs = true → s.echAccepted = false ∧ s.fellBackToOuter = true) ∧
    ¬ (s.echAccepted = true ∧ s.fellBackToOuter = true)

end Autoprize