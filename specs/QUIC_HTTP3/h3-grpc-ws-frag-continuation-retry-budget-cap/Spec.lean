namespace Autoprize

def PWsFragContinuation9AllowRetry (reqs retries : Nat) : Bool :=
  decide ((retries + 1) * 5 ≤ reqs)

def Statement : Prop :=
  ∀ reqs retries : Nat, PWsFragContinuation9AllowRetry reqs retries = true →
    (retries + 1) * 5 ≤ reqs ∧ retries * 5 < reqs

end Autoprize
