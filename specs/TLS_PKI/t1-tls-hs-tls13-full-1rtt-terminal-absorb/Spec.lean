namespace Autoprize

def PTls13Full1rtt1Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PTls13Full1rtt1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13Full1rtt1Run n (PTls13Full1rtt1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13Full1rtt1Run n 7 = 7

end Autoprize
