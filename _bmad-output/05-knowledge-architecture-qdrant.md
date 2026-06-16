# Knowledge Architecture - Qdrant RAG

## Obiettivo

Creare una knowledge base locale, tracciabile e citabile per risposte su inclusione scolastica.

## Principio

Non una sola collection generica.
Usare collection specializzate con payload ricchi e filtri.

## Collection Qdrant

### 1. normativa

Contenuto:

- Legge 104/1992;
- decreti attuativi;
- linee guida ministeriali;
- note ministeriali;
- documenti ufficiali regionali/comunali validati.

Payload:

```json
{
  "source_id": "norm-001",
  "title": "...",
  "source_type": "legge|decreto|nota|linea_guida",
  "jurisdiction": "nazionale|regionale|comunale",
  "region": "...",
  "year": 1992,
  "article": "...",
  "valid_from": "YYYY-MM-DD",
  "valid_to": null,
  "reliability": "official",
  "url": "...",
  "chunk_index": 0,
  "text": "..."
}
```

### 2. procedure

Contenuto:

- come richiedere valutazione;
- come chiedere GLO;
- come leggere PEI;
- come richiedere accesso agli atti;
- cosa fare per certificazione tardiva;
- cosa verificare per ore sostegno, OEPAC, CAA.

Payload:

```json
{
  "procedure_id": "proc-001",
  "scenario": "certificazione_tardiva",
  "actor": "famiglia|scuola|comune|asl|usr",
  "step_order": 1,
  "required_documents": ["..."],
  "recommended_action": "...",
  "source_ids": ["norm-001"]
}
```

### 3. faq_famiglie

Domande reali, risposte validate, linguaggio semplice.

### 4. pei_guidelines

Linee guida per comprendere PEI, obiettivi, facilitazioni, strumenti, criteri.

### 5. oepac_caa

Informazioni su autonomia, comunicazione, CAA, assistenza alla comunicazione, competenze territoriali, criticità.

### 6. sostegno

Casi su ore, deroga, assegnazioni, comunicazioni scuola/USR.

### 7. giurisprudenza

Sentenze e provvedimenti solo se curati da fonte affidabile.

Payload extra:

```json
{
  "court": "...",
  "date": "...",
  "case_topic": "sostegno|oepac|caa",
  "outcome_summary": "...",
  "not_general_advice": true
}
```

### 8. associazioni

Associazioni, sportelli, supporto legale/sociale.

Campi critici:

```json
{
  "name": "...",
  "territory": "nazionale|regionale|provinciale|comunale",
  "services": ["orientamento", "supporto_legale", "sportello"],
  "free_legal_support_verified": false,
  "last_verified_at": "YYYY-MM-DD",
  "verification_source": "..."
}
```

### 9. modelli_lettere

Template approvati per richieste formali.

### 10. casi_reali_anonimizzati

Casi reali privi di dati identificativi.

Obiettivo: retrieval per similarità situazionale, non uso come fonte normativa.

## Strategia di chunking

| Tipo documento | Chunk suggerito |
|---|---|
| Normativa | articolo/comma/sezione breve |
| Linee guida | paragrafo + heading |
| FAQ | domanda/risposta intera |
| Procedure | singolo step |
| Sentenze | massima/tema/fatto/esito, separati |
| PEI anonimi | sezione PEI, mai documento intero |

## Embedding

Requisiti:

- multilingua italiano;
- buone prestazioni locali;
- dimensione compatibile con Qdrant;
- consistenza tra indicizzazione e ricerca.

Modelli candidati:

- embedding locale tramite Foundry Local se disponibile nel catalogo;
- in alternativa bridge locale dedicato;
- evitare cloud embedding per dati sensibili.

## Retrieval pipeline

```text
Query famiglia
  -> query rewriting controllato
  -> classificazione scenario
  -> embedding
  -> ricerca Qdrant su collection rilevanti
  -> filtro metadata
  -> reranking locale opzionale
  -> EvidencePack
  -> risposta con citazioni
```

## Filtri obbligatori

- territorio;
- tipo fonte;
- data validità;
- affidabilità;
- scenario;
- destinatario/ente coinvolto.

## EvidencePack

Ogni agente specialistico deve produrre:

```json
{
  "claim": "...",
  "supporting_sources": ["source_id"],
  "confidence": "low|medium|high",
  "needs_human_review": false
}
```

## Anti-allucinazione

La risposta finale non può contenere una norma, scadenza, obbligo o diritto specifico se non esiste almeno una fonte in `EvidencePack`.
