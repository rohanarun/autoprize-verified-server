namespace Autoprize

def PWgTai64nMono9Slot (now delay : Nat) : Nat := (now + delay) % 12

def Statement : Prop :=
  ∀ now delay : Nat, PWgTai64nMono9Slot now delay < 12

end Autoprize
