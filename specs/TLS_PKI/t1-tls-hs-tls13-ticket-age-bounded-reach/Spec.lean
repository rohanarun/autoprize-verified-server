namespace Autoprize

def PTls13TicketAge3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PTls13TicketAge3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13TicketAge3Run n (PTls13TicketAge3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PTls13TicketAge3Run n s = min (s + n) 6

end Autoprize
