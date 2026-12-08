namespace Autoprize

inductive HsEvent where
  | startHs (cookieOk : Bool)
  | finishHs

structure HsState where
  maxHs      : Nat
  activeHs   : Nat
  admittedHs : Nat
  completedHs : Nat

def stepHs (s : HsState) : HsEvent -> HsState
  | .startHs cookieOk =>
      if cookieOk && s.activeHs < s.maxHs then
        { s with activeHs := s.activeHs + 1, admittedHs := s.admittedHs + 1 }
      else s
  | .finishHs =>
      if 0 < s.activeHs then
        { s with activeHs := s.activeHs - 1, completedHs := s.completedHs + 1 }
      else s

def runHs (maxHs : Nat) (evs : List HsEvent) : HsState :=
  evs.foldl stepHs { maxHs := maxHs, activeHs := 0, admittedHs := 0, completedHs := 0 }

def Statement : Prop :=
  ∀ (maxHs : Nat) (evs : List HsEvent),
    let sf := runHs maxHs evs
    sf.activeHs ≤ maxHs ∧ sf.completedHs + sf.activeHs = sf.admittedHs

end Autoprize
