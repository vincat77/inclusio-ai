# Workflow - Case Intake to Action Plan

## Scopo
Trasformare il racconto della famiglia in un piano d'azione informativo.

## Passi

1. Family Intake Agent crea `FamilyCaseDraft`.
2. Case Router Agent crea `CaseClassification`.
3. Normative Research Agent recupera EvidencePack.
4. Specialist Agents producono Findings.
5. Planner compone `ActionPlan`.
6. Letter Draft Agent produce eventuale bozza.
7. Safety Review Agent approva/corregge.
8. UI mostra risposta con fonti.

## Output
`ActionPlan` + risposta famiglia.
