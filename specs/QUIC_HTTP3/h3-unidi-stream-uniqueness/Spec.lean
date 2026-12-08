namespace Autoprize

inductive CritStream where
  | control
  | qpackEnc
  | qpackDec
  deriving DecidableEq, Repr

structure CritOpened where
  hasCtrl : Bool
  hasEnc : Bool
  hasDec : Bool
  deriving DecidableEq, Repr

def openCrit (st : CritOpened) (cs : CritStream) : Option CritOpened :=
  match cs with
  | CritStream.control => if st.hasCtrl then none else some { st with hasCtrl := true }
  | CritStream.qpackEnc => if st.hasEnc then none else some { st with hasEnc := true }
  | CritStream.qpackDec => if st.hasDec then none else some { st with hasDec := true }

def runCrit : CritOpened → List CritStream → Option CritOpened
  | st, [] => some st
  | st, c :: cs =>
    match openCrit st c with
    | none => none
    | some st' => runCrit st' cs

def critCount (st : CritOpened) : Nat :=
  (if st.hasCtrl then 1 else 0) + (if st.hasEnc then 1 else 0) + (if st.hasDec then 1 else 0)

def Statement : Prop :=
  ∀ (st st' : CritOpened) (cs : List CritStream),
    runCrit st cs = some st' →
    critCount st' = critCount st + cs.length ∧ cs.length <= 3

end Autoprize
