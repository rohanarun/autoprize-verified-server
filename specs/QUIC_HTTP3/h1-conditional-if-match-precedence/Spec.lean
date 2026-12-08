namespace Autoprize

inductive CondResult where
  | proceed
  | precondFailed412
  | notModified304
  deriving DecidableEq, Repr

def evalCond (ifMatch : Option Bool) (ifUnmod : Option Bool)
    (ifNoneMatch : Option Bool) (ifMod : Option Bool) (isSafeMethod : Bool) : CondResult :=
  let step1Ok :=
    match ifMatch with
    | some ok => ok
    | none => ifUnmod.getD true
  if !step1Ok then CondResult.precondFailed412
  else
    let step2Ok :=
      match ifNoneMatch with
      | some ok => ok
      | none => ifMod.getD true
    if !step2Ok then
      if isSafeMethod then CondResult.notModified304 else CondResult.precondFailed412
    else
      CondResult.proceed

def Statement : Prop :=
  (∀ (im : Bool) (u1 u2 inm ims : Option Bool) (safe : Bool),
    evalCond (some im) u1 inm ims safe = evalCond (some im) u2 inm ims safe) ∧
  (∀ (im iu : Option Bool) (inm : Bool) (m1 m2 : Option Bool) (safe : Bool),
    evalCond im iu (some inm) m1 safe = evalCond im iu (some inm) m2 safe) ∧
  (∀ (iu inm ims : Option Bool) (safe : Bool),
    evalCond (some false) iu inm ims safe = CondResult.precondFailed412)

end Autoprize
