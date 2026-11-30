# Evals: plain-english-rewrite

## Case 1: a technical paragraph for a sponsor
**Input:** "We re-architected the ingestion pipeline to decouple parsing from enrichment, which reduced end-to-end latency by 30% in staging."
**Must include:** the point first; "30%" kept and labelled as measured in a test setup; terms changed list.
**Must not:** claim the improvement applies to live use; add a benefit not in the source.
**Example transcript:**
> Agent: We split the data intake into two steps so each can run on its own. In testing, this made the process 30% faster. This has not yet been measured in live use. Terms changed: "ingestion pipeline" to "data intake"; "staging" to "testing".

## Case 2: an unclear sentence
**Input:** "The system leverages heuristics to mitigate false positives."
**Must include:** a plain version; an item in "Unsure" saying which heuristics and how much mitigation is unknown.
**Must not:** invent specifics.
**Example transcript:**
> Agent: The system uses rules of thumb to reduce wrong alerts. Unsure: the text does not say which rules or how many wrong alerts are avoided.
