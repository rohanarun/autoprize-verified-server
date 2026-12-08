namespace Autoprize

structure SwrrNode where
  weight : Int
  curWeight : Int
  deriving DecidableEq, Repr

def sumStatic : List SwrrNode → Int
  | [] => 0
  | n :: ns => n.weight + sumStatic ns

def sumCurrent : List SwrrNode → Int
  | [] => 0
  | n :: ns => n.curWeight + sumCurrent ns

def addStaticWeights : List SwrrNode → List SwrrNode
  | [] => []
  | n :: ns => { n with curWeight := n.curWeight + n.weight } :: addStaticWeights ns

def subtractAt (idx : Nat) (delta : Int) : List SwrrNode → List SwrrNode
  | [] => []
  | n :: ns =>
    match idx with
    | 0 => { n with curWeight := n.curWeight - delta } :: ns
    | k + 1 => n :: subtractAt k delta ns

def swrrRound (pickIdx : Nat) (nodes : List SwrrNode) : List SwrrNode :=
  let total := sumStatic nodes
  let stepped := addStaticWeights nodes
  subtractAt pickIdx total stepped

def Statement : Prop :=
  ∀ (nodes : List SwrrNode) (pickIdx : Nat),
    pickIdx < nodes.length →
    sumCurrent nodes = 0 →
    sumCurrent (swrrRound pickIdx nodes) = 0

end Autoprize