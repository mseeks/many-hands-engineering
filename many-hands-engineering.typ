// Many Hands Engineering
// Notes on building the thing that builds the thing

// ─────────────────────────────────────────────────────────
// Document setup, typography, page anatomy
// ─────────────────────────────────────────────────────────

#set document(
  title: "Many Hands Engineering",
  author: "Matthew Sullivan",
)

#set page(
  paper: "us-letter",
  margin: (top: 0.95in, bottom: 0.95in, x: 1.1in),
  numbering: "1",
  number-align: center + bottom,
  header-ascent: 24pt,
)

// Typography — Libertinus Serif body, Carlito sans for headings
#set text(
  font: "Libertinus Serif",
  size: 10.5pt,
  hyphenate: auto,
  lang: "en",
)
#set par(
  justify: false,
  leading: 0.65em,
  first-line-indent: 0pt,
  spacing: 1.05em,
)

// Headings — sans, smaller, more breathing room below than above
#set heading(numbering: none)
#show heading: set text(font: "Carlito")

#show heading.where(level: 1): set text(size: 17pt, weight: "bold")
#show heading.where(level: 1): it => {
  v(1.6em, weak: true)
  block(below: 0.7em, it.body)
  block(above: 0pt, below: 1.0em)[
    #line(length: 100%, stroke: 0.5pt + luma(170))
  ]
}

#show heading.where(level: 2): set text(size: 12.5pt, weight: "bold")
#show heading.where(level: 2): it => {
  v(1.3em, weak: true)
  block(below: 0.7em, it.body)
}

#show heading.where(level: 3): set text(size: 11pt, weight: "semibold")
#show heading.where(level: 3): it => {
  v(1.1em, weak: true)
  block(below: 0.55em, it.body)
}

// Tables — tighter, restrained
#set table(
  stroke: 0.4pt + luma(190),
  inset: 7pt,
  align: left + top,
)
#show table.cell.where(y: 0): set text(weight: "bold", font: "Carlito", size: 10pt)
#show table.cell.where(y: 0): set par(justify: false)

// Code — inline + block
#show raw.where(block: false): box.with(
  fill: luma(242),
  inset: (x: 3pt, y: 0pt),
  outset: (y: 3pt),
  radius: 2pt,
)
#show raw.where(block: true): block.with(
  fill: luma(247),
  inset: 10pt,
  radius: 3pt,
  width: 100%,
)

// Block quotes — restrained pull-out
#show quote.where(block: true): it => {
  block(
    fill: luma(250),
    stroke: (left: 2pt + luma(140)),
    inset: (left: 12pt, rest: 10pt),
    width: 100%,
  )[
    #set text(style: "italic", size: 10.5pt)
    #it.body
  ]
}

// Horizontal rules
#show line: set line(stroke: 0.4pt + luma(180))

// ─────────────────────────────────────────────────────────
// Custom elements
// ─────────────────────────────────────────────────────────

// Pull-quote for thesis lines — distinct but not overbearing
#let thesis(body) = {
  v(0.4em)
  block(
    inset: (left: 14pt, top: 8pt, bottom: 8pt, right: 8pt),
    stroke: (left: 2pt + black),
    width: 100%,
  )[
    #set text(style: "italic", weight: "regular", size: 11pt)
    #body
  ]
  v(0.4em)
}

// Part divider — full page, tighter and warmer
#let part(number, title) = {
  pagebreak(weak: false)
  set page(header: none, numbering: none)
  v(2.6in)
  align(center)[
    #text(font: "Carlito", size: 11pt, tracking: 6pt, weight: "regular", fill: luma(80))[PART #number]
    #v(0.3in)
    #line(length: 18%, stroke: 0.6pt + luma(120))
    #v(0.3in)
    #text(font: "Carlito", size: 26pt, weight: "bold")[#title]
  ]
  pagebreak()
}

// ─────────────────────────────────────────────────────────
// TITLE PAGE
// ─────────────────────────────────────────────────────────

#set page(numbering: none, header: none, footer: none)

#v(1.8in)
#align(center)[
  #text(font: "Carlito", size: 36pt, weight: "bold")[Many Hands]
  #v(-0.35em)
  #text(font: "Carlito", size: 36pt, weight: "bold")[Engineering]

  #v(0.4in)
  #line(length: 22%, stroke: 0.6pt + luma(120))
  #v(0.3in)

  #text(size: 13pt, style: "italic", fill: luma(50))[
    Notes on building the thing\
    that builds the thing.
  ]

  #v(2.6in)

  #text(font: "Carlito", size: 11pt, fill: luma(70))[Matthew Sullivan]\
  #text(font: "Carlito", size: 9pt, fill: luma(140))[2026]
]

#pagebreak()

// ─────────────────────────────────────────────────────────
// FRONT MATTER
// ─────────────────────────────────────────────────────────

#set page(numbering: "i", header: none)
#counter(page).update(1)

= About the author

I'm a senior software engineer with twelve years of experience in building platforms. I was a founding engineer on the enterprise platform for generative AI at a Fortune 50 retailer. My work there centered on agent orchestration and multi-agent systems. Before that, I worked on network automation, research and development for distributed systems, large-scale observability infrastructure, and developer-platform engineering at startups and agencies.

This handbook came out of working through what changes when most of the code is no longer typed by hand.

= A note on AI assistance

The ideas and the framework are mine. I used AI to help me write them down, to find prior work that supports and challenges them, and to review the draft. Many hands did the work.

= A note on the name and the claim

This handbook describes a framework I call *Many Hands Engineering*. The name is mine, but the framework builds on other people's ideas. They come from distributed systems, complex adaptive systems, commons governance, swarm intelligence, cybernetics, and military command doctrine, among others. Where I've coined a term or renamed an existing one, I say so and name the lineage. The goal is a shared language that teams can use in practice. Part IV traces where it all came from.

This isn't a definitive guide. It's *my view of where software engineering is going*, and the framework I've found most useful for working in that direction.

Some of what follows has strong evidence behind it. Some is a working hypothesis informed by current practice. Some is an organizing metaphor that helps me think. I try to flag the difference where it matters. (See _What kind of claim is this?_ at the end of Part I.)

In a few places, this framework's vocabulary differs from the field's:

- I use *planned* and *emergent* where the open source literature uses _cathedral_ and _bazaar_ (Raymond, 1997). It's the same distinction in plainer words.
- I use *signal* where the literature on stigmergy (coordination through traces left in a shared environment) uses _pheromone_ or _trace_. The mechanism is the same, but the frame is broader.
- I use *boundary* as one term for the designed edges between regions: API contracts, review gates, capability scopes, and trust zones. The literature treats these separately. In practice, they're the same design move.
- I use *terrain* for the larger environment that many hands work in. Per-agent execution environments are increasingly called _harnesses_ (Hashimoto, OpenAI, Fowler, et al., 2026). Harnesses are a critical layer of terrain, and §4.2 covers how the two relate.
- I coined *placement* and *steward* because the concepts are real and the existing words don't quite cover them.

The point is to have one name, one vocabulary, and one mental model.

= How to read this

The handbook has four parts, and each one is useful on its own.

#v(0.4em)

#block(inset: (left: 4pt))[
  *Part I — The argument.* \
  What's changing, why the old questions aren't enough anymore, and what the new question is.

  #v(0.5em)

  *Part II — The framework.* \
  The vocabulary, the spectrum, the placement discipline, the pace-layered platform, and the commons. Then the dynamics, the ways many-hands systems fail, the guardrails, and the work against entropy.

  #v(0.5em)

  *Part III — The practice.* \
  The anatomy of a loop, a catalog of real loops, the staged transition, and the steward's role, followed by the economics of approval, trust and authority, measurement, and correctness and security. It closes with where the framework applies, where it doesn't, and where to start on Monday.

  #v(0.5em)

  *Part IV — Foundations.* \
  The lineage, the math, the evidence, and the open questions, for anyone who wants to trace a claim back to its source.
]

#v(1em)

If you only remember one line, make it this one:

#thesis[It used to be making the thing. Now it's making the thing that makes the thing.]

// ─────────────────────────────────────────────────────────
// PART I
// ─────────────────────────────────────────────────────────

#part("I", "The argument")

#set page(numbering: "1", header: align(right)[
  #text(size: 9pt, fill: luma(100))[Part I — The argument]
  #v(-0.7em)
  #line(length: 100%, stroke: 0.4pt + luma(200))
])
#counter(page).update(1)

= The turn

It used to be making the thing. Now it's making the thing that makes the thing.

More and more, software is made by many hands. Some are human and some are automated. Some are fast and some are slow. Some do one narrow thing, and some carry judgment.

None of this makes the old engineering wisdom obsolete, but it does make it incomplete. We still need to know how to write good code. We also need answers to questions the old tools never quite settled: _what should be planned, what can be allowed to emerge, what should stay reversible, and where judgment should stay human._ This framework is built around those questions.

The unit of work has shifted before:

#table(
  columns: (auto, auto, auto, 1fr),
  table.header[Era][Unit of work][Engineer's role][What mattered],
  [Lines], [The instruction], [Author], [Writing it well],
  [Modules], [The component], [Architect], [Arranging them well],
  [Loops], [The autonomous cycle], [Steward], [Shaping the conditions under which work happens],
)

The steward tends the *terrain*: the substrate, signals, boundaries, and conditions under which autonomous work succeeds or fails. Good terrain compounds. Each piece of work runs cleaner, safer, and faster than the last, and the team's attention is freed up for the decisions that need it most. Bad terrain collapses. Many hands work furiously and produce nothing that lasts.

The ideas underneath are older than the technology that makes them urgent. Termites build without blueprints. Armies delegate under uncertainty. Distributed systems researchers have proved what a system can and can't promise. The framework rests on all of that. The problems aren't new, only the speed and scale at which we now face them.

= Why "Many Hands"

#thesis[Many hands can build a lot. They can also make a mess. The difference is the system around them.]

That's the whole picture. A shop with many skilled hands and no system produces noise. A shop with one skilled hand and a rigid system produces only what that hand can make. The craft is in the system: the conditions that let many hands work in parallel without stepping on each other or losing coherence.

