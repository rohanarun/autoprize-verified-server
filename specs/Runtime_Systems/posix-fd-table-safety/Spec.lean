namespace Autoprize

structure State where
  table : Nat -> Option Nat     -- fd -> inode
  reads : List (Nat × Nat)      -- (fd, inode)

def initState : State :=
  { table := fun _ => none, reads := [] }

inductive Step (maxFds : Nat) : State -> State -> Prop where
  | openFd (s : State) (fd inode : Nat)
      (hBound : fd < maxFds)
      (hFree : s.table fd = none) :
      Step maxFds s { s with table := fun i => if i = fd then some inode else s.table i }
  | dupFd (s : State) (src dst inode : Nat)
      (hBound : dst < maxFds)
      (hSrc : s.table src = some inode) :
      Step maxFds s { s with table := fun i => if i = dst then some inode else s.table i }
  | closeFd (s : State) (fd : Nat) :
      Step maxFds s { s with table := fun i => if i = fd then none else s.table i }
  | readFd (s : State) (fd inode : Nat)
      (hOpen : s.table fd = some inode) :
      Step maxFds s { s with reads := (fd, inode) :: s.reads }

inductive Reachable (maxFds : Nat) : State -> Prop where
  | init : Reachable maxFds initState
  | step {s s' : State} : Reachable maxFds s -> Step maxFds s s' -> Reachable maxFds s'

def Statement : Prop :=
  ∀ (maxFds : Nat) (s : State), Reachable maxFds s ->
    (∀ fd inode, s.table fd = some inode -> fd < maxFds) ∧
    (∀ fd inode, (fd, inode) ∈ s.reads -> fd < maxFds)

end Autoprize
