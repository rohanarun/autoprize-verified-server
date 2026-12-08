namespace Autoprize

def echVersion : Nat := 0xfe0d

structure EchConfig where
  version : Nat
  configId : Nat
  suites : List (Nat × Nat)

def supportsAnySuite (clientSuites cfgSuites : List (Nat × Nat)) : Bool :=
  cfgSuites.any (fun s => clientSuites.contains s)

def selectEchConfig (clientSuites : List (Nat × Nat)) (cfgs : List EchConfig) : Option EchConfig :=
  cfgs.find? (fun c => c.version == echVersion && supportsAnySuite clientSuites c.suites)

def Statement : Prop :=
  ∀ (clientSuites : List (Nat × Nat)) (cfgs : List EchConfig) (cfg : EchConfig),
    selectEchConfig clientSuites cfgs = some cfg →
    cfg ∈ cfgs ∧
    cfg.version = echVersion ∧
    (∃ s ∈ cfg.suites, s ∈ clientSuites)

end Autoprize