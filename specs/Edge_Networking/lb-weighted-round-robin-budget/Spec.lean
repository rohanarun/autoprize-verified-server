namespace Autoprize

structure Backend where
  effWeight : Int
  curWeight : Int
  deriving DecidableEq

def totalEff (bs : List Backend) : Int :=
  (bs.map Backend.effWeight).sum

def totalCur (bs : List Backend) : Int :=
  (bs.map Backend.curWeight).sum

def addWeights (bs : List Backend) : List Backend :=
  bs.map (fun b => { b with curWeight := b.curWeight + b.effWeight })

def subAt (total : Int) : Nat -> List Backend -> List Backend
  | _, [] => []
  | 0, b :: rest => { b with curWeight := b.curWeight - total } :: rest
  | i + 1, b :: rest => b :: subAt total i rest

def swrrStep (bs : List Backend) (pickIdx : Nat) : List Backend :=
  subAt (totalEff bs) pickIdx (addWeights bs)

def Statement : Prop :=
  ∀ (bs : List Backend) (pickIdx : Nat),
    pickIdx < bs.length ->
    totalCur bs = 0 ->
    totalCur (swrrStep bs pickIdx) = 0

end Autoprize
