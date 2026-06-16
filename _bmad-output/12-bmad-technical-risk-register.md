# 12. BMAD Technical Risk Register

| ID | Risk | Probability | Impact | Owner Agent | Mitigation | Status |
|---|---|---:|---:|---|---|---|
| R-001 | Foundry Local not usable as GPU container | High | High | Architect/DevOps | Run Foundry Local on host, call from container via REST | Open |
| R-002 | Dynamic Foundry Local port breaks API calls | High | High | DevOps | `.env` endpoint, host check script, no hardcoded port | Open |
| R-003 | Selected model alias unavailable in catalog | Medium | High | AI Runtime | Startup model discovery and registry | Open |
| R-004 | Model falls back to CPU, causing poor latency | Medium | Medium | AI Runtime | Startup benchmark and visible runtime diagnostics | Open |
| R-005 | Qdrant vector dimension mismatch after embedding change | High | High | RAG | Versioned collections and embedding registry | Open |
| R-006 | Semantic Kernel vector APIs change | Medium | Medium | Architect | Internal abstraction over SK/Qdrant | Open |
| R-007 | Qdrant starts but is not ready | Medium | Medium | DevOps | Healthcheck and retry policy | Open |
| R-008 | PDF extraction misses key facts | High | High | Document Analyzer | Confidence scores and user confirmation | Open |
| R-009 | Legal answer without sources | Medium | High | Safety Review | EvidencePack required by policy | Open |
| R-010 | Sensitive data leakage through logs | Medium | High | Security | Redaction, no prompt logging by default | Open |
| R-011 | Public DB/vector ports in production | Medium | High | DevOps/Security | Production compose profile hides ports and requires auth | Open |
| R-012 | Association data stale or wrong | Medium | Medium | Association Finder | Source date, review workflow, admin verification | Open |
| R-013 | MCP introduced too early increases complexity | Medium | Medium | PM/Architect | Internal tools first, MCP adapter later | Open |
| R-014 | RAG retrieves irrelevant legal snippets | Medium | High | RAG/Evaluation | Hybrid search, metadata filters, evaluation dataset | Open |
| R-015 | Hallucinated procedure or deadline | Medium | High | Evaluation/Safety | No-citation no-answer rule for procedural claims | Open |

## Required Codex behavior

Codex must not start feature implementation until it has generated:

1. A technical spike for Foundry Local host connectivity.
2. A Qdrant smoke test.
3. A one-document RAG smoke test.
4. A first legal/procedural safety test.
5. A model discovery/startup diagnostic.

## Required MVP fallback rules

If Foundry Local host endpoint is unavailable:

- the API must start in degraded mode;
- the UI must show `AI runtime non disponibile`;
- indexing must not run;
- document upload may work but analysis must be queued or disabled;
- no fake answer may be generated.

If Qdrant is unavailable:

- normative RAG must be disabled;
- legal/procedural answers must not be generated;
- only generic onboarding text may be shown.
