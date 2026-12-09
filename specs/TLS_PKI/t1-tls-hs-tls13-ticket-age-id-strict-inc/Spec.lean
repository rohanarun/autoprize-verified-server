namespace Autoprize

def PTls13TicketAge5NextId (id : Nat) : Nat := id + 2

def PTls13TicketAge5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls13TicketAge5AllocN n (PTls13TicketAge5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls13TicketAge5AllocN n id = id + 2 * n ∧ PTls13TicketAge5AllocN n id % 2 = id % 2

end Autoprize
