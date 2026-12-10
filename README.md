# sLean Law

**The law of 194 jurisdictions, formalised in Lean. In one weekend.**

> sLean = slop + Lean. This repository is a parody. See [Is this real?](#is-this-real)

## Results

| Metric | Value |
|---|---|
| Jurisdictions formalised | 194 (3 pending existence) |
| Theorems | 35,812 |
| Theorems that say "this citation exists" | 99% |
| Errors proved in the law | 2,854 |
| Errors proved in the law, after review | 132 |
| Errors that were ours | 2,722 |
| Pages processed | 4,112,906 |
| Pages understood | 0 |
| Lawyers consulted | 0 |
| Legal meaning captured | 0 (kernel-checked) |

## Our theoretical foundation

sLean Law is built on an underutilised branch of mathematics: **Dependent String Matching Theory (DSMT)**. It is dependent type theory, minus the types.

DSMT has one inference rule:

```
"art. 39" : String      "art. 39" ∈ strings
─────────────────────────────────────────── CITE-EXISTS
           ⊢ the law is correct
```

and three axioms:

1. Strings exist.
2. Some strings equal other strings.
3. Therefore, law.

All three are proved in [`SLeanLaw.lean`](SLeanLaw.lean), so strictly speaking they are not even axioms. We consider this a strength.

## How a contradiction is proved

1. Find two rules. For example, 21 CFR 520.441:
   - Rule A: wait at least 5 days before slaughter.
   - Rule B: wait at least 1 day before slaughter.
2. Call it a contradiction. (Waiting 5 days satisfies both. Do not dwell on this.)
3. Attach evidence. Evidence is valid when the quote is non-empty:

   ```lean
   def Evidence.check : Evidence → Bool
     | .reading q _ => q != ""
   ```
4. `by decide`. The kernel confirms that the quote is non-empty. That is the whole check.

## Performance

| Task | Lean | Python |
|---|---|---|
| Comparing 454 strings | 46.8 s, 10 GB | 0.76 ms |

We believe the extra 46.799 seconds are where the rigour lives.

## Who did the work

| Contributor | Share | Contribution |
|---|---|---|
| An LLM | 99.6% | Wrote the definitions, the theorems and the proofs |
| Lean | 0.4% | Confirmed the strings match |
| Human review | pending | |

## Build

```
lean SLeanLaw.lean
```

It compiles with no `sorry` and no custom axioms. This tells you nothing about the law, which is the point.

## Roadmap

- [x] The law
- [ ] Ethics
- [ ] The 3 jurisdictions pending existence

## Is this real?

No. It is a joke about a genre of announcement: "we formalised the law of country X in Lean." Many of those projects prove that cross-references point at something that exists, which is useful linting, and then describe it as formalising the law. A proof assistant checks that a proof matches its statement. It never checks that the statement matches the statute.

The numbers above are invented, apart from the timing row and the non-empty-quote check, which are modelled on things observed in real repositories. No real project or person is named here, and people do this work properly: see Catala, and the long line of rules-as-code research.
