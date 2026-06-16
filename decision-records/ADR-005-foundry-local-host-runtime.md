# ADR-005 - Foundry Local as Host Runtime for MVP

## Status
Accepted for MVP.

## Context
The application is Docker-first, but Foundry Local is primarily a local runtime/SDK with native platform integration and an optional REST server. GPU acceleration and execution providers depend on the host platform. Treating Foundry Local as just another Linux container is a technical risk.

## Decision
For MVP, Foundry Local runs on the host machine.
The ASP.NET Core API container calls it through `FOUNDRY_LOCAL_ENDPOINT`.

## Consequences
Positive:
- reduces GPU/container complexity;
- preserves Microsoft Foundry Local direction;
- keeps the rest of the system Dockerized;
- allows replacement later with SDK/in-process integration.

Negative:
- the stack is not 100% self-contained in Docker;
- setup requires a host-level Foundry Local install/service;
- endpoint discovery must be handled.

## Follow-up
Create a later spike for:
- in-process Foundry Local integration in a Windows-hosted API;
- Linux container feasibility;
- alternative local runtime adapter only for development fallback.