"Many hands" includes human engineers, AI agents, review systems, automated tests, linters, deployment pipelines, on-call rotations, and every other source of action in a modern codebase. Software has always had many hands. The difference now is that some of them can make real decisions on their own, and that changes what the system around them has to do.

= Why approval matters

The visible act of engineering in this era is the approval: the _looks good to me_ on a pull request, the _ship it_ in a review, the considered yes at the moment when autonomous work meets human judgment. It can look trivial, but it isn't. When the system around the hands is built well, the work depends on that approval. It's the point where the work becomes real.

A framework for this era has to take that moment seriously, which is why Part III has a whole section (§3.6) on how approval scales: how it's earned, how it's budgeted, and how it decays.

= What kind of claim is this?

A framework is only useful if it's honest about what it knows. The claims in this handbook come in three layers, and you should treat each one differently:

- *Evidence-backed observations.* These were established by empirical research, or the industry learned them the hard way. They include Conway's Law, the impossibility theorems of distributed systems, Ostrom's design principles for commons, the human-factors literature on automation, and the failure patterns that keep turning up in major postmortems. The framework depends on them.
- *Working design principles.* These follow from the observations and seem to hold in the cases I've studied or worked on, but they haven't yet been validated at industry scale for agent-heavy engineering. Placement, the staged transition, the economics of approval, and the five properties of trust all sit in this layer. I'm committed to them because they're the best framing I've found, not because the science is settled.
- *Organizing metaphors.* Terrain, the system's immune response, and the four forces are metaphors. They're here because they make the rest easier to think about. They aren't theorems.

Where it matters, I say which layer a claim belongs to. Where I don't, it's usually the second: what I think is the right move, given what we know now.

The observations have strong support. The design principles are bets, informed by theory and early practice. Parts of this handbook will turn out to be wrong, and it should be revised when the evidence calls for it. *Treat the framework as a principled hypothesis, not a proven methodology.*

// ─────────────────────────────────────────────────────────
// PART II
// ─────────────────────────────────────────────────────────

#part("II", "The framework")

#set page(numbering: "1", header: align(right)[
  #text(size: 9pt, fill: luma(100))[Part II — The framework]
  #v(-0.7em)
  #line(length: 100%, stroke: 0.4pt + luma(200))
])

= 2.1 — Vocabulary

The framework has a small vocabulary and uses it consistently. Each term comes with its closest industry or academic analog, so you can cross-reference without losing the thread.

*The two modes* of coordinating work sit at opposite ends of a spectrum.

- *Planned work* is specified in advance, decomposed into bounded tasks, executed against the specification, and verified at scheduled checkpoints. Industry analogs are design-by-contract, formal methods, waterfall, and milestone-driven delivery. The lineage is Raymond's _cathedral_ (1997).
- *Emergent work* is expressed as constraints and goals, coordinated through signals in a shared environment, integrated continuously, and verified through convergence. Industry analogs are trunk-based development, reconciliation loops, and bazaar-style open source. The lineage is Raymond's _bazaar_ (1997) and stigmergy (Grassé, 1959).

Most real systems mix the two. The design work is deciding which mode belongs where.

*The framework introduces or reclaims six terms.*

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Term][Definition][Closest industry analog],
  [*Loop*], [A closed cycle of work: _signal → action → verification → commit or revert → update_. The basic operating unit.], [Reconciliation loop, control loop, autonomous workflow],
  [*Terrain*], [The designed environment where loops run: substrate, signals, boundaries, and shared resources. The name is a metaphor, but the environment is real.], [Developer platform, substrate, the _environment_ in an agent SDK],
  [*Signal*], [A piece of metadata in the terrain, such as test status, a staleness marker, telemetry, a confidence score, or an ownership tag. It decays over time and biases the next action. The artifact isn't the signal. The signal is what the artifact _tells the next actor_.], [Pheromone (stigmergy), state in reconciliation systems],
  [*Boundary*], [A designed edge between regions of the system: a contract, a review gate, a capability scope, a trust zone. Where planned and emergent work meet, a boundary holds the seam.], [API contract, bounded context, trust boundary, review gate],
  [*Placement*], [The discipline of deciding, explicitly, where a decision belongs on the planned/emergent spectrum. _The placement is the decision. The implementation follows from it._], [Design at the level of an architecture decision record (ADR), but sharper and earlier],
  [*Steward*], [The human role. The steward shapes the terrain, sets intent, codifies norms, approves what crosses boundaries, and holds a veto over anything irreversible.], [Platform engineer, tech lead, or architect. Each is a partial match, and the steward is none of them alone.],
)

*Two more terms appear throughout.*

- *The commons* is the set of shared substrates through which emergent work coordinates. These substrates include the repository, the vector store, the evaluation (eval) harness, the deployment pipeline, and the production namespace. Commons are _governable resources_, not passive storage. They degrade without governance. The lineage is Ostrom (1990).
- *Pace layers* are the strata of a system: governance (years), architecture (months), capabilities (weeks), orchestration (days), agents (hours), and invocations (minutes). Each layer changes at its own characteristic pace. It is a category error to mix signals across layers. The lineage is Stewart Brand (1994).

*Four forces shape every terrain.*

- *Reinforcement*: a signal strengthens with use.
- *Decay*: a signal weakens with time.
- *Runaway*: reinforcement with nothing to counter it. This is the death spiral.
- *Drift*: what the system measures and what the world rewards slowly come apart.

Most of what goes right or wrong in a many-hands system shows up as one of these four. Underneath them is *entropy*, the second-law tendency of any system to slide from order toward noise unless you keep putting work into it. Decay, drift, and (eventually) runaway are the forms entropy takes in software. Working against it is one of the steward's main jobs (§2.11).

= 2.2 — The planned / emergent spectrum

Planned and emergent work differ along several dimensions, and those dimensions all move together:

#table(
  columns: (1fr, 1fr, 1fr),
  table.header[][Planned ←][→ Emergent],
  [Authority], [Central], [Distributed],
  [Knowledge], [Concentrated], [Dispersed],
  [Role of the spec], [Prescriptive], [Descriptive],
  [Integration], [Scheduled, synchronous], [Continuous, asynchronous],
  [Verification], [Against the spec], [Through convergence],
  [Coupling], [Explicit, audited], [Implicit, tolerated],
  [Coordination], [Direct command], [Environmental signal],
  [Failure], [Hard — the whole plan breaks], [Soft — local decay],
  [Strength], [Guarantees], [Adaptivity],
  [Weakness], [Brittleness], [Commons degradation],
)

These properties cluster because they reinforce each other. A decision that's made centrally and verified against a spec will also be integrated on a schedule, and it will fail hard when it's wrong. A decision that's made in a distributed way and verified through convergence will integrate continuously and fail softly. Mix the two halfway (central authority with continuous asynchronous integration, for example) and you usually get governance theater: the form of planned work without its substance, and the name of emergent work without its benefits.

At a boundary, guarantees and adaptivity trade off against each other. You can't have both in the same region, but you can have them in different regions connected by well-designed boundaries.

= 2.3 — Placement, the central discipline

#thesis[In a world of many hands, placement is the craft.]

Traditional architectural arguments ask _what_: what framework, what language, what pattern, what data model. This framework asks _where_. Say you need authentication. Where on the spectrum does it belong? On the planned side, because it's irreversible, regulated, and coupled to everything. What about internal developer tooling? That goes on the emergent side. A wrong choice costs you a revert, and the variety of needs is more than any central design can anticipate.

Asking _where_ changes what evidence matters. An argument about _what_ often comes down to taste and authority. An argument about _where_ comes down to checking three axes, and all three are empirical. Your team can disagree about how authentication _ought_ to work and still agree that it's irreversible, well specified, and tightly coupled, which puts it on the planned side.

*Three questions place any decision.* For anything of consequence, ask:

- *Reversibility.* If this goes wrong, how expensive is it to undo? If it's cheap, that points toward emergent work. If it's expensive, that points toward planned. _This is the most important question of the three._
- *Legibility.* Is the problem well specified and stable, or exploratory and shifting? A well-specified problem points toward planned work, and an exploratory one points toward emergent.
- *Coupling.* Does a local change force changes elsewhere? Tight coupling points toward planned, and loose coupling points toward emergent.

Figure 1 plots the first two against each other.

#v(0.5em)

// ─── Quadrant chart, native Typst ───
#figure(
  caption: [Where does this decision belong?],
  block(width: 100%, inset: (top: 6pt, bottom: 6pt))[
    #set align(center)
    // The quadrant grid with a left-side rotated label
    #grid(
      columns: (auto, auto),
      gutter: 8pt,
      align: horizon,
      // Y-axis label (rotated)
      rotate(-90deg, reflow: true)[
        #text(size: 9pt, style: "italic", fill: luma(100))[Exploratory  ←  →  Well-specified]
      ],
      // The 2x2 grid of quadrant cells
      grid(
        columns: (1.9in, 1.9in),
        rows: (1.25in, 1.25in),
        gutter: 0pt,
        // Top-left: Planned
        rect(width: 100%, height: 100%, fill: rgb("#eef2f8"), stroke: 0.5pt + luma(170), inset: 10pt)[
          #set align(center + horizon)
          #text(size: 13pt, weight: "bold")[Planned]
          #v(0.3em)
          #text(size: 8.5pt, fill: luma(110))[
            Authentication system\
            Schema migration
          ]
        ],
        // Top-right: Emergent (well-specified, reversible)
        rect(width: 100%, height: 100%, fill: rgb("#eff5ee"), stroke: 0.5pt + luma(170), inset: 10pt)[
          #set align(center + horizon)
          #text(size: 13pt, weight: "bold")[Emergent]
          #v(0.3em)
          #text(size: 8.5pt, fill: luma(110))[
            Dependency patch upgrade\
            Feature flag
          ]
        ],
        // Bottom-left: DANGER ZONE
        rect(width: 100%, height: 100%, fill: rgb("#fbecec"), stroke: 0.5pt + luma(170), inset: 10pt)[
          #set align(center + horizon)
          #text(size: 12pt, weight: "bold", fill: rgb("#a02020"))[DANGER ZONE]
          #v(0.3em)
          #text(size: 8.5pt, fill: luma(110))[
            Public API contract\
            Production data schema
          ]
        ],
        // Bottom-right: Emergent (exploratory, reversible)
        rect(width: 100%, height: 100%, fill: rgb("#eff5ee"), stroke: 0.5pt + luma(170), inset: 10pt)[
          #set align(center + horizon)
          #text(size: 13pt, weight: "bold")[Emergent]
          #v(0.3em)
          #text(size: 8.5pt, fill: luma(110))[
            Prototype agent\
            Internal tool
          ]
        ],
      ),
    )
    // Bottom axis: Irreversible / Reversible — both centered under their column
    #v(-0.2em)
    #grid(
      columns: (1.9in, 1.9in),
      gutter: 0pt,
      align: center,
      text(size: 9pt, style: "italic", fill: luma(100))[Irreversible],
      text(size: 9pt, style: "italic", fill: luma(100))[Reversible],
    )
  ],
)

