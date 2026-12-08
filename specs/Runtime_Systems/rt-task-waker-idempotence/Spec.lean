namespace Autoprize

structure WakerQueue where
  queue : List Nat
  queued : Nat → Bool

def NoDup : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ NoDup xs

def QueueInv (s : WakerQueue) : Prop :=
  NoDup s.queue ∧ ∀ t, s.queued t = true ↔ t ∈ s.queue

inductive WakerStep : WakerQueue → WakerQueue → Prop
  | wakeNew (s : WakerQueue) (t : Nat) (hNot : s.queued t = false) :
      WakerStep s ⟨s.queue ++ [t], fun x => if x == t then true else s.queued x⟩
  | wakeAlready (s : WakerQueue) (t : Nat) (hYes : s.queued t = true) :
      WakerStep s s
  | popHead (t : Nat) (rest : List Nat) (q : Nat → Bool) :
      WakerStep ⟨t :: rest, q⟩ ⟨rest, fun x => if x == t then false else q x⟩

inductive WakerReach : WakerQueue → WakerQueue → Prop
  | refl (s : WakerQueue) : WakerReach s s
  | step {s1 s2 s3 : WakerQueue} : WakerReach s1 s2 → WakerStep s2 s3 → WakerReach s1 s3

def Statement : Prop :=
  ∀ s : WakerQueue,
    WakerReach ⟨[], fun _ => false⟩ s →
    QueueInv s

end Autoprize