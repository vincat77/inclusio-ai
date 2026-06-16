# Roadmap and Backlog

## Roadmap

### Fase A - Architettura e conoscenza

- Validare dominio.
- Definire fonti ufficiali.
- Definire collezioni Qdrant.
- Definire workflow agentici.
- Definire policy sicurezza.

### Fase B - MVP locale

- UI intake guidato.
- Case router.
- Qdrant retrieval.
- Foundry Local adapter.
- Semantic Kernel orchestration.
- Generatore bozze.
- Safety review.

### Fase C - Document intelligence

- Upload PEI/CIS/GLO.
- Estrazione fatti.
- Report comprensibile.
- Preparazione GLO.

### Fase D - Associazioni e territorio

- Database associazioni.
- Verifica fonti.
- Ricerca per regione/provincia.

### Fase E - Evaluation e hardening

- Dataset test.
- Report automatici.
- Red-team prompt.
- Revisione con esperti.

## Epiche MVP

### EPIC 1 - Intake famiglia

Story:

- come famiglia voglio raccontare il problema in modo libero;
- come sistema voglio trasformare il racconto in uno scenario;
- come famiglia voglio sapere quali documenti servono.

### EPIC 2 - RAG normativo

Story:

- come sistema voglio cercare fonti in Qdrant;
- come famiglia voglio vedere le fonti usate;
- come revisore voglio sapere se la risposta è fondata.

### EPIC 3 - Case router

Story:

- classificare sostegno/OEPAC/CAA/PEI/CIS/GLO;
- attivare agenti specialistici;
- restituire action plan.

### EPIC 4 - Generatore richieste

Story:

- creare richiesta chiarimenti;
- creare richiesta accesso atti;
- creare richiesta convocazione GLO;
- creare richiesta verifica ore.

### EPIC 5 - Safety review

Story:

- bloccare risposte legali improprie;
- verificare citazioni;
- ridurre tono accusatorio;
- proteggere dati sensibili.

### EPIC 6 - Analisi documentale

Story:

- caricare PEI/CIS;
- estrarre ore/figure/strumenti;
- produrre report per famiglia;
- evidenziare domande per GLO.

## Definition of Done architetturale

- Ogni modulo ha scopo e confini.
- Ogni agente ha input/output.
- Ogni workflow ha stato iniziale/finale.
- Ogni claim normativo richiede fonte.
- Esiste policy di safety.
- Esiste piano evaluation.
- Esiste `project-context.md` per Codex.