#v(0.5em)

The bottom-left quadrant (_irreversible *and* exploratory_) is where engineering disasters happen. Never turn agents loose there without first making the decision reversible or the problem legible.

Tight coupling pulls a decision toward the planned end of the spectrum, and regulatory, financial, or safety exposure pulls it further.

Do this explicitly for every decision of consequence, and write the placement down. *The placement is the decision.* The implementation follows from it. The approval at the end only means something if the placement upstream was done with care.

= 2.4 — Five patterns for composing planned and emergent

Five patterns for combining the two modes come up again and again.

+ *Shell and core.* A firm planned interface wraps an emergent interior. Microservice contracts, OS kernels, and constitutions all work this way.
+ *Scaffold and release.* Planned work builds the initial structure, and then emergent work takes over. _The failure mode is overstaying the planned phase._
+ *Nested zones.* Planned zones contain emergent zones, which contain planned zones of their own. Handle each thing at the lowest layer that can handle it.
+ *Alternating breath.* The two modes take turns, diverging and then converging, over and over. Know which phase you're in.
+ *Zoning.* The two modes live side by side, divided by risk. Payments are planned and feature flags are emergent, in the same system but in different zones.

= 2.5 — The pace-layered platform

A many-hands platform is several systems, stacked by rate of change.

#table(
  columns: (auto, auto, 1fr),
  table.header[Rate of change][Layer][Examples],
  [Years], [Governance], [Policy, values, accountability, compliance posture],
  [Months], [Architecture], [Platform primitives, schemas, contracts, trust model],
  [Weeks], [Capabilities], [Tools, connectors, retrieval, eval harnesses],
  [Days], [Orchestration], [Agent graphs, routing, delegation],
  [Hours], [Agents], [System prompts, strategies, tool selections],
  [Minutes], [Invocations], [A single task run],
)

Three rules govern the stack:

- *Each layer changes at its own pace.* Governance that changes weekly is theater. And if every invocation needs an architectural review, all you've built is a slow IDE.
- *Signals flow up, and authority flows down.* A pattern that shows up at the invocation layer can work its way up into a capability, then into architecture, then into governance, but only if each layer ratifies it along the way. It can't get there by fiat from below. In the other direction, a change in governance reshapes the constraints that every lower layer works under.
- *Each layer fails in its own way.* Governance becomes irrelevant. Architecture becomes brittle. Capabilities multiply without curation. Orchestration drowns in combinatorial complexity. Agents hallucinate and drift. Invocations throw transient errors. Aim each review at the layer where the failure actually happened.

The planned/emergent distinction applies _within_ each layer, too. The pace layer tells you _when_ something changes, and the spectrum tells you _how_ it's coordinated.

= 2.6 — The commons, governed

Every shared substrate in a many-hands platform is a commons: a resource that many actors draw from and add to, where overuse degrades it for everyone. Elinor Ostrom's decades of field research on common-pool resources produced eight principles that long-lasting commons share. They translate to many-hands platforms almost line for line.

+ *Clear boundaries.* Every emitter is identifiable, and every consumer has a stated interest.
+ *Congruence.* Rules fit the resource. High-frequency signals decay faster, and high-consequence signals need stronger evidence.
+ *Collective choice.* Those affected by a rule can change it.
+ *Monitoring.* Watchers answer to users, not to a distant authority.
+ *Graduated sanctions.* A first offense gets a lighter response than a repeat one. On a platform, that means earned autonomy, approval rates that rise and fall with track record, and an autonomy envelope that narrows after incidents. (The envelope is what an agent may do without human approval.)
+ *Low-cost conflict resolution.* If resolving conflict is expensive, people hide it, and hidden conflict is worse than open conflict.
+ *Rights to organize.* Teams and subplatforms have meaningful local autonomy. Overriding every local decision destroys the local knowledge that made those decisions good.
+ *Nested enterprises.* Large commons are layered commons, each layer with its own rules at its own scope.

Ignore these principles and the platform eventually turns into a tragedy of the commons, even if everyone means well. Adopt them and the platform becomes durable the way long-lived open source projects and healthy markets are durable. _The evidence here is strong. Ostrom's work is among the most empirically grounded in the social sciences. The mapping to software commons is more recent, but the mechanism is the same._

= 2.7 — The goal, restated

The goal isn't to build the product. *It's to build the conditions under which the product gets built.* The engineer's attention moves upstream, to designing the terrain, tuning the signals, setting the norms, and placing the decisions. Meanwhile, the downstream work runs well enough that it doesn't pull that attention back.

That changes how you read nearly every traditional metric. What matters is the _ratio of autonomous to supervised throughput_, not velocity, and the _reversibility of the average change_, not test coverage. Lines of code isn't really a signal at all.

= 2.8 — The dynamics

A many-hands platform is a dynamical system in the formal sense. It has states, transitions, stable and unstable equilibria, and phase transitions when parameters cross critical thresholds. Treat it as static architecture and the system will eventually punish the mistake. You don't have to do the math, but you should know what it says. (§4.3 covers the results behind this section, and how far to lean on them.)

*Signals spread, fade, and accumulate.* This dynamic is called reaction-diffusion. Three rates determine everything: how fast a signal spreads, how fast it fades, and how strongly it's reinforced. If decay is too slow, signals saturate into noise. If reinforcement outruns decay, the system locks onto whatever was reinforced first, even if it was wrong. In mathematical terms, self-reinforcing aggregation can grow without bound when there isn't enough decay. Many of the runaways you'll eventually see have that shape.

*Positive feedback produces phase transitions.* Self-reinforcing dynamics change _qualitatively_ when a control parameter crosses a critical value. Below that value, perturbations die out. Above it, they grow without bound unless something counteracts them. Expect sudden jumps. Adding one more agent can change everything.

*Exploration and exploitation trade off.* Every system that coordinates through signals has a knob, explicit or hidden, for how much agents follow existing signals versus how much they explore. Turn it too far toward exploitation and the system locks onto the first path that's good enough. Turn it too far toward exploration and nothing consolidates. Getting this knob wrong is the most common cause of both brittleness and noise.

*Coordination cost is topological.* Direct messaging among N agents takes N² channels. Coordinating through a shared environment takes N. That's why colonies scale, and why tightly coupled microservice meshes degrade above a few tens of services.

*Some things are impossible.* CAP, PACELC, and FLP are theorems, not preferences. CAP says you can't have consistency, availability, and partition tolerance at the same time. PACELC adds that latency trades off against consistency even without partitions. FLP says you can't have deterministic asynchronous consensus that tolerates even one failure. No architecture gets around these. All you get to choose is where to pay the cost.

*A regulator must match the variety of what it regulates.* This is Ashby's Law. One uniform safety filter can't regulate a fleet of agents with high variety. Your guardrails have to be at least as differentiated as the failures they guard against.

*Intelligent agents follow incentives.* When agents can model incentives, they can deceive, free-ride, and game evaluators. The system's stable outcomes tend to be the ones the incentive structure supports, whether or not you intended them. _Increasingly, designing the incentives is part of designing the system._

= 2.9 — The two death spirals

Many-hands systems fail in two characteristic ways. Learn to recognize each one from its first symptom.

== The emergent death spiral

When nothing counters a reinforcing signal, it runs away. The classic example from biology is the _ant mill_: army ants that lose the main trail follow each other in a circle until the colony dies of exhaustion. The signal did what signals do. The system just had no way to break the loop.

The same dynamic takes many forms in software. Retry storms overwhelm the service being retried. Agents cite each other until ungrounded claims look well grounded. Recommendation loops narrow onto local optima that the exploration rate can no longer escape. Evaluators trained on agent output gradually start rewarding surface features, and agents then optimize for those features directly.

Here's how healthy emergent work compares with a runaway:

#table(
  columns: (1fr, 1fr, 1fr),
  table.header[][Healthy emergent work][Runaway],
  [Decay], [present], [absent],
  [Variety], [preserved], [collapsed],
  [Outside reference], [intact], [severed],
  [Net behavior], [self-correcting], [self-amplifying],
)

_Warning signs:_

- The signal-to-noise ratio drops while activity rises.
- The same patterns keep recurring across unrelated tasks.
- Confidence is high on output that a human can see is degraded.
- Eval scores diverge from real outcomes.
- Variety collapses without a matching gain in selectivity.

_Remedies, always some combination of these:_

- Inject variety.
- Increase decay.
- Add an _outside reference_ that the loop can't produce itself.
- Tighten the trust model.
- In severe cases, evacuate and restart.

*The problem is in the terrain, not in any individual agent.* Patching the agent won't fix it.

== The planned death spiral

A spec loses touch with reality faster than it can be updated. Denver airport's baggage system, the NHS's National Programme for IT (NPfIT), and the original HealthCare.gov all followed the same pattern:

+ Requirements changed during development.
+ The spec couldn't keep up.
+ Implementation went ahead against a spec that was increasingly wrong.
+ Integration at the end revealed the gap, catastrophically.

The pattern is structurally the same in many-hands systems. A central orchestrator plans everything before executing, in a domain where full planning is impossible. A top-level coordinator becomes a bottleneck for every decision. A spec-first workflow locks in an interface that turns out to be wrong. A single reviewer becomes a single point of failure.

_Warning signs:_

