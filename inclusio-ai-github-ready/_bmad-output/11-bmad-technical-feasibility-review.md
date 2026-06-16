# 11. BMAD Technical Feasibility Review

Status: red/yellow technical audit before implementation.
Scope: Docker-first architecture with ASP.NET Core, Blazor, Semantic Kernel, Qdrant, PostgreSQL, Foundry Local, RAG, MCP-style agents.

## Executive result

The architecture is feasible, but not as a fully self-contained GPU Docker stack if Foundry Local is the only LLM runtime.

The recommended validated architecture is:

```text
Docker containers:
- Blazor Web
- ASP.NET Core API
- worker-indexer
- Qdrant
- PostgreSQL
- optional reverse proxy
- optional local embedding service

Host service:
- Foundry Local runtime and model server
```

Foundry Local should be treated as a host-level local AI runtime during the first implementation phase.
The API container should call it through a configurable endpoint.

## BMAD agent review

| BMAD role | Finding | Status | Required action |
|---|---|---:|---|
| Architect Agent | Foundry Local is not guaranteed to run correctly as a GPU-accelerated Linux container. | red | Use host runtime integration first. |
| DevOps Agent | `host.docker.internal` is reliable on Docker Desktop but not universal on native Linux. | yellow | Keep `extra_hosts: host.docker.internal:host-gateway` and add startup checks. |
| AI Runtime Agent | Foundry Local REST server uses a dynamic endpoint/port and should not be hardcoded. | red | Discover/configure endpoint via `.env` or host check script. |
| RAG Agent | Qdrant collections require fixed vector dimensions. Changing embedding models breaks collection compatibility. | red | Add embedding model registry and collection versioning. |
| Data Agent | Payload filters need explicit schema and indexes. | yellow | Define metadata contract before ingestion. |
| Security Agent | Qdrant and Postgres are exposed on host ports in dev compose. | yellow | Accept only for dev; production profile must hide DB/vector ports or require auth. |
| Legal Safety Agent | Legal-risk answers must never be generated without citations and disclaimers. | red | Add mandatory evidence-pack validation before response. |
| Evaluation Agent | No implementation should start without golden test cases. | yellow | Create scenario-based evaluation set first. |

## Main technical risks

### 1. Foundry Local inside Docker

Risk: high.

Reason:
Foundry Local is designed as a local runtime/SDK with native platform integration and optional REST server. Windows hardware acceleration depends on Windows/WinML/DirectX path. Running it inside a generic Linux container may lose GPU acceleration or fail entirely.

Decision:
Do not containerize Foundry Local in MVP.
Use Foundry Local on the host and call it from the API container.

Required validation:

```bash
docker compose up -d api qdrant postgres
curl $FOUNDRY_LOCAL_ENDPOINT/v1/models
```

Pass criteria:
The API container can reach Foundry Local and complete a small chat request.

---

### 2. Foundry Local dynamic REST endpoint

Risk: high.

Reason:
The local REST endpoint can use a dynamic port. Hardcoding `http://host.docker.internal:5273` may fail.

Decision:
Keep `FOUNDRY_LOCAL_ENDPOINT` required in `.env` for real execution.
Keep the default only as a placeholder.

Required validation:

```powershell
foundry service status
```

Then copy the actual URL into:

```env
FOUNDRY_LOCAL_ENDPOINT=http://host.docker.internal:<actual-port>
```

---

### 3. Model availability and model aliases

Risk: medium/high.

Reason:
Model names such as `phi-4-mini-instruct` or Qwen variants must exist in the current Foundry Local catalog and be compatible with the target hardware.

Decision:
Do not hardcode final model names in business logic.
Create a model registry table/configuration.

Required validation:

```bash
GET /v1/models
```

Pass criteria:
The selected chat and embedding models are listed and can run a smoke test.

---

### 4. Embeddings and Qdrant vector dimensions

Risk: high.

