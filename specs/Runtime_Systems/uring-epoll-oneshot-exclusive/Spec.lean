namespace Autoprize

structure EpollFd where
  armed : Bool
  activeOwners : Nat

inductive EpollStep : EpollFd → EpollFd → Prop
  | dispatch (s : EpollFd) (hArmed : s.armed = true) :
      EpollStep s ⟨false, s.activeOwners + 1⟩
  | rearm (s : EpollFd) (hDis : s.armed = false) (hOwn : s.activeOwners = 1) :
      EpollStep s ⟨true, 0⟩

inductive EpollReach : EpollFd → EpollFd → Prop
  | refl (s : EpollFd) : EpollReach s s
  | step {s1 s2 s3 : EpollFd} : EpollReach s1 s2 → EpollStep s2 s3 → EpollReach s1 s3

def Statement : Prop :=
  ∀ s : EpollFd,
    EpollReach ⟨true, 0⟩ s →
    s.activeOwners ≤ 1 ∧ (s.armed = true → s.activeOwners = 0)

end Autoprize