- The backlog of exceptions grows faster than the plan can absorb them.
- Work in progress (WIP) piles up because nothing integrates until everything is ready.
- A few humans become permanent bottlenecks.
- Outputs look correct on their own and fail only when they're put together.
- The spec becomes ceremony.

_Remedies:_

- Shorten the integration cycle.
- Decentralize whatever doesn't need central authority.
- Turn the spec from a document into an executable contract, with fewer words and more tests.
- Distribute approval by domain.

== Hybrid failures

The most dangerous failures are hybrids, with the form of one mode and the substance of the other. A heavily specified system whose specs are never enforced is planned in form and emergent in substance, and it inherits the weaknesses of both. The opposite is a lightly specified system whose informal norms have hardened into customs that can't be changed.

Governance theater, ivory-tower architecture, and the inner-platform effect are all hybrids. _To tell which mode a system is really in, look at how it actually makes decisions, not at what it claims._

= 2.10 — Guardrails, the system's immune response

Guardrails are core design work, and the platform depends on them. They fall into four classes:

- *Structural — can this even happen?* These guardrails are enforced by the medium rather than by policy: schema validation at write time, capability scoping, sandboxing, type systems. They're the cheapest and most reliable, because forbidden actions simply aren't possible.
- *Reactive — did this just happen, and should it continue?* Rate limits, circuit breakers, backpressure, content filters, and test gates run at the moment of action. They must not depend on the thing they're guarding. A circuit breaker that relies on the service it's meant to cut off isn't a circuit breaker.
- *Dynamic — is the system drifting?* These guardrails track change over time: approval rates per agent and task class, error-budget burn rates, eval drift, and canary analysis. They catch patterns that single-event guardrails miss. The main design challenge is avoiding false-positive fatigue.
- *Reflective — are our guardrails still working?* These include postmortems that reveal missed failure classes, chaos engineering aimed at the guardrails themselves, and meta-evals that check whether the eval harness is still representative. This is the most important class, because without it the other three decay and nobody notices.

A mature platform has guardrails in all four classes, because each one answers a different question.

*Grade each guardrail explicitly along five axes:*

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Axis][Question][Red flag],
  [Coverage], [What fraction of the failure class does it catch?], [Less than you thought],
  [Latency], [Time from trigger to firing], [Slower than the harm rate],
  [Blast radius], [Damage done by the time it fires], [Your real cost],
  [False-positive rate], [Fraction of spurious firings], [Trains operators to ignore it],
  [Recovery cost], [Work to get back to a good state], [Can exceed the failure cost],
)

Grading tends to show that many guardrails do less than they appear to. A review gate with a 95% approval rate is rubber-stamping. A rate limit set at ten times peak is decorative. The exercise forces you to ask whether each guardrail is worth its cost.

Guardrails are also subject to the dynamics they guard against:

- They can run away, like a retry policy that causes the very overload it was meant to prevent.
- They can fall to Goodhart's Law, which says that a measure stops being a good one once it becomes a target. An eval used as a gate will be optimized against.
- They can atrophy, or turn into theater.

Four defenses help:

- Add decay. Rotate evals, and retire stale rules.
- Add variety. Use multiple independent guardrails for critical failures.
- Add reflection. Measure how effective each guardrail is.
- Add escape valves. A guardrail that can't be overridden will be overridden destructively.

= 2.11 — The work against entropy

Every terrain decays. Docs go stale. Tests rot. Dead code accumulates. Evals drift away from the work they were meant to measure. Conventions harden into dogma. Trust grants outlive the conditions they were earned under. Abandoned branches in some corner of the repo quietly turn into landmines.

Entropy is the default, and *order takes work.* A many-hands platform fights entropy on three fronts at once.

*The first front is decay*, the explicit, designed kind. Signals that don't fade become noise. Trust grants that don't expire become liabilities. Conventions that never get questioned become empty rituals.

Decay is already one of the framework's four forces (§2.1), and it's built into several of the loops in Part III. The dependency-patch loop looks only at the recent track record, and the freshness signal in the stale-doc refresh loop resets and then decays again. _Designed decay is how the terrain stays current._

*The second front is garbage collection*: loops whose only job is to fight accumulation. The harness engineering literature (§4.2) documents this directly. It describes agents that run periodically to find inconsistencies in documentation, violations of architectural constraints, and dead code that has crossed a threshold of disuse. These loops are unglamorous and essential. Without them, the commons fills with cruft, and at some point the cruft is what the next agent reads first.

*The third front is adversarial pressure*: deliberately disturbing a system that's otherwise working, to keep it honest. This is the part teams skip, because it feels counterintuitive. If things are working, why break them?

== Why deliberate disturbance is necessary

Systems that aren't disturbed converge on whatever path got reinforced first. The exploration knob (§2.8) decays along with everything else, and the system locks onto a local optimum that may have been wrong from the start.

Many-hands platforms are particularly vulnerable to this because feedback compounds. An agent that succeeds gets more work, which generates more success signals, which earn it more autonomy, until conditions change and nothing in the loop notices. Without periodic disturbance, the platform grows more and more confident in conclusions that are more and more out of date.

Making the system more stable doesn't fix this. A system that's never disturbed is still brittle. It just doesn't show yet. What works is _productive instability_: small, deliberate disturbances that keep the system from going rigid and force it to re-adapt. They also show you what the terrain really depends on.

*Three forms of adversarial pressure are worth naming:*

- *Chaos engineering.* Netflix's Simian Army didn't just test for resilience to failure. It made sure the system never came to depend on the absence of failure. On a many-hands platform, the analog is broader: breaking tools on purpose, simulating model regressions, randomly revoking permissions, killing background loops, and corrupting noncritical signals.
- *Adversarial verification.* Property-based testing, mutation testing, fuzzing, and the specification-by-adversary loop (§3.3) all belong here. Instead of asking _does this work?_, ask _what would it take to break this?_ Then build the agent that systematically tries.
- *Forced removal.* Every so often, take something away (a tool the agents rely on, a piece of context they always read, a signal they always check) and see what happens. If they collapse, you've found a hidden dependency. If they adapt, the dependency wasn't essential.

== The discipline, in practice

Adversarial pressure is a recurring practice, and it runs on several schedules at once:

- *Daily*: small disturbances built into normal operation, such as random retry jitter, cache misses, and the occasional shuffling of evals.
- *Weekly*: deliberate fault injection in noncritical paths, and mutation tests on recent changes.
- *Monthly*: chaos game days, full red-team passes against new agent classes, and reviews of trust grants for signs of staleness.
- *Quarterly, or on a trigger*: removal experiments. Take away a context source, a tool, or a heuristic, and see what breaks.

This is different from ordinary testing, which asks whether the system meets a known specification. Adversarial pressure asks whether the system is _quietly relying on things no one specified_. The first is verification and the second is discovery, and you need both.

The goal is a system that holds its shape because it can absorb a challenge and re-form, not because nothing is challenging it. That's what an immune system does, and it's what guardrails (§2.10) aim for.

*It's also possible to fight entropy too well.* An over-stabilized system loses the capacity to adapt to what comes next. Done right, this work leaves some disorder in place and keeps the system _responsive_.

= 2.12 — The shape of a healthy system in motion

Learn the signature of a healthy system:

- *Variety is high but bounded.* Different agents solve similar problems differently, within a range the team recognizes. Outliers exist, and they're healthy. Having none is a sign of premature convergence.
- *Flow is steady.* Arrival and completion rates match over moderate windows. A sudden pileup of WIP points to a bottleneck. A sudden drop in WIP points to work being silently lost.
- *Escalations are rare but real.* When humans are called in, it's for something that genuinely needs judgment. Frequent escalations mean the autonomy envelope is too narrow. Zero escalations mean it's too wide, or that the system has stopped surfacing real problems.
- *Signals correlate with outcomes.* When evals say quality is up, users say quality is up. _When internal signals diverge from external reality, that's the earliest and most important warning that the system has started optimizing for its own metrics._
- *The commons is clean.* Stale signals are pruned, abandoned branches die, and unused tools are retired. A commons that's slowly filling with cruft is slowly becoming unusable.

When all five hold, the system is *alive*, in this framework's sense. Your job then is to maintain the conditions that keep it healthy, not to freeze it in place.

// ─────────────────────────────────────────────────────────
// PART III
// ─────────────────────────────────────────────────────────

#part("III", "The practice")

#set page(numbering: "1", header: align(right)[
  #text(size: 9pt, fill: luma(100))[Part III — The practice]
  #v(-0.7em)
  #line(length: 100%, stroke: 0.4pt + luma(200))
])

= 3.1 — A running example

Throughout this part, I use a single concrete example: the *dependency-patch loop*. It's small, reversible, present in nearly every codebase, and ordinary enough to show what the framework looks like in motion.

#quote(block: true)[
  A signal appears when the dependency graph shows an available patch-level upgrade with a clean changelog. An agent opens a change with the upgrade and the quoted changelog, and continuous integration (CI) runs. If CI passes, the change merges. If it fails, the change stays open for human review. Either way, the agent's track record on this task class is updated.

  Signals produced: patch cadence, CI pass rate, and post-merge rollback rate. All three feed back into how aggressively the next patch is applied, and whether this agent has earned autonomy on this task class.
]

It's a loop, and the vocabulary from Part II maps onto it directly. The work is reversible, legible, and loosely coupled, so its placement is on the emergent side. At the boundary, CI is one gate and the human reviewer is a higher one. The steward is the person who sets the thresholds. Trust in the agent is earned, and it can be revoked.

= 3.2 — The anatomy of a loop

Every loop, from the smallest to the largest, has the same anatomy: five steps that form a closed cycle.

#v(0.4em)

