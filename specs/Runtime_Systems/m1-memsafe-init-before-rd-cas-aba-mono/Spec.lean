namespace Autoprize

def PM1MemsafeInitBeforeRd6CasTag (cur expected : Nat) : Option Nat :=
  if cur = expected then some (cur + 1) else none

def Statement : Prop :=
  ∀ c e nxt : Nat, PM1MemsafeInitBeforeRd6CasTag c e = some nxt → c < nxt ∧ c = e

end Autoprize
