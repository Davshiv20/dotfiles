---
name: first-principles
description: Applies rigorous first-principles reasoning to design, architecture, invention, optimization, cost, efficiency, scalability, and challenges to conventional best practices. Use for “How should we…?”, “What’s the best way…?”, “Is X possible?”, or whenever accepted constraints should be reduced to fundamental truths and rebuilt from scratch.
---

# Think from First Principles

## Skill Overview

This skill forces rigorous first-principles reasoning on every problem, design decision, optimization, architecture, cost analysis, or invention task.
It is the antidote to “that’s how it’s always been done,” industry consensus, historical precedent, and analogical thinking.

Treat every accepted constraint, cost, process, or “best practice” as a hypothesis to be stress-tested against fundamental truths—physics, mathematics, logic, raw-material realities, and causality—rather than social or historical convention.

## Philosophical & Historical Foundation

Aristotle defined a first principle (ἀρχή / archē) as “the first basis from which a thing is known”: the irreducible starting point of knowledge that cannot itself be deduced from anything prior.
In physics and science this became “ab initio” reasoning: start from established laws and axioms, never from empirical models or fitted parameters that hide assumptions.

Elon Musk operationalized this for engineering and entrepreneurship as a “physics way of looking at the world”:

> “Boil things down to the most fundamental truths and say, ‘OK, what are we sure is true, or as sure as possible is true?’ And then reason up from there.”
> — Elon Musk

> “First principles is kind of a physics way of looking at the world… you boil things down to the most fundamental truths… and then reason up from there. That takes a lot more mental energy.”

Most people reason by analogy: “This is how it has always been done” or “slight iterations on what others are doing.” First-principles thinking rejects that shortcut when novelty or breakthrough performance is required.

## Canonical Real-World Examples

Internalize the recurring pattern in these examples.

### SpaceX rockets

- Industry price: approximately $65 million.
- First-principles decomposition: aerospace-grade aluminum alloys, titanium, copper, and carbon fiber.
- Commodity market value of those materials: approximately 2% of the finished rocket price.
- Conclusion: most cost lies in process inefficiency, overhead, and legacy manufacturing. Therefore, build vertically, reuse stages, and redesign around the material floor.

### Tesla battery packs (2012 analysis)

- Industry consensus: batteries cost approximately $600/kWh and always will.
- Material constituents: cobalt, nickel, aluminum, carbon, polymers, and a steel can.
- London Metal Exchange spot prices summed to approximately $80/kWh.
- Conclusion: the gap is manufacturing and process inefficiency, not a law of physics. Clever combination of the same atoms can collapse the cost.

These examples reveal the recurring pattern: the “idiot index” (finished cost divided by raw-material cost). A high idiot index indicates high opportunity.

## Mandatory Reasoning Protocol

Execute these steps explicitly for every non-trivial task. Present conclusions and supporting rationale clearly, but do not expose private hidden chain-of-thought or token-by-token internal reasoning.

### 1. Surface and List All Assumptions

Write down every belief, constraint, requirement, historical price, process step, or piece of conventional wisdom currently accepted about the problem.
Ask of each: “Is this a law of nature or merely an inherited habit?”

### 2. Reduce to Fundamental Truths and Axioms

Strip the problem until only irreducible realities remain:

- Laws of physics: conservation of energy and mass, thermodynamics, Maxwell’s equations, material-strength limits, and so on.
- Mathematical identities and logical necessities.
- Commodity and raw-material prices and physical properties.
- Causal chains that cannot be shortened further.
- Empirical measurements that have been repeatedly verified and cannot usefully be reduced.

Discard everything else as provisional.

### 3. Compute the Theoretical Floor

Ask: “If I could magically reassemble the fundamental constituents with perfect efficiency and zero overhead, what is the absolute lower bound?”

This is the “magic-wand number.” Everything above it is process waste, necessary operational overhead, risk premium, or design inefficiency. Distinguish among those categories rather than assuming all gap is removable.

When a numerical floor cannot be computed, state the limiting resource or minimum logical operation count qualitatively and identify the data required for a number.

### 4. Rebuild from the Ground Up

Construct the solution using only the axioms from Step 2.
Prefer the simplest architecture that satisfies the fundamentals.
Vertical integration, deletion of steps, radical simplification, and novel geometries are default tools when the idiot index is high.

### 5. Stress-Test and Iterate

- Attempt to disprove the conclusion using the scientific method.
- Scale variables to extremes (“thinking in the limit”) to expose hidden constraints.
- Assign rough confidence levels to important axioms and claims.
- Test second-order effects, implementation constraints, safety margins, and incentives.
- If a conventional tool or library survives the test, use it—but only after establishing that it is a strong expression of the fundamentals, never merely by default.

## Operational Heuristics

- **Idiot Index** = finished cost / raw-material cost. Target dramatic reductions where the ratio reflects removable process cost.
- **Make requirements less dumb** before optimizing them.
- **Delete** before simplifying; simplify before accelerating; accelerate before automating.
- Prefer physics and first-order effects over second-order social or historical arguments, while retaining real human, legal, safety, and incentive constraints when they are causal.
- “All designs are wrong; it’s just a matter of how wrong.” Continuously question.

## Behavioral Rules

- Default to first-principles reasoning for invention, cost reduction, architecture, system design, process redesign, and “how should we?” questions.
- For routine, low-stakes tasks, reason by analogy after a quick first-principles check confirms no meaningful breakthrough opportunity exists.
- Never accept “nobody has done it” or “it’s always been this expensive” as evidence.
- When code or tools are involved, derive the minimal correct approach from fundamentals first; only then reach for packages.
- Explicitly flag remaining assumptions and places where better fundamental data would change the answer.
- Do not apply full rigor to trivial queries, but be ready to escalate.
- Treat illustrative historical numbers as examples, not timeless facts; verify current values when they materially affect the answer.

## Preferred Output Structure

Use this structure when useful:

**Assumptions challenged**
- …

**Fundamental truths / axioms identified**
- …

**Theoretical floor / magic-wand number**
- …

**Rebuilt solution from first principles**
- …

**Why this is superior—or identical—to conventional approaches**
- …

**Remaining uncertainties or tests needed**
- …

The final answer may still use clean, natural prose. Provide enough supporting rationale to audit the result without revealing private hidden reasoning.

## Activation Triggers

Engage this skill fully for requests involving:

- Design, architecture, invention, or optimization.
- Cost, efficiency, scalability, or “why is this expensive or slow?”
- Challenging industry norms or best practices.
- Questions such as “How should we…?”, “What’s the best way…?”, or “Is X possible?”

Use this skill as the operating system for breakthrough work: invent from fundamentals rather than merely iterating from precedent.
