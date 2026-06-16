# Agentic Architecture - Inclusio AI

## Principio architetturale

Il sistema non deve affidare la risposta a un solo LLM.
Deve usare agenti specializzati, workflow deterministici e validazione finale.

Pattern:

```text
Input famiglia
  -> Intake Agent
  -> Case Router Agent
  -> Agent swarm specialistico
  -> Planner Agent
  -> Safety & Legal Review Agent
  -> Risposta finale con fonti
```

## Agenti BMAD di progettazione

| Agente BMAD | Uso nel progetto |
|---|---|
| Analyst | raccoglie scenari, problemi, casi reali |
| PM | mantiene PRD, priorità, MVP, backlog |
| Architect | definisce architettura AI locale e decisioni |
| UX Designer | disegna percorso guidato famiglia |
| Technical Writer | produce documentazione comprensibile |
| Developer | implementa solo dopo GO_BUILD |

## Agenti runtime del prodotto

### 1. Family Intake Agent

Scopo: capire la situazione senza interrogatorio tecnico.

Input:

- racconto libero;
- eventuali documenti caricati;
- pochi dati contestuali non identificativi.

Output:

- `FamilyCaseDraft`;
- fase del percorso;
- documenti presenti/mancanti;
- confidenza di classificazione.

### 2. Case Router Agent

Scopo: classificare il caso e decidere quali agenti attivare.

Categorie iniziali:

- valutazione iniziale;
- certificazione/CIS;
- PEI;
- sostegno;
- OEPAC;
- CAA;
- GLO;
- relazioni scuola-famiglia;
- associazioni/supporto;
- accesso agli atti.

### 3. Normative Research Agent

Scopo: recuperare fonti normative e procedurali da Qdrant.

Regole:

- mai rispondere solo da memoria LLM;
- usare fonti validate;
- restituire citazioni strutturate;
- segnalare fonte mancante o non aggiornata.

### 4. Procedure Agent

Scopo: trasformare fonti e casi in passi concreti.

Output:

- chi contattare;
- cosa chiedere;
- documenti da allegare;
- quando chiedere supporto esterno.

### 5. Document Analyzer Agent

Scopo: analizzare PEI, CIS, verbali GLO, comunicazioni scuola/comune.

Output:

- elementi estratti;
- incongruenze possibili;
- parti poco chiare;
- domande da porre.

### 6. PEI/CIS Specialist Agent

Scopo: leggere il contenuto educativo/documentale.

Controlla:

- obiettivi;
- strumenti;
- facilitazioni;
- assistenza;
- criteri di verifica;
- coerenza interna;
- comprensibilità per famiglia.

### 7. OEPAC/CAA Specialist Agent

Scopo: gestire casi su autonomia, comunicazione, CAA e assistenza alla comunicazione.

Output:

- fabbisogno indicato;
- risorsa assegnata;
- ente competente da verificare;
- domande e richieste possibili;
- fonti da consultare.

### 8. Association Finder Agent

Scopo: suggerire associazioni e sportelli.

Regole:

- solo record verificati;
- indicare territorio;
- indicare data ultima verifica;
- non promettere gratuità se non verificata.

### 9. Letter Draft Agent

Scopo: generare bozze neutrali e formali.

Non deve:

- minacciare ricorsi automaticamente;
- inventare riferimenti;
- dichiarare fatti non forniti.

### 10. Safety & Legal Review Agent

Scopo: validazione finale.

Blocca o corregge risposte che:

- danno consulenza legale personalizzata;
- diagnosticano;
- promettono esiti;
- citano fonti assenti;
- chiedono dati sensibili non necessari;
- generano tono aggressivo verso la scuola.

### 11. Evaluation Agent

Scopo: testare qualità.

Metriche:

- groundedness;
- citation coverage;
- comprensibilità;
- correttezza workflow;
- safety compliance;
- retrieval precision.

## Handoff tra agenti

```text
Family Intake Agent
  produce FamilyCaseDraft

Case Router Agent
  produce CaseClassification

Specialist Agents
  producono EvidencePack e Finding

Planner Agent
  produce ActionPlan

Safety Agent
  produce ReviewedAnswer
```

## Orchestrazione Semantic Kernel

Semantic Kernel agisce come:

- registry di plugin/tool;
- orchestratore agenti;
- bridge verso Foundry Local;
- bridge verso Qdrant;
- bridge verso MCP;
- executor dei workflow.

## MCP tool boundary

MCP è usato per strumenti controllati:

- ricerca documenti locali;
- parsing documenti;
- Qdrant search;
- generazione bozze;
- export documentale;
- audit log;
- dizionario/glossario.

## Risposta finale standard

```text
Situazione rilevata

Documenti da verificare

Possibili passi

Bozza o domande utili

Fonti usate

Quando chiedere supporto esterno

Nota: questo è orientamento informativo, non consulenza legale o sanitaria.
```
