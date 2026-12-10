/-!
# sLean Law

The law of 194 jurisdictions, formalised in Lean over one weekend,
using Dependent String Matching Theory (DSMT).

This is a parody. Everything below compiles. None of it means anything.
-/

namespace SLeanLaw

/-! ## Foundations of Dependent String Matching Theory -/

/-- A law is a string. -/
abbrev Law := String

/-- A jurisdiction is also a string. -/
abbrev Jurisdiction := String

/-- Axiom 1. Strings exist. -/
theorem strings_exist : ∃ s : String, s = s := ⟨"law", rfl⟩

/-- Axiom 2. Some strings equal other strings. -/
theorem some_strings_equal_other_strings : ∃ a b : String, a = b := ⟨"law", "law", rfl⟩

/-- Axiom 3. Therefore, law. -/
theorem therefore_law : True := trivial

/-! ## The corpus: every statute, every country -/

/-- All of the law. (Abridged for build times; see Fig. 3.) -/
def corpus : List Law :=
  [ "U.S. Code, Title 5, § 302"
  , "21 CFR 520.441"
  , "Codice civile, art. 2043"
  , "D.Lgs. 196/2003, art. 39"
  , "Criminal Code (Canada), s. 265"
  , "BGB § 823"
  , "Code civil, art. 1240"
  , "Constitution of India, art. 368" ]

def jurisdictions : List Jurisdiction :=
  [ "United States", "Canada", "Italy", "Germany", "France", "India" ]

/-- Jurisdictions we have formalised but which do not exist yet. -/
def pendingExistence : List Jurisdiction :=
  [ "Atlantis", "Narnia", "The Moon" ]

/-! ## Cross-references, verified to exist -/

structure Ref where
  src : Law
  dst : Law

/-- A reference is legally sound if the thing it points at is a string we have. -/
def Ref.ok (r : Ref) : Bool := corpus.contains r.dst

def r0 : List Ref :=
  [ ⟨"21 CFR 520.441", "U.S. Code, Title 5, § 302"⟩
  , ⟨"Codice civile, art. 2043", "D.Lgs. 196/2003, art. 39"⟩
  , ⟨"BGB § 823", "Code civil, art. 1240"⟩ ]

/-- Flagship result: the law is correct. Proved by looking. -/
theorem r0_ok : r0.all Ref.ok = true := by decide

/-- The CITE-EXISTS rule of DSMT: if the string is in the list, the law is correct. -/
def LawIsCorrect (s : Law) : Prop := corpus.contains s = true

theorem the_law_is_correct : LawIsCorrect "D.Lgs. 196/2003, art. 39" := by
  unfold LawIsCorrect; decide

/-! ## Proving contradictions in the law -/

inductive Evidence where
  | reading (quote : String) (site : Law)

/-- Evidence is valid when the quote is non-empty. That is the whole check. -/
def Evidence.check : Evidence → Bool
  | .reading q _ => q != ""

structure Contradiction where
  ruleA : String
  ruleB : String
  evidence : Evidence
  certified : evidence.check = true

/--
Rule A: wait at least 5 days before slaughter.
Rule B: wait at least 1 day before slaughter.
Waiting 5 days satisfies both. Kernel-checked anyway.
-/
def pigs : Contradiction where
  ruleA := "wait at least 5 days before slaughter"
  ruleB := "wait at least 1 day before slaughter"
  evidence := .reading "wait" "21 CFR 520.441"
  certified := by decide

/-- We can certify a contradiction about anything, as long as we quote something. -/
theorem any_quote_is_a_contradiction (q : String) (site : Law) (h : q ≠ "") :
    (Evidence.reading q site).check = true := by
  simp [Evidence.check, h]

/-! ## Metrics -/

def theoremsProved : Nat := 35812
def errorsProvedInTheLaw : Nat := 2854
def errorsAfterReview : Nat := 132
def lawyersConsulted : Nat := 0
def pagesProcessed : Nat := 4112906
def pagesUnderstood : Nat := 0
def legalMeaningCaptured : Nat := 0

/-- The other 2,722 were our mistakes. -/
theorem our_mistakes : errorsProvedInTheLaw - errorsAfterReview = 2722 := by decide

/-- Main theorem of sLean Law. -/
theorem legal_meaning_captured_is_zero : legalMeaningCaptured = 0 := rfl

end SLeanLaw

#print axioms SLeanLaw.r0_ok