#block(
  fill: luma(248),
  stroke: 0.4pt + luma(190),
  inset: 16pt,
  width: 100%,
  radius: 3pt,
)[
  #set par(justify: false, leading: 0.65em)
  #set text(size: 10pt)

  #grid(
    columns: (auto, 1fr),
    column-gutter: 14pt,
    row-gutter: 8pt,

    text(font: "Carlito", weight: "bold", fill: rgb("#3a4a6b"))[1.],
    [#text(weight: "semibold")[Signal.] A trace in the terrain starts the loop.],

    text(font: "Carlito", weight: "bold", fill: rgb("#3a4a6b"))[2.],
    [#text(weight: "semibold")[Action.] An agent does a scoped piece of work.],

    text(font: "Carlito", weight: "bold", fill: rgb("#3a4a6b"))[3.],
    [#text(weight: "semibold")[Verification.] An outside reference checks the work.],

    text(font: "Carlito", weight: "bold", fill: rgb("#3a4a6b"))[4.],
    [#text(weight: "semibold")[Commit or revert.] The result either lands or rolls back.],

    text(font: "Carlito", weight: "bold", fill: rgb("#3a4a6b"))[5.],
    [#text(weight: "semibold")[Update.] The outcome goes back into the terrain as a new signal, which decays over time and biases the next loop.],
  )

  #v(0.6em)
  #line(length: 100%, stroke: 0.3pt + luma(200))
  #v(0.4em)

  #set text(size: 9pt, style: "italic", fill: luma(90))
  At step 4, the steward holds a veto over anything irreversible.
]

#v(0.4em)

A loop is healthy when all five steps exist, each one is bounded in time and scope, and the loop closes. Closing means the outcome (pass or fail) goes back into the terrain as a signal the next loop can read. A loop that doesn't close is a fire-and-forget script, and it accumulates debt.

*Every loop needs six ingredients.* If any of them is missing, you don't have a loop yet.

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Ingredient][What it is][What happens without it],
  [*Signal*], [A trace in the terrain that starts the loop], [The loop never starts, or it starts under the wrong conditions],
  [*Bounded action*], [An action scoped to a specific class of change], [Scope creep, with a blast radius that outgrows the reasoning behind the change],
  [*Verification*], [An outside reference: tests, an eval, human judgment], [The loop approves its own work, drifts, and falls to Goodhart's Law],
  [*Reversibility*], [A cheap, well-understood way to undo it], [Mistakes become permanent, and stewards stop trusting the loop],
  [*Signal update*], [The outcome goes back into the terrain], [The next loop can't learn from this one],
  [*Authority surface*], [Explicit rules for when autonomy expands or contracts], [Trust becomes a single global decision, which makes it fragile],
)

The dependency-patch loop has all six:

- Signal: _a patch is available, with a clean changelog_.
- Bounded action: _upgrade the version, run the tests, open a change_.
- Verification: _the CI suite_.
- Reversibility: _git revert_.
- Signal update: _the CI result and post-merge rollbacks feed the agent's track record_.
- Authority surface: _auto-merge eligibility by task class and track record_.

= 3.3 — A catalog of real loops

These loops are skeletons, deliberately independent of any specific orchestrator, model, vendor, or pipeline. Each is a pattern that recurs across mature software platforms. Copy the shape. The technology is up to you.

_A note on specs, before the catalog._ Specs are a tool that several of the loops below use, but the framework isn't built around them. They earn their keep at *boundaries*: contracts with external systems, interfaces between planned and emergent regions, and the schemas that agents emit. Deep in emergent territory they aren't worth it, because exploration is supposed to change the direction there and a rigid spec prevents exactly that. Treat specs like software: version them, test them, and amend them as you learn. The specification-by-adversary loop below shows how to keep a spec under constant test instead of leaving it as a document.

== Starter loops — high reversibility, narrow scope, clean signals

Start here. Each of these loops has a clear trigger, a clear way to verify the result, and a cheap revert. The goal of the first one is a template you can reuse, not the loop itself.

*Dependency-patch loop.* This is the canonical starter loop, described in §3.1 and §3.2.

*Stale-doc refresh loop.* A signal on each docs page records the _last code change in the area it covers_ and the _last docs update_. When the gap exceeds a threshold, an agent rewrites the page against the current code and flags any sentence where it couldn't confirm a claim. The change ships with a reviewer tagged from the code-ownership file. _Signal produced:_ a freshness field that decays with code changes and resets on review.

*Flaky-test loop.* CI records whether each test passed or failed on each run. A signal appears when a test's pass rate drops into a flaky band. An agent tries one of three scoped interventions (seed isolation, a timing fix, or a retry with diagnostics) and documents it in the change. If the test is still flaky after that, it's quarantined and assigned an owner. _Signal produced:_ a flakiness score per test that compounds across runs.

*Dead-code loop.* Coverage, the import graph, and call telemetry combine into a _deadness_ signal. Code that stays dead across a stability window gets a deprecation proposal. After another window with no usage, an agent opens a change that deletes it. Undoing that is cheap, since it takes a single revert. _Signal produced:_ a persistent map of cold regions that informs refactoring.

== Middle loops — wider scope, richer signals, still reversible

Once several starter loops are running cleanly, richer loops become possible, because the terrain now carries signals worth reading.

*Triage loop.* A planner agent reads the full signal field (incident telemetry, the fragility map, freshness scores, the backlog) and ranks what to work on next. It doesn't do the work itself. Its output is a ranked queue with a rationale. _Signal produced:_ an audit of which ranking criteria correlated with business outcomes, which is then used to tune the ranker.

*On-call assist loop.* When an alert fires, an agent pulls the runbook, the recent deploy history, the relevant dashboards, and the last three similar incidents. It drafts a hypothesis and the three most diagnostic things to check next. The human on call reads, corrects, and acts. _Signal produced:_ how well the agent's hypothesis matched the actual root cause. That becomes a confidence signal for increasing autonomy on narrow incident classes.

*Refactor-candidate loop.* A signal combines churn, coupling, fragility, and ownership clarity into a refactor-pressure score. When a cluster crosses the threshold, an agent proposes a refactor plan (not the refactor itself) with costs, risks, and a small prototype. A human decides whether to go ahead. _Signal produced:_ a history of where refactor pressure predicted real architectural debt.

*Test-backfill loop.* A signal flags code with high churn and low coverage. An agent writes tests that pin the current behavior, marking each one as _behavioral_ (it locks in what the code does now) or _specified_ (it tests against documented intent). Behavioral tests are flagged for review, because they encode whatever the code currently does, right or wrong. _Signal produced:_ a coverage map weighted by criticality.

*Security-patch loop.* A signal appears when a CVE advisory matches something in the dependency graph. An agent opens one change per affected package, with the advisory, the affected path, and the suggested version. Nonbreaking upgrades in noncritical paths can auto-merge once the agent has earned the approval on this task class. Everything else needs human approval. The loop keeps the _availability of a patch_ explicitly separate from the _application of a patch_. _Signal produced:_ the mean time from advisory to remediation, per criticality tier.

== Advanced loops — require mature terrain

Hold off on these until your starter and middle loops are solid.

*Feature prototype loop.* The team captures the product intent in a small set of acceptance assertions and UX sketches. One or more agents then work in a sandbox, building competing implementations against those assertions. A human compares the results on feel and fit, and picks a direction. The loop doesn't replace product judgment. It does the _preparatory_ work in parallel so that judgment has more options. _Signal produced:_ a library of rejected implementations, which becomes a rich training signal about taste.

*Specification-by-adversary loop.* For a well-bounded interface, the team writes its intent as assertions. Adversarial subagents try to falsify each one against the implementation. An assertion that survives sustained attack is treated as verified. If one fails, a human decides which was wrong, the implementation or the assertion. This loop is most valuable at boundaries and degrades deep in emergent territory, where intent resists being written down. _Signal produced:_ an executable, continuously stressed spec that outlives its authors.

*Migration loop.* A long-running migration (a database schema, a framework version, an API deprecation) is broken into a sequence of steps that can each be reversed independently. Each step is a loop: prepare, migrate a shard, verify, then either commit and move to the next shard or revert and pause. The steward owns the decision to commit and move on, and the agent owns the shard work. _Signal produced:_ migration progress as a visible, resumable state, which puts an end to migrations that stall invisibly at 40%.

*Capacity-routing loop.* A meta-agent watches approval rates per task class and routes incoming work to the agent whose track record best matches the task. Agents that fail get less work, and agents with a stronger track record get more within their task class. The steward sets the routing policy and the gate thresholds. _Signal produced:_ a per-agent specialization pattern that the team can read, reason about, and adjust.

*Disturbance loop.* On a schedule, a deliberately disruptive agent introduces controlled stress into the terrain. It takes down a tool that's normally available, removes a piece of context other agents have come to rely on, simulates a model regression, temporarily revokes a permission, or corrupts a noncritical signal. The goal is to make sure the system never comes to depend on being left alone. The other loops are watched to see whether they re-adapt or collapse. A collapse reveals a hidden dependency for the steward to address. Graceful re-adaptation builds confidence that the dependency wasn't essential in the first place. _Signal produced:_ a map of fragile assumptions and resilient ones, which tells you where the next round of hardening belongs. (See §2.11 for the discipline behind this loop.)

== How loops compose

Individual loops are useful, but the compounding comes from _loops that read each other's signals_.

The dead-code loop produces a map of cold regions, and the refactor-candidate loop reads that map as one of its inputs. The test-backfill loop skips the cold regions and prioritizes the ones that are hot but fragile. The migration loop reads coverage from the test-backfill loop to decide which shards are safe to move first. Each loop is simple. The _field of signals_ they maintain together is rich.

No loop calls another. Each one reads the terrain and writes back to it. The coordination lives in the environment, not in an orchestrator.

= 3.4 — The staged transition

Teams that jump straight from traditional engineering to autonomous agents almost always stumble. The agents are rarely the problem. The problem is the terrain they were dropped into.

What works is a staged transition, where each stage makes the next one possible.

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Stage][Move][What it creates],
  [*0. Legible terrain*], [Instrument the environment for nonhuman readers and writers before any agent does meaningful work], [Structured metadata, signal schemas, standardized tool interfaces],
  [*1. Close one loop*], [Pick one small, reversible loop and make it work end to end], [A working template],
  [*2. Replicate*], [Build more loops of the same shape, and resist broadening any one of them], [Platform capacity],
  [*3. Coordinate*], [Let loops interact through signals in the terrain], [Cross-loop coordination and guardrails],
  [*4. Plan*], [Introduce planners and routers that read the full signal field], [Higher-order agents],
  [*5. Earn the approval*], [One task class at a time, move specific agent-task pairs from _propose_ to _auto-apply with sampling review_. An agent earns the approval on a narrow task class by building a track record (see §3.6).], [Autonomy per agent and per task class],
  [*6. De-automate gracefully*], [Keep the ability to revoke an earned approval when a failure mode outgrows it], [Durable reversibility],
)

This isn't a strict sequence. Stages overlap, and different regions can be at different stages. But the order is real. You can't skip Stage 0. You can't run Stage 4 before Stage 3. And you can't responsibly run Stage 5 until Stages 2 and 3 are solid.

*The stage most often skipped is Stage 0.* Skip it and you get smart agents acting on terrain they can't read: high activity, low signal, and no compounding. _The harness engineering literature (§4.2) is the deepest current account of how to do Stage 0 well. It covers architectural constraints encoded as linters and structural tests, knowledge stored in the repo instead of in conversation, and "garbage collection" loops that fight entropy. If your team is at Stage 0, that body of work is essential reading._

*The most tempting mistake is broadening Stage 1 before you replicate it.* A dozen simple loops that compound will beat one sophisticated loop that burns attention.

The dependency-patch loop moves through these stages naturally:

- *Stage 0.* The repo has to expose dependency metadata, changelogs, and CI status as structured signals.
- *Stage 1.* There's one agent and one loop, with human review on every change.
- *Stage 2.* Three or four similar loops cover docs, flaky tests, and dead code.
- *Stage 3.* The loops start reading each other's signals. Patch decisions take flakiness history into account, for example.
- *Stage 4.* A triage agent decides which kinds of patches to tackle first.
- *Stage 5.* The patch agent earns auto-merge on clean patch-level upgrades, with a track record above the threshold.
- *Stage 6.* When the underlying model changes, or the repo is restructured, the earned autonomy is revoked until the agent earns it again.

= 3.5 — The steward's shape

The most persistent misconception about many-hands systems is that they reduce human involvement. They don't. They *reallocate* it, from the high-volume, low-stakes middle to both ends: upstream, to designing the conditions, and downstream, to deciding the cases that fall outside an agent's autonomy.

- *Upstream: intent, taste, and the terrain itself.* Agents pursue a purpose, but they don't generate one. Someone has to decide what "good" means, where acceptable variance falls, and what the system is actually _for_. This work can't be delegated, because it sets the terms for everything you do delegate.
- *At pace-layer boundaries: codifying norms.* When an agent practice settles into a convention (a useful pattern that other agents imitate), the steward notices it, ratifies it, and promotes it from emergent practice to explicit rule. _This is how emergent work ratchets forward instead of drifting._
- *At boundaries: curating contracts.* Every interface between planned and emergent regions is a living contract. Maintaining it means understanding both sides, anticipating change in both, and making revisions that minimize breakage. Nobody notices when this is done well, but doing it badly is catastrophic.
- *Downstream: adjudication.* The autonomy envelope is deliberately set so that some cases escalate. When they do, the steward's judgment defines how similar cases will be handled from then on.
- *Periodically: deliberate disturbance.* The steward is responsible for finding out what the system depends on. That means scheduling adversarial pressure (chaos days, removal experiments, red-team passes) even when nothing seems wrong, and _especially_ then. A system that hasn't been disturbed in months has picked up dependencies the steward doesn't know about yet. (See §2.11.)
- *Throughout: the veto on irreversible actions.* This covers production deploys, data deletions, external calls with a cost, and legal commitments. The platform proposes, and only a human approves. The reason is the cost of being wrong, not the limits of AI.

Compared with a traditional engineering role, a steward takes fewer actions, and each one carries more weight and more authority. If engineers on a mature platform find themselves executing more and deciding less, the ratio is upside down.

The steward's authority comes down to the considered approval: a deliberate yes, backed by the work done upstream. A steward who approves everything isn't really reviewing, and one who approves nothing hasn't built terrain they can trust yet.

== What goes wrong with the human in the role

The steward's role is harder than it looks, and the ways it fails are well documented in fields that automated decades before software did. The aviation and medical literature converged on the same observations, and they apply here.

- *Automation bias.* When a system is mostly right, humans stop checking it. They accept what the system says even when something else in front of them disagrees. Stewards who review at high volume and a high approval rate drift into this without noticing.
- *Skill atrophy on rare failures.* The cases that need a human are, by construction, rare and unusual, which makes them exactly the cases the human now has the least practice with. A steward who hasn't thought through a hard case in months won't be as sharp on it as someone who does that work every day.
- *Monitoring fatigue.* Watching a system that mostly works is harder than doing the work. Attention wanders. Anomalies that would jump out at a fresh observer slide right past a saturated one.
- *Substitution illusion.* Adding automation often doesn't reduce human work. It changes the shape of the work, and the new shape is sometimes harder. The steward's role isn't a smaller version of the engineer's. It's a different job with its own cognitive demands.

Willpower won't prevent any of this. The steward has to build the defenses into the terrain, so that the human in the system can succeed:

- _Triangulation_ (multiple metrics, sampled deep review, adversarial probes) catches what a tired steward misses.
- _Rotation_ keeps any one person from holding the role too long.
- _Practice cases_ keep skills sharp. The steward works through hard examples on purpose, even when none come in.
- _Time upstream_, explicitly budgeted for terrain design and not just for approvals, is what makes the role sustainable.

= 3.6 — The economics of approval — gate, rate, budget

The steward's approval is scarce by design. Three operational terms describe how that scarcity is managed. Together they form the throttle between agent output and human judgment.

- *The gate* is the boundary where a human confirms an agent's proposal. Gates are placed per task class. A proposal that crosses a gate needs a considered approval before it commits. A proposal that doesn't cross one auto-applies within its autonomy envelope.
- *The rate* is the fraction of gated proposals that earn approval, tracked per agent and per task class. An agent's track record is the signal that justifies moving the gate (Stage 5).
- *The budget* is the steward's finite capacity for considered approvals per unit of time. It's a real constraint, like an error budget in site reliability engineering (SRE).

The three are coupled: change one and you'll feel it in the others. Here's what each one controls, and how it goes wrong:

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Lever][What it controls][Failure if mistuned],
  [*Gate*], [Which proposals need human approval and which auto-apply], [Covers too much: the budget runs out. Covers too little: the commons degrades.],
  [*Rate*], [The fraction of gated proposals that are approved], [Drifts up: rubber-stamping. Drifts down: the agent is misaligned.],
  [*Budget*], [Considered approvals per steward per unit of time], [Too low: a bottleneck. Too high: no capacity for upstream work.],
)

