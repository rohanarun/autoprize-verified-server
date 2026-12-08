namespace Autoprize

inductive Action where
  | allow
  | eperm
  | kill
  deriving DecidableEq

def evalFilter (archOk : Bool) (denylist : List Nat) (nr : Nat) : Action :=
  if !archOk then .kill
  else if nr ∈ denylist then .eperm
  else .allow

def Statement : Prop :=
  ∀ (archOk : Bool) (denylist : List Nat) (nr : Nat),
    (archOk = false -> evalFilter archOk denylist nr = .kill) ∧
    (nr ∈ denylist -> evalFilter archOk denylist nr ≠ .allow) ∧
    (evalFilter archOk denylist nr = .allow -> archOk = true ∧ nr ∉ denylist)

end Autoprize
