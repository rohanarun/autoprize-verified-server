namespace Autoprize

structure SeqLock where
  seq : Nat
  writing : Bool

inductive SeqStep : SeqLock → SeqLock → Prop
  | beginWrite (s : SeqLock) (hIdle : s.writing = false) :
      SeqStep s ⟨s.seq + 1, true⟩
  | endWrite (s : SeqLock) (hAct : s.writing = true) :
      SeqStep s ⟨s.seq + 1, false⟩

inductive SeqReach : SeqLock → SeqLock → Prop
  | refl (s : SeqLock) : SeqReach s s
  | step {s1 s2 s3 : SeqLock} : SeqReach s1 s2 → SeqStep s2 s3 → SeqReach s1 s3

def Statement : Prop :=
  ∀ s : SeqLock,
    SeqReach ⟨0, false⟩ s →
    (s.writing = true ↔ s.seq % 2 = 1) ∧
    (s.writing = false ↔ s.seq % 2 = 0)

end Autoprize