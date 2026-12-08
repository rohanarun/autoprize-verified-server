namespace Autoprize

structure TicketLock where
  nextTicket : Nat
  nowServing : Nat

inductive TicketStep : TicketLock → TicketLock → Prop
  | takeTicket (s : TicketLock) :
      TicketStep s ⟨s.nextTicket + 1, s.nowServing⟩
  | unlock (s : TicketLock) (hHeld : s.nowServing < s.nextTicket) :
      TicketStep s ⟨s.nextTicket, s.nowServing + 1⟩

inductive TicketReach : TicketLock → TicketLock → Prop
  | refl (s : TicketLock) : TicketReach s s
  | step {s1 s2 s3 : TicketLock} : TicketReach s1 s2 → TicketStep s2 s3 → TicketReach s1 s3

def Statement : Prop :=
  ∀ s1 s2 : TicketLock,
    s1.nowServing ≤ s1.nextTicket →
    TicketReach s1 s2 →
    s2.nowServing ≤ s2.nextTicket ∧
    s1.nextTicket ≤ s2.nextTicket ∧
    s1.nowServing ≤ s2.nowServing

end Autoprize