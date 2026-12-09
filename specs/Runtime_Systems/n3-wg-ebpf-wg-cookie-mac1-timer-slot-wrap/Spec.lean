namespace Autoprize

def PWgCookieMac19Slot (now delay : Nat) : Nat := (now + delay) % 148

def Statement : Prop :=
  ∀ now delay : Nat, PWgCookieMac19Slot now delay < 148

end Autoprize
