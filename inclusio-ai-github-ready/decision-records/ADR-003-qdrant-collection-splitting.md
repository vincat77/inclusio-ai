# ADR-003 - Qdrant con collection specializzate

## Stato
Accettata.

## Decisione
Usare più collection Qdrant invece di una collection unica.

## Motivazione
Normativa, procedure, associazioni, casi anonimi e template hanno livelli di affidabilità diversi. Separarli consente filtri, safety e citation policy più precise.

## Conseguenze

- più complessità ingestion;
- migliore precisione retrieval;
- possibilità di usare policy diverse per fonte.
