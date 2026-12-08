namespace Autoprize

inductive HttpVer where
  | v10
  | v11
  deriving DecidableEq, Repr

def shouldPersist (ver : HttpVer) (reqClose respClose reqKeepAlive respKeepAlive : Bool) : Bool :=
  if reqClose || respClose then false
  else
    match ver with
    | HttpVer.v11 => true
    | HttpVer.v10 => reqKeepAlive && respKeepAlive

def Statement : Prop :=
  (∀ (v : HttpVer) (rc rka ska : Bool), shouldPersist v true rc rka ska = false) ∧
  (∀ (v : HttpVer) (qc rka ska : Bool), shouldPersist v qc true rka ska = false) ∧
  (∀ (rka ska : Bool), shouldPersist HttpVer.v11 false false rka ska = true) ∧
  (shouldPersist HttpVer.v10 false false false false = false)

end Autoprize
