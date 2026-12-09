namespace Autoprize

def PLsmLevelDisjoint6Insert (bits mask : Nat) : Nat := bits ||| mask
def PLsmLevelDisjoint6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PLsmLevelDisjoint6Query (PLsmLevelDisjoint6Insert bits mask) mask = true

end Autoprize