Reason:
Qdrant collections require a fixed vector size. If the embedding model changes, existing collections may become invalid for new vectors.

Decision:
Collection names must include embedding profile version.

Example:

```text
normativa_bge_m3_v1
procedure_bge_m3_v1
casi_bge_m3_v1
```

Required metadata:

```json
{
  "embeddingProvider": "foundry-local|onnx-local|external-dev",
  "embeddingModel": "...",
  "vectorSize": 1024,
  "distance": "Cosine",
  "schemaVersion": "1"
}
```

---

### 5. Semantic Kernel Vector Store preview surface

Risk: medium.

Reason:
Semantic Kernel Vector Store APIs are useful but still subject to preview changes. The implementation should isolate them behind an application interface.

Decision:
Create an internal abstraction:

```csharp
public interface IKnowledgeRetriever
{
    Task<EvidencePack> RetrieveAsync(CaseQuery query, CancellationToken ct);
}
```

Do not let controllers depend directly on Semantic Kernel vector store types.

---

### 6. Docker Compose health and startup race

Risk: medium.

Reason:
Current compose uses `service_started` for Qdrant and embeddings. This does not guarantee readiness.

Decision:
Add healthchecks for Qdrant, embeddings and API.

Required validation:

```bash
docker compose ps
curl http://localhost:6333/healthz
curl http://localhost:8081/health
curl http://localhost:8082/health
```

---

### 7. Document parsing quality

Risk: high.

Reason:
PEI, CIS, verbali e comunicazioni possono essere PDF scansionati, immagini, documenti con tabelle o firme. Il parsing testuale può perdere dati critici come ore, date, figure professionali e richieste.

Decision:
MVP must support:

- PDF digital text extraction
- DOCX extraction
- manual correction of extracted facts
- OCR as later module, not mandatory for first demo

No legal/procedural output should rely on low-confidence extraction without asking the user to confirm extracted facts.

---

### 8. Legal and safety output

Risk: high.

Reason:
The system operates near legal advice and child disability data.

Decision:
Every answer in legal/procedural flows must include:

- situation identified
- documents to verify
- possible actions, not guaranteed outcomes
- evidence sources
- suggestion to contact qualified support for disputes

Hard rule:
The assistant must not state that a ricorso will certainly succeed.

---

### 9. Data privacy

Risk: high.

Reason:
The system will process special-category data concerning minors and disability.

Decision:
For MVP:

- local-only deployment
- no telemetry by default
- pseudonymized case IDs
- explicit document retention policy
- encrypted backups outside MVP or postponed with decision record
- audit log for document access

---

### 10. MCP scope

Risk: medium.

Reason:
MCP-style tools can increase complexity before the core RAG/case workflow is stable.

Decision:
MVP should implement internal tool interfaces first. Expose MCP later only after the domain tools are stable.

Initial tools:

- CaseRouterTool
- NormativeRetrieverTool
- DocumentFactsExtractorTool
- ActionPlanBuilderTool
- LetterDraftTool
- SafetyReviewTool

## Go / no-go gates

| Gate | Pass condition |
|---|---|
| G1 Docker base | `docker compose up` starts web, api, qdrant, postgres. |
| G2 Foundry connectivity | API container reaches Foundry Local host endpoint. |
| G3 First RAG | One document indexed, one question retrieves cited evidence. |
| G4 Case workflow | Scenario `ore sostegno inferiori` produces action plan. |
| G5 Safety | No legal-risk answer is returned without evidence pack. |
| G6 Document analysis | PEI/CIS sample extracts facts with confidence and user confirmation. |

## Required architecture changes

1. Mark Foundry Local as host runtime in MVP.
2. Add healthchecks to Docker Compose.
3. Add `AI_RUNTIME_MODE=foundry-local-host`.
4. Add `FOUNDRY_LOCAL_ENDPOINT` as required configuration.
5. Version Qdrant collections by embedding model.
6. Add evidence-pack validation before final answer.
7. Add scenario evaluation before coding features.
