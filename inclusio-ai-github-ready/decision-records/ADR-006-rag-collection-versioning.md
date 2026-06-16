# ADR-006 - Versioned Qdrant Collections by Embedding Profile

## Status
Accepted.

## Context
Qdrant collections require a stable vector size. If the embedding model changes, newly generated vectors may not be compatible with existing collections.

## Decision
Every collection name must include an embedding profile/version suffix.

Example:

```text
normativa_bge_m3_v1
procedure_bge_m3_v1
pei_guidelines_bge_m3_v1
```

The application must store the active embedding profile in configuration or database.

## Consequences
Positive:
- safe reindexing;
- repeatable RAG evaluation;
- no silent vector mismatch.

Negative:
- more collections;
- migration/index lifecycle required.
