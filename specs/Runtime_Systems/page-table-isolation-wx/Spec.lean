namespace Autoprize

structure PTE where
  writable : Bool
  exec     : Bool
  user     : Bool
  pfn      : Nat
  deriving DecidableEq

structure State where
  pt         : Nat -> Option PTE
  kernelPfns : Nat -> Bool

def initState (kpfns : Nat -> Bool) : State :=
  { pt := fun _ => none, kernelPfns := kpfns }

inductive Step : State -> State -> Prop where
  | mapPage (s : State) (vpn : Nat) (e : PTE)
      (hWX : ¬ (e.writable = true ∧ e.exec = true))
      (hNoKern : e.user = true -> s.kernelPfns e.pfn = false) :
      Step s { s with pt := fun v => if v = vpn then some e else s.pt v }
  | protectPage (s : State) (vpn : Nat) (e : PTE) (w x : Bool)
      (hCur : s.pt vpn = some e)
      (hWX : ¬ (w = true ∧ x = true)) :
      Step s { s with pt := fun v => if v = vpn then some { e with writable := w, exec := x } else s.pt v }
  | unmapPage (s : State) (vpn : Nat) :
      Step s { s with pt := fun v => if v = vpn then none else s.pt v }

inductive Reachable (kpfns : Nat -> Bool) : State -> Prop where
  | init : Reachable kpfns (initState kpfns)
  | step {s s' : State} : Reachable kpfns s -> Step s s' -> Reachable kpfns s'

def Statement : Prop :=
  ∀ (kpfns : Nat -> Bool) (s : State), Reachable kpfns s ->
    ∀ vpn e, s.pt vpn = some e ->
      ¬ (e.writable = true ∧ e.exec = true) ∧
      (e.user = true -> kpfns e.pfn = false)

end Autoprize
