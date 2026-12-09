namespace Autoprize

def PStackCanaryGuard9Slot (now delay : Nat) : Nat := (now + delay) % 65536

def Statement : Prop :=
  ∀ now delay : Nat, PStackCanaryGuard9Slot now delay < 65536

end Autoprize
