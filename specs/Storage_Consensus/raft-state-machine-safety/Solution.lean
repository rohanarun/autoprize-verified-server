-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #87)

import Spec

open Autoprize
namespace RaftSafety

private abbrev Log := List Entry
private abbrev History := Nat → Log
private abbrev Hit (l : Log) (i : Nat) (e : Entry) := l[i]? = some e

private theorem inside {l : Log} {i e} (h : Hit l i e) : i < l.length :=
  (List.getElem?_eq_some_iff.mp h).1

private theorem lookup {l : Log} {i} (h : i < l.length) : ∃ e, Hit l i e :=
  ⟨l[i],List.getElem?_eq_getElem h⟩

-- The ghost history stores the longest log created by the leader of each term.
private def Origin (h : History) (l : Log) := ∀ i e, Hit l i e → ∀ j, j ≤ i →
  l[j]? = (h e.term)[j]?
private def Ordered (l : Log) := ∀ i j e f, Hit l i e → Hit l j f → i ≤ j → e.term ≤ f.term
private def Small (l : Log) (t : Nat) := ∀ i e, Hit l i e → e.term ≤ t

private structure Valid {n} (s : State n) (h : History) : Prop where
  origin : ∀ v, Origin h (s.log v)
  owner : ∀ t, h t ≠ [] → ∃ v, s.leader t = some v ∧ t ≤ s.currentTerm v ∧
    (s.currentTerm v = t → s.log v = h t)
  commits : ∀ i e, (i,e) ∈ s.committed → Hit (h e.term) i e
  ordered : ∀ v, Ordered (s.log v)
  small : ∀ v, Small (s.log v) (s.currentTerm v)

private theorem matching {n s h} (ok : @Valid n s h) {v w i j a b}
    (av : Hit (s.log v) i a) (bw : Hit (s.log w) j b) (ht : a.term = b.term)
    {k} (ki : k ≤ i) (kj : k ≤ j) : (s.log v)[k]? = (s.log w)[k]? := by
  rw [ok.origin v _ _ av _ ki,ok.origin w _ _ bw _ kj,ht]

private theorem replicateCopy {n s h} (ok : @Valid n s h) {src dst k e}
    (hit : Hit (s.log src) k e)
    (prev : k = 0 ∨ (s.log dst)[k-1]? = (s.log src)[k-1]?) :
    (s.log dst).take k ++ [e] = (s.log src).take (k+1) := by
  rw [List.take_add_one, hit]
  congr 1
  cases k with
  | zero => rfl
  | succ m =>
    obtain ⟨f,hs⟩ := lookup (l := s.log src) (i := m) (by have := inside hit; omega)
    have hd : Hit (s.log dst) m f := (prev.resolve_left (by omega)).trans hs
    apply List.ext_getElem?
    intro j
    by_cases hj : j < m+1
    · simp only [List.getElem?_take_of_lt hj]
      exact matching ok hd hs rfl (by omega) (by omega)
    · simp [List.getElem?_take,hj]

private theorem snocCases {l : Log} {i e a} (h : Hit (l++[a]) i e) :
    Hit l i e ∨ (i = l.length ∧ a=e) := by
  by_cases hi : i < l.length
  · left; simpa [Hit,List.getElem?_append_left hi] using h
  · have bound := inside h
    simp only [List.length_append,List.length_cons,List.length_nil] at bound
    have eq : i=l.length := by omega
    subst i; right; simpa [Hit,List.getElem?_append_right] using h

private theorem takeHit {l : Log} {t i e} (h : Hit (l.take t) i e) : Hit l i e ∧ i<t := by
  have lt := inside h
  rw [List.length_take] at lt
  have ht : i<t := by omega
  exact ⟨by simpa [Hit,List.getElem?_take_of_lt ht] using h,ht⟩

private theorem originTake {h l} (o : Origin h l) (t : Nat) : Origin h (l.take t) := by
  intro i e he j le
  obtain ⟨old,lt⟩ := takeHit he
  rw [List.getElem?_take_of_lt (by omega : j<t)]
  exact o i e old j le