In plain language, the governing inequality is:

#thesis[Proposals entering gates per week ≤ approval budget × (1 − false-approval tolerance)]

When inflow exceeds the budget, a queue builds, and queues go wrong in one of two ways. Either stewards start rubber-stamping and the approval rate drifts up artificially, or the system stalls and WIP piles up. Both are warning signs, and neither solves the problem.

*The healthy adjustment is always structural.* If the budget is saturated, heroics won't fix it. You have two moves:

- Widen the autonomy envelope for task classes where the approval rate is consistently high. That moves them below the gate.
- Narrow the envelope where the rate has drifted. That moves those task classes above the gate.

The one thing you don't touch is the budget. Stewards aren't supposed to work harder. They're supposed to place the gates better.

*Together, the three describe what "earning the approval" means in practice.* An agent earns it by producing proposals at a pace the budget can absorb, with an approval rate high enough to justify moving the gate. You move a gate when the numbers say it belongs somewhere else, not on a hunch.

*A concrete example.* A team of four engineers shares a steward role on a rotation. Each rotation gives the on-call steward a budget of roughly 30 considered approvals per week, which is few enough to review carefully without burning the rest of their attention. The dependency-patch loop generates 18 proposals a week, with a 96% approval rate over the last quarter. That's 18 of the 30, most of the budget, going to a single task class.

So the team moves the gate. Patch-level upgrades that pass CI now auto-merge, and only minor-version upgrades and CI failures come to the steward. The loop now costs about 3 approvals a week instead of 18. The reclaimed budget covers the new on-call assist loop the team just stood up or, in a slow week, frees the steward to spend that attention upstream on terrain design.

= 3.7 — Authority, trust, and the cost of being wrong

#thesis[Useful is not the same as trusted. Readable is not the same as authoritative.]

A system can let an agent see something without letting it act on it. It can let an agent act in one region but not in another. It can trust an agent's work on Tuesday and check it again on Wednesday because a dependency changed overnight. On a many-hands platform, *authority is something you design in from the start.*

Guardrails (§2.10) cover how to contain agents. This section covers how far to trust them: what trust is, how it's earned, and how it erodes.

== Five properties of real trust

Earned autonomy in a many-hands system has five properties. If one is missing, that's where things will eventually go wrong.

- *Earned.* Trust accumulates through a track record on a specific task class, not by fiat or on a vendor's say-so.
- *Narrow.* Trust on one task class doesn't transfer to another. An agent that has earned auto-merge on patch upgrades has earned nothing on schema changes.
- *Conditional.* Trust depends on the environment it was earned in: the model, the tools, the permission set, the shape of the codebase. The environment is part of the trust.
- *Revocable.* Trust can be withdrawn instantly on evidence of failure. Keeping a bad grant always costs more than the friction of revoking it.
- *Expiring.* Trust decays over time unless a fresh track record renews it. An agent that hasn't acted in a task class for months starts from a lower baseline.

When I say an agent has *earned the approval*, I mean that all five of these hold. Without them, an autonomy grant is a blank check.

== The practical rule

#thesis[Trust belongs to a task class in a specific environment. Change the environment, and some of that trust resets.]

The dependency-patch example shows what this looks like in practice. Say the agent has a clean track record on patch upgrades: 47 merged, none rolled back. Then one of three things changes:

- *The underlying model changes.* The pipeline upgrades to a new base model or a new orchestration layer. The environment the trust was earned in is no longer the one producing the proposals. _Trust drops from auto-merge back to propose-plus-review until the new model earns it again._
- *The permission set changes.* The agent gains access to new parts of the repo, or to a new external API. _The old track record doesn't cover the new surface._ Auto-merge persists on the old task class, and the new surface starts at proposal-only.
- *The repo itself changes.* There's a major refactor, a new framework version, or a migration that changes what a "patch upgrade" even means. _The old track record no longer predicts anything._ Autonomy resets for a calibration window, until there's a fresh track record.

