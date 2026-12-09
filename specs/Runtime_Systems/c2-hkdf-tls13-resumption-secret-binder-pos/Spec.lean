namespace Autoprize

def PTls13ResumptionSecret7PrefixLen (chLen binderLen : Nat) : Option Nat :=
  if 0 < binderLen ∧ binderLen < chLen then some (chLen - binderLen) else none

def Statement : Prop :=
  ∀ ch b pre : Nat, PTls13ResumptionSecret7PrefixLen ch b = some pre → pre < ch ∧ pre + b = ch

end Autoprize