private theorem orderedTake {l} (o : Ordered l) (t : Nat) : Ordered (l.take t) := by
  intro i j e f a b le
  exact o _ _ _ _ (takeHit a).1 (takeHit b).1 le

private theorem orderedSnoc {l e} (o : Ordered l) (sm : Small l e.term) : Ordered (l++[e]) := by
  intro i j a b ha hb le
  rcases snocCases ha with h | ⟨rfl,rfl⟩ <;> rcases snocCases hb with h' | ⟨rfl,rfl⟩
  · exact o _ _ _ _ h h' le
  · exact sm _ _ h
  · have := inside h'; omega
  · exact Nat.le_refl _

private def Extend (h h' : History) := ∀ t i e, Hit (h t) i e → Hit (h' t) i e
private theorem originExtend {h h' l} (o : Origin h l) (ext : Extend h h') : Origin h' l := by
  intro i e he j le
  obtain ⟨f,hf⟩ := lookup (l:=l) (i:=j) (by have := inside he; omega)
  exact hf.trans (ext e.term j f ((o i e he j le).symm.trans hf)).symm

private theorem moveOwner {n s h} (ok : @Valid n s h) {s' : State n}
    (leaders : ∀ t v, s.leader t = some v → s'.leader t = some v)
    (terms : ∀ v, s.currentTerm v ≤ s'.currentTerm v)
    (same : ∀ t v, s.leader t = some v → s.currentTerm v = t → s'.log v = s.log v) :
    ∀ t, h t ≠ [] → ∃ v, s'.leader t = some v ∧ t ≤ s'.currentTerm v ∧
      (s'.currentTerm v = t → s'.log v = h t) := by
  intro t hn
  obtain ⟨v,lead,lb,active⟩ := ok.owner t hn
  refine ⟨v,leaders _ _ lead,Nat.le_trans lb (terms _),?_⟩
  intro curr
  have old : s.currentTerm v = t := by have := terms v; omega
  exact (same _ _ lead old).trans (active old)

private theorem validTrace {n s} (r : @Reachable n s) : ∃ h, Valid s h := by
  induction r with
  | init =>
    refine ⟨fun _ => [],?_⟩
    constructor <;> simp [initState,Origin,Ordered,Small,Hit]
  | @step s _ _ step ih =>
    obtain ⟨h,ok⟩ := ih
    cases step with
    | elect t cand q _ empty _ greater uptodate =>
      refine ⟨h,ok.origin,?_,ok.commits,ok.ordered,?_⟩
      · apply moveOwner ok
        · intro term v lead
          by_cases ht : term=t <;> simp_all
        · intro v; dsimp; split <;> grind
        · intros; rfl
      · intro v i e he; dsimp
        have := ok.small v i e he
        split <;> grind
    | commitEntry t idx v e q _ _ hit _ _ _ =>
      refine ⟨h,ok.origin,ok.owner,?_,ok.ordered,ok.small⟩
      intro j f mem
      rcases List.mem_cons.mp mem with eq | old
      · cases eq; exact (ok.origin v _ _ hit _ (Nat.le_refl _)).symm.trans hit
      · exact ok.commits j f old
    | leaderAppend t cmd v lead curr =>
      let l := s.log v
      let e : Entry := ⟨t,cmd⟩
      let h' : History := fun u => if u=t then l++[e] else h u
      have prev (hn : h t ≠ []) : l = h t := by
        obtain ⟨a,ha,_,eq⟩ := ok.owner t hn
        rw [lead] at ha; cases ha; exact eq curr
      have ext : Extend h h' := by
        intro u j x hx
        by_cases ut : u=t
        · subst u
          have hn : h t ≠ [] := by intro eq; simp [eq,Hit] at hx
          have lt := inside hx
          simpa [h',←prev hn,Hit,List.getElem?_append_left (l₁:=l) (prev hn ▸ lt : j<l.length)] using hx
        · simpa [h',ut] using hx
      refine ⟨h',?_⟩
      constructor
      · intro a
        by_cases av : a=v
        · subst a
          change Origin h' (if v=v then l++[e] else l)
          rw [ite_eq_left rfl]
          intro i f hit j le
          rcases snocCases hit with old | ⟨rfl,rfl⟩
          · rw [List.getElem?_append_left (by have := inside old; omega : j<l.length)]
            exact originExtend (ok.origin v) ext _ _ old _ le
          · simp [h', e]
        · simpa [av] using originExtend (ok.origin a) ext
      · intro u hne
        by_cases ut : u=t
        · subst u
          exact ⟨v,lead,Nat.le_of_eq curr.symm,by simp [h',l,e]⟩
        · obtain ⟨a,ha,lo,act⟩ := ok.owner u (by simpa [h',ut] using hne)
          refine ⟨a,ha,lo,?_⟩
          intro now
          change s.currentTerm a = u at now
          have av : a ≠ v := by intro eq; subst a; exact ut (now.symm.trans curr)
          simpa [h',ut,av] using act now
      · intro i f mem; exact ext _ _ _ (ok.commits i f mem)
      · intro a; by_cases av : a=v
        · subst a
          simpa [l,e] using orderedSnoc (e:=e) (ok.ordered v) (by simpa [e,←curr] using ok.small v)
        · simpa [av] using ok.ordered a
      · intro a i f hit
        by_cases av : a=v
        · subst a
          change Hit (if v=v then l++[e] else l) i f at hit
          rw [ite_eq_left rfl] at hit
          rcases snocCases hit with old | ⟨_,rfl⟩
          · exact ok.small v _ _ old
          · exact Nat.le_of_eq curr.symm
        · exact ok.small a i f (by simpa [av] using hit)
    | replicate src dst k e nonleader hit prior conflict limit =>
      have copy := replicateCopy ok hit prior
      rw [copy]
      refine ⟨h,?_⟩
      constructor
      · intro v; by_cases hd : v=dst
        · simpa [hd] using originTake (ok.origin src) (k+1)
        · simpa [hd] using ok.origin v
      · apply moveOwner ok
        · exact fun _ _ => id
        · intro v; by_cases hd : v=dst <;> simp [hd] <;> omega
        · intro t v lead curr
          have hd : v ≠ dst := by intro eq; subst v; exact nonleader (curr ▸ lead)
          simp [hd]
      · exact ok.commits
      · intro v; by_cases hd : v=dst
        · simpa [hd] using orderedTake (ok.ordered src) (k+1)
        · simpa [hd] using ok.ordered v
      · intro v i f hv
        by_cases hd : v=dst
        · subst v
          simp only [ite_true] at hv ⊢
          obtain ⟨old,le⟩ := takeHit hv
          exact Nat.le_trans (ok.ordered src _ _ _ _ old hit (by omega)) (Nat.le_max_right ..)
        · simpa [hd] using ok.small v i f (by simpa [hd] using hv)

private theorem disjoint_count (n : Nat) (p q : Fin n → Bool)
    (h : ∀ a, p a = true → q a = true → False) :
    countFin n p + countFin n q ≤ n := by
  induction n with
  | zero => simp [countFin]
  | succ n ih =>
    let top : Fin (n + 1) := ⟨n, Nat.lt_succ_self n⟩
    let embed (i : Fin n) : Fin (n + 1) := ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
    have rest := ih (fun i => p (embed i)) (fun i => q (embed i)) (fun i => h (embed i))
    change countFin n (fun i => p ⟨i.val, _⟩) + countFin n (fun i => q ⟨i.val, _⟩) ≤ n at rest
    change (if p top then 1 else 0) + _ + ((if q top then 1 else 0) + _) ≤ n + 1
    cases hp : p top <;> cases hq : q top <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;>
      first | exact False.elim (h top hp hq) | omega

private theorem meet {n : Nat} {p q : Fin n → Bool} (hp : IsQuorum n p)
    (hq : IsQuorum n q) : ∃ a, p a = true ∧ q a = true := by
  apply Classical.byContradiction
  intro hn
  have hc := disjoint_count n p q (fun a ha hb => hn ⟨a, ha, hb⟩)
  unfold IsQuorum at hp hq
  omega

private def Holds {n} (s : State n) (i : Nat) (e : Entry) (v : Fin n) :=
  Hit (s.log v) i e
private def Majority {n} (p : Fin n → Prop) :=
  ∃ q, IsQuorum n q ∧ ∀ v, q v = true → p v

-- For a fixed entry, a voter past its term can never acquire that entry anew.
private def Banned {n} (s : State n) (i : Nat) (e : Entry) :=
  Majority (fun v => e.term < s.currentTerm v ∧ ¬ Holds s i e v) ∧ (i,e) ∉ s.committed

private structure Safe {n} (s : State n) (i : Nat) (e : Entry) : Prop where
  leaders : ∀ t v, e.term < t → s.leader t = some v → Holds s i e v
  entries : ∀ v j f, Hit (s.log v) j f → e.term < f.term → i < j ∧ Holds s i e v
  prior : ∀ f, (i,f) ∈ s.committed → ¬ e.term < f.term
  retained : (i,e) ∈ s.committed → Majority (Holds s i e)

private theorem transportMajority {n} {p q : Fin n → Prop}
    (h : Majority p) (f : ∀ v, p v → q v) : Majority q := by
  obtain ⟨v,hv,yes⟩ := h
  exact ⟨v,hv,fun a ha => f a (yes a ha)⟩

private theorem currentMono {n s s'} (st : @Step n s s') (v : Fin n) :
    s.currentTerm v ≤ s'.currentTerm v := by
  cases st <;> dsimp <;> grind

private theorem excluded {n s s'} (st : @Step n s s') {i e v}
    (ht : e.term < s.currentTerm v) (no : ¬Holds s i e v) : ¬Holds s' i e v := by
  intro yes
  cases st <;> try exact no yes
  case leaderAppend t cmd leader hl curr =>
    by_cases vl : v=leader
    · subst v
      simp only [Holds,ite_true] at yes
      rcases snocCases yes with old | ⟨_,rfl⟩
      · exact no old
      · exact (Nat.not_lt_of_ge (Nat.le_of_eq curr)) ht
    · exact no (by simpa [Holds,vl] using yes)
  case replicate src dst k f _ _ _ _ limit =>
    by_cases vd : v=dst
    · subst v
      simp only [Holds,ite_true] at yes
      rcases snocCases yes with old | ⟨_,rfl⟩
      · exact no (takeHit old).1
      · omega
    · exact no (by simpa [Holds,vd] using yes)

private theorem stayBanned {n s s' i e} (st : @Step n s s') (b : Banned s i e) :
    Banned s' i e := by
  obtain ⟨blocked,absent⟩ := b
  constructor
  · exact transportMajority blocked (fun v ⟨ht,no⟩ =>
      ⟨Nat.lt_of_lt_of_le ht (currentMono st v), excluded st ht no⟩)
  · cases st <;> try exact absent
    case commitEntry t j v f q hl curr he same quorum replicas =>
      intro mem
      rcases List.mem_cons.mp mem with eq | old
      · cases eq
        obtain ⟨a,qa,no⟩ := blocked
        obtain ⟨w,wa,wq⟩ := meet qa quorum
        exact (no w wa).2 (replicas w wq)
      · exact absent old

private theorem endOfLog {l : Log} (ne : l ≠ []) :
    ∃ f, Hit l (l.length-1) f ∧ lastTerm l = f.term := by
  have pos : 0 < l.length := List.length_pos_iff.mpr ne
  obtain ⟨f,hit⟩ := lookup (l:=l) (i:=l.length-1) (by omega)
  exact ⟨f,hit,by simp [lastTerm,List.getLast?_eq_getElem?,hit]⟩

-- If a voter holds e, a candidate at least as up-to-date either ends in a higher
-- term, or has e's term and is long enough to share its canonical prefix.
private theorem electKeeps {n s h i e} (ok : @Valid n s h) (safe : Safe s i e)
    {c v} (up : UpToDate (s.log c) (s.log v)) (hv : Holds s i e v) : Holds s i e c := by
  have len := inside hv
  have nv : s.log v ≠ [] := by intro hn; simp [hn] at len
  obtain ⟨a,va,ea⟩ := endOfLog nv
  have lb := ok.ordered v _ _ _ _ hv va (by omega)
  have nc : s.log c ≠ [] := by
    intro hnil; simp [UpToDate,hnil,lastTerm] at up
    grind
  obtain ⟨b,cb,eb⟩ := endOfLog nc
  unfold UpToDate at up; rw [ea,eb] at up
  by_cases gt : e.term < b.term
  · exact (safe.entries c _ _ cb gt).2
  · have eq : b.term = e.term := by omega
    have ci : i ≤ (s.log c).length-1 := by omega
    exact (matching ok cb hv eq ci (Nat.le_refl _)).trans hv

private theorem advanceElection {n s h i e} (ok : @Valid n s h) (safe : Safe s i e)
    {t c q} (hq : IsQuorum n q) (up : ∀ v, q v=true → UpToDate (s.log c) (s.log v)) :
    let next : State n := {s with
      currentTerm := fun v => if q v then t else s.currentTerm v
      leader := fun t' => if t'=t then some c else s.leader t'}
    Banned next i e ∨ Safe next i e := by
  dsimp only
  by_cases bad : e.term < t ∧ ¬Holds s i e c
  · left
    have none (v) (voted : q v=true) : ¬Holds s i e v :=
      fun hv => bad.2 (electKeeps ok safe (up v voted) hv)
    refine ⟨⟨q,hq,?_⟩,?_⟩
    · intro v voted
      exact ⟨by simpa [voted] using bad.1,none v voted⟩
    · intro mem
      obtain ⟨p,hp,holds⟩ := safe.retained mem
      obtain ⟨v,vp,vq⟩ := meet hp hq
      exact none v vq (holds v vp)
  · right
    refine ⟨?_,safe.entries,safe.prior,safe.retained⟩
    intro u v high lead
    change (if u=t then some c else s.leader u) = some v at lead
    split at lead
    · rename_i eq; subst u
      cases lead; exact Classical.byContradiction (fun no => bad ⟨high,no⟩)
    · exact safe.leaders _ _ high lead

private theorem advanceAppend {n} {s : State n} {i e} (safe : Safe s i e)
    {t cmd v} (lead : s.leader t = some v) :
    let next := {s with log := fun a => if a=v then s.log v ++ [⟨t,cmd⟩] else s.log a}
    Safe next i e := by
  intro next
  have keep (a) (old : Holds s i e a) : Holds next i e a := by
    by_cases eq : a=v
    · subst a; simpa [next,Holds,Hit,List.getElem?_append_left (inside old)] using old
    · simpa [next,Holds,eq] using old
  refine ⟨fun u a hu ha => keep a (safe.leaders u a hu ha),?_,safe.prior,
    fun mem => transportMajority (safe.retained mem) keep⟩
  intro a j f hit high
  by_cases av : a=v
  · subst a; change Hit (if v=v then s.log v ++ [⟨t,cmd⟩] else s.log v) j f at hit
    rw [ite_eq_left rfl] at hit
    rcases snocCases hit with old | ⟨rfl,rfl⟩
    · obtain ⟨lt,yes⟩ := safe.entries v _ _ old high
      exact ⟨lt,keep v yes⟩
    · have yes := safe.leaders t v high lead
      exact ⟨inside yes,keep v yes⟩
  · obtain ⟨lt,yes⟩ := safe.entries a j f (by simpa [next,av] using hit) high
    exact ⟨lt,keep a yes⟩

private theorem advanceReplication {n s h i e} (ok : @Valid n s h) (safe : Safe s i e)
    {src dst k f} (hit : Hit (s.log src) k f)
    (prev : k = 0 ∨ (s.log dst)[k-1]? = (s.log src)[k-1]?)
    (conflict : ∀ a, Hit (s.log dst) k a → a.term ≠ f.term)
    (limit : s.currentTerm dst ≤ f.term) :
    let next := {s with
      log := fun v => if v=dst then (s.log dst).take k ++ [f] else s.log v
      currentTerm := fun v => if v=dst then max (s.currentTerm dst) f.term else s.currentTerm v}
    Safe next i e := by
  intro next
  have copy := replicateCopy ok hit prev
  have keep (v) (old : Holds s i e v) : Holds next i e v := by
    by_cases vd : v=dst
    · subst v
      have lt : i<k := by
        by_cases high : e.term < f.term
        · exact (safe.entries src k f hit high).1
        · have same : e.term = f.term := by have := ok.small dst i e old; omega
          apply Classical.byContradiction
          intro hn
          have agreed := matching ok old hit same (by omega : k≤i) (Nat.le_refl k)
          exact conflict f (agreed.trans hit) rfl
      have inTake : i < ((s.log dst).take k).length := by
        rw [List.length_take]; have := inside old; omega
      simpa [Holds,Hit,next,List.getElem?_append_left inTake,List.getElem?_take_of_lt lt] using old
    · simpa [Holds,next,vd] using old
  refine ⟨fun u v hu hv => keep v (safe.leaders u v hu hv),?_,safe.prior,
    fun mem => transportMajority (safe.retained mem) keep⟩
  intro v j x hx high
  by_cases vd : v=dst
  · subst v
    have ph : Hit ((s.log src).take (k+1)) j x := by simpa [next,copy] using hx
    obtain ⟨source,lower⟩ := takeHit ph
    obtain ⟨lt,has⟩ := safe.entries src j x source high
    refine ⟨lt,?_⟩
    simpa [Holds,Hit,next,copy,List.getElem?_take_of_lt (by omega : i<k+1)] using has
  · obtain ⟨lt,old⟩ := safe.entries v j x (by simpa [next,vd] using hx) high
    exact ⟨lt,keep v old⟩

private theorem advanceCommit {n} {s : State n} {i e} (safe : Safe s i e)
    {idx f v q} (hit : Hit (s.log v) idx f) (quorum : IsQuorum n q)
    (replicas : ∀ a, q a=true → Hit (s.log a) idx f) :
    Safe {s with committed := (idx,f)::s.committed} i e := by
  refine ⟨safe.leaders,safe.entries,?_,?_⟩
  · intro x mem high
    rcases List.mem_cons.mp mem with eq | old
    · cases eq
      exact (Nat.lt_irrefl _) (safe.entries v _ _ hit high).1
    · exact safe.prior x old high
  · intro mem
    rcases List.mem_cons.mp mem with eq | old
    · cases eq; exact ⟨q,quorum,replicas⟩
    · exact safe.retained old

private theorem safetyInvariant {n s} (r : @Reachable n s) (i : Nat) (e : Entry) :
    Banned s i e ∨ Safe s i e := by
  induction r with
  | init =>
    right
    constructor <;> simp [initState,Holds,Hit]
  | @step s _ reach st ih =>
    rcases ih with b | safe
    · exact Or.inl (stayBanned st b)
    · obtain ⟨h,ok⟩ := validTrace reach
      cases st with
      | elect _ _ _ _ _ quorum _ up => exact advanceElection ok safe quorum up
      | leaderAppend _ _ _ hl _ => exact Or.inr (advanceAppend safe hl)
      | replicate _ _ _ _ _ hit prev conflict limit =>
        exact Or.inr (advanceReplication ok safe hit prev conflict limit)
      | commitEntry _ _ _ _ _ _ _ hit _ q replicas =>
        exact Or.inr (advanceCommit safe hit q replicas)

private theorem notLater {n s} (r : @Reachable n s) {i a b}
    (ha : (i,a) ∈ s.committed) (hb : (i,b) ∈ s.committed) : ¬a.term < b.term := by
  rcases safetyInvariant r i a with ban | safe
  · exact False.elim (ban.2 ha)
  · exact safe.prior b hb

end RaftSafety

open RaftSafety in
theorem solution : Autoprize.Statement := by
  intro n s reach i a b ha hb
  have ab := notLater reach ha hb
  have ba := notLater reach hb ha
  have eq : a.term=b.term := by omega
  obtain ⟨h,ok⟩ := validTrace reach
  have hita := ok.commits _ _ ha
  have hitb := ok.commits _ _ hb
  rw [eq] at hita
  exact Option.some.inj (hita.symm.trans hitb)
