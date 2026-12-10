namespace Autoprize

def PZ1ClosureFullWebhookSec1Chain (t1 t2 t3 t4 t5 : Nat) : Prop :=
  t1 = t2 ∧ t2 = t3 ∧ t3 = t4 ∧ t4 = t5

def Statement : Prop :=
  ∀ t1 t2 t3 t4 t5 : Nat, PZ1ClosureFullWebhookSec1Chain t1 t2 t3 t4 t5 → t1 = t5

end Autoprize
