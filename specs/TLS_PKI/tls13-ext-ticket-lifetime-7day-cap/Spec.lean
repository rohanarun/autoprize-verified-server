namespace Autoprize

def maxTicketLifetime : Nat := 604800

structure SessionTicket where
  issuedAt : Nat
  lifetime : Nat

def isValidTicket (t : SessionTicket) : Bool :=
  0 < t.lifetime && t.lifetime ≤ maxTicketLifetime

def canResume (t : SessionTicket) (now : Nat) : Bool :=
  isValidTicket t && t.issuedAt ≤ now && now ≤ t.issuedAt + t.lifetime

def Statement : Prop :=
  ∀ (t : SessionTicket) (now : Nat),
    canResume t now = true →
    0 < t.lifetime ∧
    t.lifetime ≤ maxTicketLifetime ∧
    now ≤ t.issuedAt + maxTicketLifetime

end Autoprize