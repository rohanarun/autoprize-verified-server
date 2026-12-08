namespace Autoprize

structure ReentrantMutex where
  owner : Option Nat
  depth : Nat

inductive MutexStep : ReentrantMutex → ReentrantMutex → Prop
  | lockFresh (tid : Nat) :
      MutexStep ⟨none, 0⟩ ⟨some tid, 1⟩
  | lockReentrant (tid d : Nat) (hPos : d > 0) :
      MutexStep ⟨some tid, d⟩ ⟨some tid, d + 1⟩
  | unlockNested (tid d : Nat) (hGt : d > 1) :
      MutexStep ⟨some tid, d⟩ ⟨some tid, d - 1⟩
  | unlockLast (tid : Nat) :
      MutexStep ⟨some tid, 1⟩ ⟨none, 0⟩

inductive MutexReach : ReentrantMutex → ReentrantMutex → Prop
  | refl (s : ReentrantMutex) : MutexReach s s
  | step {s1 s2 s3 : ReentrantMutex} : MutexReach s1 s2 → MutexStep s2 s3 → MutexReach s1 s3

def Statement : Prop :=
  ∀ s : ReentrantMutex,
    MutexReach ⟨none, 0⟩ s →
    (s.owner = none ↔ s.depth = 0)

end Autoprize