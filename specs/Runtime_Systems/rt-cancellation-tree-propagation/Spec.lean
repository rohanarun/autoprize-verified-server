namespace Autoprize

inductive TaskTree where
  | task (id : Nat) (cancelled : Bool) (children : List TaskTree)

def cancelTree : TaskTree → TaskTree
  | TaskTree.task id _ cs => TaskTree.task id true (cs.map cancelTree)

def AllCancelled : TaskTree → Prop
  | TaskTree.task _ c cs => c = true ∧ ∀ ch, ch ∈ cs → AllCancelled ch

def Statement : Prop :=
  ∀ t : TaskTree,
    AllCancelled (cancelTree t)

end Autoprize