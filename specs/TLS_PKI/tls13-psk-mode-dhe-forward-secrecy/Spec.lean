namespace Autoprize

inductive KexMode where
  | none | fullDhe | pskOnly | pskDhe
  deriving DecidableEq

structure ServerHs where
  established : Bool
  mode        : KexMode
  hasDhe      : Bool
  deriving DecidableEq

inductive Step (requirePfs : Bool) : ServerHs -> ServerHs -> Prop where
  | finishFull (s : ServerHs) :
      s.established = false ->
      Step requirePfs s { established := true, mode := .fullDhe, hasDhe := true }
  | finishPskDhe (s : ServerHs) :
      s.established = false ->
      Step requirePfs s { established := true, mode := .pskDhe, hasDhe := true }
  | finishPskOnly (s : ServerHs) :
      s.established = false -> requirePfs = false ->
      Step requirePfs s { established := true, mode := .pskOnly, hasDhe := false }

inductive Reachable (requirePfs : Bool) : ServerHs -> Prop where
  | base : Reachable requirePfs { established := false, mode := .none, hasDhe := false }
  | step {s s' : ServerHs} : Reachable requirePfs s -> Step requirePfs s s' -> Reachable requirePfs s'

def Statement : Prop :=
  ∀ s, Reachable true s ->
    s.established = true ->
    s.hasDhe = true ∧ (s.mode = .fullDhe ∨ s.mode = .pskDhe) ∧ s.mode ≠ .pskOnly

end Autoprize