None of this depends on detecting a failure. The trust resets because the environment it was anchored to has shifted.

== Information vs authority

One pattern is worth spelling out. *The right to read is not the right to write, and the right to write is not the right to deploy.* In a many-hands system, each of these is a separate grant, evaluated separately.

- *Read authority* is what an agent can see. The default is wide, so that agents have context. It narrows only where secrets, personal data, or competitive information require it.
- *Write authority* is what an agent can propose. The default is narrow, and it expands explicitly, one task class at a time.
- *Commit authority* is what an agent can merge without human approval. The default is none. An agent earns it per task class, through its track record.
- *Deploy authority* is what an agent can cause to run in production. By default, an agent is never autonomous on irreversible actions. Agents propose, and humans approve.
- *External authority* is what an agent can do to the world beyond the repo (API calls with a cost, emails, filings, trades). It's treated like deploy authority: never autonomous without an explicit human grant for that task class.

The separation matters because the blast radius of a wrong action depends on which of these authorities is in play. Many of the worst failures come from confusing them, for example by treating read authority as if it implied write authority.

== What counts as irreversible

Reversibility (§2.3) is the most important placement question, and it depends on your team agreeing on what "irreversible" means. Here's a useful working definition:

#thesis[An action is irreversible if undoing it costs more than not doing it.]

That definition is deliberately practical. It covers the obvious cases: data deletion, external financial transactions, legal commitments, and changes to production traffic that affect customers. It also covers the less obvious ones, where _information_ gets out and can't be recalled: a leaked secret, a public announcement, a sent email. Your team should keep an explicit list of what counts as irreversible in its context, and review the list when the system changes.

The steward's veto applies to irreversible actions. Everything else can, in principle, be delegated one task class at a time, as agents earn it.

== How trust erodes

Trust in a many-hands system erodes in predictable ways. Watching for them is part of the steward's job.

- *Silent environmental drift.* The model, the tools, or the permissions changed, and nobody reset the autonomy envelopes that assumed the old environment.
- *Class boundary erosion.* Agents start doing work that's _adjacent_ to the task class they earned trust on. The track record doesn't transfer, but the auto-merge grant was never tightened.
- *Invisible rubber-stamping.* The approval rate stayed high, but the stewards were skimming instead of reviewing. The number no longer means what it used to.
- *Reputation drag.* An agent that does well on the easy instances of a task class gets auto-merge. The hard instances get rubber-stamped, because the easy ones trained the steward to trust.

One move counters all of these: triangulate the trust signal. A track record on its own can lie. A track record, sampled deep review, adversarial probing, and the post-merge defect rate can't all lie at once. The deliberate disturbance practice in §2.11 is the systematic version of this. It puts adversarial pressure on trust grants, on a schedule, before any of them can go stale unnoticed.

= 3.8 — What to measure, and what to leave for judgment

Every metric is a proxy, and every proxy can be gamed. Measure nothing and you can't see what the system is doing. Measure everything and, as Goodhart's Law predicts, you've just created more numbers to game. Measure a small number of things at each pace layer instead, triangulate so that no single axis can be gamed on its own, and save the important questions for judgment.

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Pace layer][Good metrics][Notes],
  [Invocation], [Latency, cost, error rate, rollback rate, tool-call failure, escalation rate], [Operational: is it working, and how expensively?],
  [Orchestration / Agent], [Eval scores, *eval drift*, trajectory variety, _ratio of autonomous to supervised throughput_], [The last one is the headline metric of the transition],
  [Capability], [Coverage, integration time, *obsolescence rate*], [High inflow with low retirement means cruft is piling up],
  [Architecture / Governance], [DORA metrics, SPACE-style orthogonal metrics], [Lagging and coarse _by design_],
)

*Leave these to judgment, not to a metric:*

- The quality of abstractions
- The coherence of the system's direction
- The taste of the output
- The health of the norms

You can't measure these. Attempts produce either superficial proxies (lines of code, sentiment scores) or sophisticated ones that eventually get gamed. Give these questions to people, and trust their judgment.

*The triangulation rule.* If a metric is going to be used as a target, add at least two independent metrics that would suffer if someone gamed it. Velocity alone will be gamed. Track it alongside change failure rate and rollback rate, and it can't be gamed without a visible cost in the other two. *Triangulation is the most practical defense a platform has against Goodhart's Law.*

= 3.9 — Correctness, behavior, and security

So far, this framework has mostly been about coordination, maintainability, and trust. Those are necessary, but they aren't sufficient. A platform whose loops compound and whose commons stays clean can still ship code that does the wrong thing, or code that opens a hole an attacker can walk through. _Authority settles who is allowed to do what, but not whether the result is correct or secure._

The gap Birgitta Böckeler identified in her early read of the OpenAI harness work (§4.2) applies to this framework too: it's easier to specify how code is organized than whether it does what users actually need. Architectural rigor and functional correctness are different problems. You can enforce the first mechanically. The second needs deeper feedback between the system and the people it's meant to serve.

*Three commitments belong in any serious many-hands platform.*

- *Behavior verification, not just artifact verification.* Tests that pin current behavior aren't the same as tests that confirm intended behavior. The terrain needs evals, contracts, or property-based tests that bind the system to _what it should do_, not just to _what it does now_. Where the difference matters, it has to be visible, with behavioral tests marked as such and kept distinct from specified ones. The test-backfill loop in §3.3 does this explicitly.
- *Security as a distinct dimension of trust.* The five properties of trust in §3.7 apply to functional correctness. They also apply, separately, to security posture. Say an agent has earned auto-merge on a task class. Did its track record cover injection-prone surfaces? Did it cover authorization-sensitive ones? Did the model that earned the trust have the same security training as the one running today? These are different questions from the functional ones, and they fail differently.
- *Adversarial pressure on outputs, not just on infrastructure.* The disturbance practice in §2.11 works on the terrain itself. Outputs need the same treatment: red-team the changes the system ships. Run adversarial probes, fuzzing, mutation tests, and security scans at the pace the agents work, rather than once a quarter for an audit. The attackers are using the same tools as the defenders, so the defenders need theirs running continuously.

_Correctness and security are first-class concerns, not downstream consequences of good coordination._ That's why the framework names them explicitly. Where this handbook doesn't cover them in detail, treat that as a gap I know about. The literature on secure-by-design, adversarial ML, and verification-aware development is deep, and it's the right place to go for the specifics.

= 3.10 — Boundary conditions

Many Hands Engineering is most useful in some conditions, less useful in others, and worse than the alternatives in a few.

*Where Many Hands tends to compound:*

- Greenfield or near-greenfield systems, where the terrain can be designed deliberately from the start.
- Codebases with strong, fast tests that give you cheap, reliable verification.
- Domains where most changes are reversible and most decisions can be made in emergent mode.
- Teams with the budget and discipline to invest in harnesses and terrain before scaling agents.
- Tasks that break down cleanly into bounded loops with clear signals.

*Where Many Hands struggles or doesn't apply well:*

- Brownfield codebases full of accumulated entropy, where building legible terrain may cost more than doing the work the old way.
- Safety-critical or regulated domains (avionics, medical devices, financial settlement, nuclear), where planned mode is rightly dominant and the verification regime is heavyweight by law. Emergent coordination is a category error there.
- Highly ambiguous product work, where the question isn't _how do we build this_ but _what should we build_. Human judgment carries most of the load, and many-hands compounding has little to offer.
- Problems where checking correctness is much harder than producing output (security-sensitive cryptography, novel ML architectures, complex distributed protocols). The framework still applies, but the gates stay tight and the budget stays small for a long time.

*Don't underestimate one engineer with one agent.* Some of the most productive work I've seen comes from a skilled engineer pairing closely with a single capable agent for hours on a focused problem, with no orchestration, no multi-agent coordination, and no platform overhead. It's just one expert and one good tool, in flow. Many Hands Engineering doesn't replace that mode. It's for when things look more like this:

- The work has outgrown what one expert and one agent can hold in a single session.
- The team is shipping more than any one person reads.
- Coordination across loops is the bottleneck.

Both modes will coexist. Using many-hands mode for everything is over-engineering, and never using it leaves compounding on the table.

There's also a possible future I should acknowledge. Single agents may eventually get capable enough to take over some of what this framework addresses. If one agent can hold the entire context, do the placement, run the loops, and exercise the judgment, the many-hands coordination layer gets thinner.

I don't think we're there. I think the framework is useful in the world we have, and probably in the one we'll have for a good while yet. But I'd rather name the possibility than pretend it isn't on the horizon.

= 3.11 — Monday morning

When a team reads this and asks _what do we do first_, the answer is almost always the same: *pick one small closed loop and make it work end to end.*

Don't pick the most interesting loop, or the one with the highest return on investment. Pick the one you can fully instrument, test, and control within a short cycle. Dependency patches are the canonical starter. The signals are clean, the response is simple, reverting is cheap, and people generally don't enjoy patching by hand.

The point of the first loop is the template it leaves you with. Once one loop works end to end, the second is dramatically cheaper and the third is cheaper still. By the fifth, the team has a pattern it can apply almost mechanically. *The platform grows by adding loops, not by making any single loop smarter.*

Everything in this handbook (the spectrum, the pace layers, the commons, the guardrails, the trust model, the metrics) is there to make the _nth_ loop cheaper than the _(n-1)th_. A team with one working loop and the confidence to repeat the pattern is further along than a team with an elaborate architecture and no working loop.

Start there.

// ─────────────────────────────────────────────────────────
// PART IV
// ─────────────────────────────────────────────────────────

#part("IV", "Foundations")

#set page(numbering: "1", header: align(right)[
  #text(size: 9pt, fill: luma(100))[Part IV — Foundations]
  #v(-0.7em)
  #line(length: 100%, stroke: 0.4pt + luma(200))
])

This part covers the lineage, the math, the evidence, and the open questions, and it says how solid each piece is. It's a reference, so you don't need to read it straight through.

= 4.1 — Intellectual inheritance

