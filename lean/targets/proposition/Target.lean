import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Tactic.NormNum

/-- `pre_k(lambda)`: the parts of the elementary symmetric partition, one product for every
`k`-element set of positions of `lambda`. `Multiset.powersetCard` counts positions, so repeated
parts retain their multiplicity. -/
def BallantineRegularImage.pre (k : ℕ) {n : ℕ} (l : Nat.Partition n) : Multiset ℕ :=
  (l.parts.powersetCard k).map Multiset.prod

/-- `ImP_k(n) = pre_k(P_k(n))`: the image set of partitions of `n` with at least `k` parts. -/
def BallantineRegularImage.imP (k n : ℕ) : Finset (Multiset ℕ) :=
  (Finset.univ.filter (fun l : Nat.Partition n => k ≤ l.parts.card)).image
    (BallantineRegularImage.pre k)

/-- A multiset of parts is `d`-regular when none of its parts is divisible by `d`. -/
def BallantineRegularImage.IsRegular (d : ℕ) (mu : Multiset ℕ) : Prop :=
  ∀ x ∈ mu, ¬d ∣ x

local instance ballantineRegularImageDecidable (d : ℕ) (mu : Multiset ℕ) :
    Decidable (BallantineRegularImage.IsRegular d mu) := by
  unfold BallantineRegularImage.IsRegular
  infer_instance

/-- The number `r_{d,k}(n)` of `d`-regular members of `ImP_k(n)`. -/
def BallantineRegularImage.r (d k n : ℕ) : ℕ :=
  ((BallantineRegularImage.imP k n).filter (BallantineRegularImage.IsRegular d)).card

/-- The printed table in Conjecture 16, transcribed column by column. Natural-number division
represents the printed floor values before the result is cast to an integer. -/
def BallantineRegularImage.table (d n : ℕ) : ℤ :=
  if d = 2 then
    if n % 2 = 0 then (((n + 2) / 4 : ℕ) : ℤ) else 0
  else if d = 3 then
    match n % 6 with
    | 0 => ((2 * (n / 6) : ℕ) : ℤ)
    | 1 => ((n / 6 : ℕ) : ℤ)
    | 2 => ((n / 6 + 1 : ℕ) : ℤ)
    | 3 => ((2 * (n / 6) + 1 : ℕ) : ℤ)
    | 4 => ((n / 6 + 1 : ℕ) : ℤ)
    | 5 => ((n / 6 + 1 : ℕ) : ℤ)
    | _ => 0
  else if d = 4 then
    match n % 4 with
    | 0 => ((n / 4 : ℕ) : ℤ)
    | 1 => ((n / 4 : ℕ) : ℤ)
    | 2 => ((n / 4 + 1 : ℕ) : ℤ)
    | 3 => ((n / 4 + 1 : ℕ) : ℤ)
    | _ => 0
  else if d = 5 then
    match n % 10 with
    | 0 => ((3 * (n / 10) : ℕ) : ℤ)
    | 1 => ((4 * (n / 10) : ℕ) : ℤ)
    | 2 => ((3 * (n / 10) : ℕ) : ℤ)
    | 3 => ((3 * (n / 10) + 1 : ℕ) : ℤ)
    | 4 => ((3 * (n / 10) + 1 : ℕ) : ℤ)
    | 5 => ((3 * (n / 10) + 2 : ℕ) : ℤ)
    | 6 => ((4 * (n / 10) + 2 : ℕ) : ℤ)
    | 7 => ((3 * (n / 10) + 2 : ℕ) : ℤ)
    | 8 => ((3 * (n / 10) + 2 : ℕ) : ℤ)
    | 9 => ((3 * (n / 10) + 3 : ℕ) : ℤ)
    | _ => 0
  else 0

/-- Conjecture 16, for every `n` and each of the four printed columns. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∀ d ∈ ({2, 3, 4, 5} : Finset ℕ),
    (BallantineRegularImage.r d 2 n : ℤ) - BallantineRegularImage.r d 3 n =
      BallantineRegularImage.table d n
