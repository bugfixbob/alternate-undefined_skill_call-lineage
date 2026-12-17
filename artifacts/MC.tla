---- MODULE MC ----
\* V2.2: finite model for TLC. DualThreadReading's Node ranges over STRING,
\* which TLC cannot enumerate; MC.cfg replaces it with FiniteNode.
\* Run: java -cp tla2tools.jar tlc2.TLC -deadlock MC
\* (-deadlock because "done" is the intended end state and has no successor.)
\* Checked 2026-12-17 with TLC from tla2tools 1.8.0 release: TypeInvariant,
\* SinkInvariant, AuthorityNotInStore, Acyclic and Terminates hold; 2,544
\* distinct states. AuthorityNotInStore holds vacuously (see the spec).
EXTENDS DualThreadReading
FiniteNode == [hash: {"h1","h2","h3"}, seg: Segments, parents: SUBSET {"h1","h2","h3"}]
====
