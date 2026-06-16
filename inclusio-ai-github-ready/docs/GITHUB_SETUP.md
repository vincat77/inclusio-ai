# Setup GitHub

## Creazione repository remoto

Con GitHub CLI:

```bash
gh auth login
gh repo create inclusio-ai --private --source=. --remote=origin --push
```

Oppure manualmente:

```bash
git init -b main
git add .
git commit -m "Initial BMAD architecture for Inclusio AI"
git remote add origin git@github.com:<OWNER>/inclusio-ai.git
git push -u origin main
```

## Repository consigliato

Impostazioni consigliate:

- repository privato nella fase iniziale;
- branch principale: `main`;
- protezione branch dopo il primo push;
- pull request obbligatorie;
- secret scanning attivo;
- GitHub Advanced Security se disponibile;
- niente documenti reali di famiglie/minori.

## Uso con Codex

Aprire il repository e partire da:

```text
AGENTS.md
_bmad-output/project-context.md
codex-prompts/05-run-bmad-technical-validation.md
```
