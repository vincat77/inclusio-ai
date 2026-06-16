# ADR-001 - Stack locale Microsoft-first

## Stato
Accettata.

## Decisione
Usare Foundry Local come runtime LLM locale, Semantic Kernel come orchestratore, Qdrant come vector database e PostgreSQL come database strutturato.

## Motivazione

- dati sensibili di minori;
- necessità di esecuzione locale;
- integrazione con ecosistema .NET;
- possibilità di orchestrare agenti e tool;
- RAG robusto con Qdrant.

## Conseguenze

- occorre definire adapter Foundry Local;
- occorre verificare modelli disponibili/locali;
- occorre pipeline embedding locale;
- Qdrant resta componente centrale del retrieval.
