namespace Autoprize

def PWgCookieMac29Slot (now delay : Nat) : Nat := (now + delay) % 148

def Statement : Prop :=
  ∀ now delay : Nat, PWgCookieMac29Slot now delay < 148

end Autoprize
