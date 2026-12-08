namespace Autoprize

inductive HttpMethod where
  | mGet
  | mHead
  | mPost
  | mPut
  | mDelete
  | mConnect
  | mOptions
  | mTrace
  | mPatch
  deriving DecidableEq, Repr

def isSafe : HttpMethod → Bool
  | HttpMethod.mGet => true
  | HttpMethod.mHead => true
  | HttpMethod.mOptions => true
  | HttpMethod.mTrace => true
  | _ => false

def isIdempotent : HttpMethod → Bool
  | HttpMethod.mGet => true
  | HttpMethod.mHead => true
  | HttpMethod.mOptions => true
  | HttpMethod.mTrace => true
  | HttpMethod.mPut => true
  | HttpMethod.mDelete => true
  | _ => false

def isCacheable : HttpMethod → Bool
  | HttpMethod.mGet => true
  | HttpMethod.mHead => true
  | HttpMethod.mPost => true
  | _ => false

def Statement : Prop :=
  (∀ m : HttpMethod, isSafe m = true → isIdempotent m = true) ∧
  (∀ m : HttpMethod, isSafe m = true → isCacheable m = true → m = HttpMethod.mGet ∨ m = HttpMethod.mHead) ∧
  (isIdempotent HttpMethod.mPut = true ∧ isSafe HttpMethod.mPut = false) ∧
  (isIdempotent HttpMethod.mDelete = true ∧ isSafe HttpMethod.mDelete = false)

end Autoprize