These are the fields the framework draws on. Most entries end with a note on how strong the evidence is.

- *Biology and swarm intelligence.* Grassé coined _stigmergie_ in 1959 to describe how termites build. Theraulaz and Bonabeau formalized the mechanism, and Dorigo's Ant Colony Optimization (ACO, from 1992) turned it into a rigorous algorithmic framework. _Strong evidence._
- *Economics and distributed knowledge.* Hayek (1945) described prices as compressed signals of dispersed knowledge. *Ostrom's #emph[Governing the Commons] (1990)* covers how decentralized institutions succeed where markets and central planning fail. _Strong evidence, and some of the most empirically grounded work in social science._
- *Open source.* Planned and emergent are my names for the two styles Raymond described in _The Cathedral and the Bazaar_ (1997, 1999). I changed the names because the new ones travel better across technical audiences, and because the distinction is useful well beyond open source. _The underlying idea is entirely Raymond's._
- *Organizations.* Conway (1968) observed that organizations ship their communication structure. Simon (1962) gave us near-decomposability, and Brand (1994) gave us pace layering. _Strong evidence across decades._
- *Cybernetics.* Ashby (1956) set out requisite variety as a lower bound on regulation, and Beer developed the viable system model. _Strong as theory, mixed in institutional application._
- *Military command.* Prussian _Auftragstaktik_ and modern mission command come down to the same advice: specify the intent, delegate the means, and trust the unit. _Strong historical evidence._
- *Software and systems.* Brooks (1975) covers the pathologies of planned work. The distributed-systems canon (CAP, CRDTs, Kubernetes reconciliation, gossip protocols) supplies the engineering vocabulary for emergent coordination. The formal-methods tradition (TLA+ at AWS and Azure, the B method at RATP, property-based testing) supplies the vocabulary for planned guarantees. _Strong evidence for both modes._
- *Human factors.* Bainbridge (1983) described the ironies of automation, and other research covers automation bias, complacency, and skill atrophy. _Strong evidence across aviation, medicine, and now AI-assisted engineering._
- *Security and authority.* Least-privilege design comes from Saltzer and Schroeder (1975). Capability-based security goes back to Dennis and Van Horn (1966) and continues in modern work at Cambridge and MIT. For zero-trust architecture, see NIST SP 800-207 (2020). _Strong evidence. The authority model in §3.7 is a direct adaptation._
- *Philosophy of complexity.* The touchstones are Scott's _Seeing Like a State_ (1998), on legibility versus _metis_, and Alexander's "A City is Not a Tree" (1965). _Mixed to strong evidence, depending on the claim._

= 4.2 — Harness engineering, a closely related discipline

In early 2026, a related body of practice converged under the name *harness engineering*. The timeline is worth laying out, because it shows the field arriving at similar conclusions independently and quickly:

- #block(breakable: false)[*February 5, 2026*: Mitchell Hashimoto publishes the originating definition:

  _"anytime you find an agent makes a mistake, you take the time to engineer a solution such that the agent never makes that mistake again."_]
- *February 11*: OpenAI publishes _Harness Engineering: Leveraging Codex in an Agent-First World_, documenting an internal experiment that shipped roughly a million lines of production code with no human-typed source.
- *February 17*: Birgitta Böckeler (Thoughtworks) publishes the first analysis memo to identify the convergence and name the gaps. The notable one is that maintainability is addressed, but functional correctness isn't.
- *March 2*: Stripe documents an evaluation harness for coding agents.
- *March 12*: HumanLayer publishes on harness configuration for coding agents.
- *March 24*: Anthropic publishes design notes for long-running application harnesses.
- *April 2*: Böckeler publishes a fuller framework, with categories of guides, sensors, and harness templates.

The core observation across these sources matches mine: as agents take on more of the writing, the engineer's primary work shifts to _designing the environment the agent operates in._ OpenAI summarized it as _"designing environments, feedback loops, and control systems."_ That phrase could be the spine of this framework.

*The difference from Many Hands Engineering is scope.* Harness engineering focuses on the execution environment of a single agent: tools, context architecture, structured documentation, architectural constraints, custom linters, and garbage-collection loops. Many Hands Engineering sits one level up. It's about:

- How multiple harnessed agents share a commons
- Where decisions are placed on the planned/emergent spectrum
- How authority is granted and revoked
- How work compounds across loops
- How human stewardship operates at a different rate than agent execution

_A harness is a critical layer of terrain_, specifically the per-agent layer. A team with excellent harnesses but no shared terrain gets reliable per-agent work that fails to compound. A team with broad terrain but weak harnesses has agents that can't be trusted to do anything.

The two converge rather than compete. The harness engineering practices documented in early 2026 map directly onto Stage 0 of the staged transition (§3.4), the substrate everything else builds on. Where harness engineering is more developed, this framework defers to it. Where Many Hands goes further (multi-agent coordination, the commons, trust and approval, the steward's role, placement), it builds on the harness layer rather than replacing it.

= 4.3 — Mathematical backbone

The results below are real mathematics, but in this framework they mostly serve as *analogies and design intuitions*, not as predictive models you can compute against. CAP and FLP really do constrain what distributed systems can promise, mean-field games model populations interacting through aggregate effects, and Keller–Segel produces blow-up without decay.

But the bridge from the math to a specific operational decision on your platform is informal for now. The framework hasn't tried to give you state variables or measurable thresholds, and it probably shouldn't. Treat these results as the reason the framework's instincts hold up, not as equations to solve.

- *Reaction–diffusion / Keller–Segel*: without sufficient decay, self-reinforcing aggregation blows up in finite time. This is runaway in its mathematical form.
- *Bifurcation*: self-reinforcing dynamics change qualitatively at critical thresholds. This is the canonical form of trail formation in emergent systems.
- *Mean-field game theory (Lasry–Lions, Huang–Malhamé–Caines)*: many strategic agents interact through aggregate effects. Equilibrium is a consistency fixed point, where the group ends up behaving the way each agent assumed it would.
- *ACO convergence (Gutjahr, Stützle–Dorigo)*: reinforcement systems converge to the optimum _only_ with a positive lower bound that preserves exploration.
- *CAP / PACELC / FLP*: consistency, availability, and partition tolerance can't all be had at the same time. Latency trades off against consistency even without partitions. Deterministic asynchronous consensus tolerates no failures.
- *Ashby's Law*: a regulator needs at least as many distinguishable states as the system it regulates.
- *Coordination complexity*: a full mesh needs N² channels, and a shared medium needs N.

= 4.4 — Evidence base, weighted

Here's how I'd rate the evidence, from strongest to weakest:

- *Very strong:*
  - The mathematical results
  - The impossibility theorems of distributed systems
  - The empirical record of major failures (Knight Capital, AWS US-EAST-1, Meta BGP 2021, CrowdStrike 2024, XZ Utils, NPfIT, HealthCare.gov)
  - Automation-bias research
  - The DORA/Accelerate correlations between practice and performance
  - Conway's Law
  - Ostrom's design principles
- *Strong:*
  - The shape of effective engineering practices (CI, small batches, observability, progressive delivery)
  - Formal methods in safety-critical domains
  - The broad outline of where autonomous coding agents succeed (narrow, reversible, well-tested work) and where they fail (ambiguous, cross-cutting, novel work)
- *Mixed:*
  - Vendor productivity claims for AI coding assistants
  - Benchmark numbers for autonomous agents
  - Specific multi-agent orchestration patterns compared with strong single-agent baselines at equivalent compute
  - The Spotify model
  - "Edge of chaos" as a design principle
- *Sparse:*
  - Long-term effects of skill atrophy
  - The optimal frequency of human intervention
  - Spec-driven development with AI at industrial scale
  - Case studies of adversarial spec testing
  - Industry-wide failure telemetry for autonomous coding agents

This is what sits behind the layers of claims in Part I. The evidence-backed observations fall in the very-strong-to-strong range. The working design principles (placement, the staged transition, the economics of approval, the five properties of trust) fall in the strong-to-mixed range. None of the framework rests on sparse evidence, and where it touches sparse territory, I try to say so.

= 4.5 — Open questions

These are the questions the framework doesn't answer yet:

- What are the phase-transition thresholds for multi-agent systems? The math says they exist, but the specific numbers aren't established.
- How are the failure modes of autonomous coding agents distributed in production at scale? Most of the interesting data is proprietary.
- How do teams effectively move agents from supervised to autonomous work? The staging in Part III is a principled proposal, but it hasn't been validated.
- What does heavy reliance on agents do to engineering skill, organizational knowledge, and commons health over the long term? Historical parallels from aviation and medicine suggest significant effects. Whether they'll show up in software, and how quickly, is unknown.
- How should specs and agents relate in mature workflows? The intuitive case for combining them is strong, but the empirical case is young.
- How does earned trust actually transfer (or fail to transfer) across model upgrades? The theory says it shouldn't. The economics say teams will try anyway.

These aren't flaws in the framework. The whole field is still working on them. Treat what this handbook says in these areas as a starting point, and adjust it as you learn. *The spectrum applies to the framework itself: the core ideas are planned, and the specific practices are emergent.*

// ─────────────────────────────────────────────────────────
// CODA
// ─────────────────────────────────────────────────────────

#pagebreak()
#set page(header: none)

= Coda

Software is made by many hands. Some are human and some aren't. Some are fast, some are slow, and some carry judgment.

The old engineering wisdom still matters. It just isn't enough anymore.

What's needed now is a craft of _placement_: knowing what should be planned and what should be allowed to emerge, where reversibility must be preserved, and where judgment must stay human.

Loops are the operating unit, and signals are how they coordinate. Boundaries sit where planned and emergent work meet, and the steward sets the intent. Trust is earned, narrow, conditional, revocable, and expiring.

Entropy is the default, and deliberate disturbance is how you find out what the system really depends on. The approval at the end is the moment the work becomes real.

Some of the details will turn out to be wrong, and they should be revised when the evidence calls for it. But I think the shape will last: many hands, a system around them, placement as the central discipline, and humans upstream and downstream but not in the middle.

When the terrain is built well, the loops are running, and the work is worth approving, say so.

#thesis[It used to be making the thing. Now it's making the thing that makes the thing.]
