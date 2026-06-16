# PRD - Inclusio AI

## 1. Obiettivo prodotto

Realizzare una piattaforma AI locale che aiuti famiglie di studenti con disabilità o bisogni educativi complessi a orientarsi in procedure scolastiche e documentali, con risposte basate su fonti e workflow agentici.

## 2. Persona principali

### Genitore disorientato

Ha ricevuto una segnalazione dalla scuola o nota difficoltà del figlio. Non sa se procedere con valutazione, a chi rivolgersi, quali documenti servono.

### Genitore con certificazione appena ottenuta

Ha documentazione ASL/CIS/verbali ma non sa come tradurli in passi concreti verso la scuola.

### Genitore con PEI già redatto

Vuole capire se gli strumenti, facilitazioni, misure e ore previste sono comprensibili, coerenti e verificabili.

### Famiglia in conflitto con ente/scuola

Ore di sostegno, OEPAC o assistenza alla comunicazione inferiori rispetto ai bisogni indicati; serve capire come formalizzare richieste e dove trovare supporto.

## 3. Requisiti funzionali

### RF1 - Intake guidato

Il sistema deve raccogliere la situazione con domande progressive, evitando domande inutilmente sensibili.

Output minimo:

- fase del percorso;
- tipo di problema;
- documenti disponibili;
- ente coinvolto;
- urgenza;
- prossimo passo.

### RF2 - Classificazione caso

Il sistema deve riconoscere almeno questi scenari:

- difficoltà iniziale e famiglia non ancora convinta della valutazione;
- valutazione/iter ASL non avviato;
- certificazione ottenuta dopo le scadenze scolastiche;
- CIS mancante o in attesa;
- PEI da comprendere;
- ore sostegno inferiori a quanto richiesto;
- OEPAC inferiore a quanto indicato;
- assistenza alla comunicazione/CAA insufficiente;
- GLO da preparare;
- GLI/organizzazione inclusione da comprendere;
- necessità di accesso agli atti;
- ricerca associazioni/sportelli.

### RF3 - RAG normativo e procedurale

Il sistema deve interrogare Qdrant e restituire fonti con:

- titolo;
- tipo fonte;
- data/versione;
- estratto rilevante;
- livello di affidabilità;
- link o riferimento documentale;
- ambito territoriale.

### RF4 - Analisi documentale PEI/CIS/GLO

Il sistema deve estrarre e rendere comprensibili:

- ore richieste o indicate;
- figure previste;
- obiettivi;
- strumenti compensativi;
- misure dispensative;
- facilitazioni;
- assistenza autonomia/comunicazione;
- elementi mancanti o da chiarire.

### RF5 - Piano d'azione

Per ogni caso il sistema deve produrre un action plan:

- documenti da verificare;
- domande da fare;
- destinatario corretto;
- bozza richiesta;
- tempi indicativi solo se supportati da fonte;
- suggerimento di supporto esterno quando necessario.

### RF6 - Generatore lettere

Il sistema deve creare bozze di:

- richiesta convocazione GLO;
- richiesta chiarimenti al dirigente;
- richiesta accesso agli atti;
- richiesta verifica ore sostegno;
- richiesta verifica OEPAC/CAA;
- richiesta incontro scuola-famiglia-terapisti;
- richiesta documentazione mancante.

Le bozze devono essere modificabili e non devono contenere minacce legali automatiche.

### RF7 - Preparazione GLO

Il sistema deve produrre:

- checklist documenti;
- domande da porre;
- punti da chiarire;
- sintesi neutra da portare all'incontro.

### RF8 - Ricerca associazioni

Il sistema deve suggerire associazioni e sportelli solo da fonti verificate e aggiornabili.

## 4. Requisiti non funzionali

- Locale-first.
- Audit delle fonti.
- Privacy by design.
- Tempi risposta accettabili su RTX 3060 12 GB.
- Risposte deterministiche per workflow critici dove possibile.
- Valutazione automatica anti-allucinazione.
- Logging senza dati identificativi se non necessario.

## 5. MVP

MVP v1:

1. Intake guidato testuale.
2. Case router su 10 scenari.
3. Qdrant con knowledge base seed.
4. Risposta con fonti.
5. Generatore bozze richieste.
6. Analizzatore PEI/CIS base.
7. Safety review finale.

## 6. Criteri di accettazione MVP

- L'utente può descrivere un caso in linguaggio naturale.
- Il sistema riconosce lo scenario prevalente.
- Il sistema produce piano d'azione comprensibile.
- Ogni affermazione normativa rilevante è collegata a fonti.
- Il sistema segnala incertezza quando mancano dati o fonti.
- Il sistema non fornisce consulenza legale personalizzata.
- I documenti caricati restano locali.
