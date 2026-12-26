# Addendum operativo — 2026-12-26

## Verifiche aggiuntive e correzioni di precisione

### GitHub
- PR #4: confermata **MERGED** il 2026-12-04. Non va riaperta né unita di nuovo.
- PR #5: ancora **OPEN / DRAFT**; il body conferma che il rilascio resta subordinato a contenuti, migrazioni e test.
- Branch `feat/expansione-sei-corpi` confrontato con `main`: **280 commit avanti, 17 indietro**, stato `diverged`; merge base `1653dda0fd11d836731c694e3cac7832b117b4c8`.
- Sul commit del report `49ce3cecd6d8e664f91883762ea32d1f16a6ad2f` non risultano workflow né per evento push né pull_request.
- `package-lock.json` non è presente al percorso interrogato (404); non rimuovere dipendenze senza prima definire e testare la strategia di lockfile.
- `package.json` e workflow Android restano ancora Android/Capacitor.
- `corps-config.js` contiene soltanto i due Corpi e dichiara 11 reparti per ciascuno; il database live ne ha però soltanto 4 attivi per Carabinieri e 11 per Finanza.

### Supabase — conteggi indipendenti aggiornati
Il controllo SQL ha confermato 2.500 righe attive e **829 prompt globalmente distinti** (normalizzazione di spazi e maiuscole). I conteggi per tabella sono:
- generale: 200 righe / 200 distinti;
- reparto: 1.506 righe / 506 distinti;
- veicoli: 1.600 righe / 430 distinti.

I conteggi per reparto hanno precisato il problema:
- Carabinieri: 4 reparti attivi, ciascuno con 100 righe e 100 prompt distinti nel proprio reparto.
- Finanza: 11 reparti attivi, ciascuno con 100 righe e 100 prompt distinti nel proprio reparto; tuttavia il totale Finanza della tabella reparto è 1.100 righe ma soltanto 100 prompt distinti globalmente nella famiglia. Quindi i medesimi 100 quesiti sono riutilizzati fra reparti.
- La famiglia veicoli ha 8 mezzi, ciascuno con 100 prompt distinti e ripartizione esatta 30 fisica / 40 tecnica / 30 normativa; i prompt sono però ripetuti tra mezzi.

Fonti veicolo incomplete per mezzo (URL HTTPS assente e/o nota fonte sotto 40 caratteri):
- Carabinieri: Defender 36, Iveco 38, Jeep 42, Subaru 42.
- Finanza: BSO 139 59, Bigliani VIII 54, Di Bartolo 53, Monti 55.
Totale: 379 record da revisionare.

Controlli strutturali (quattro opzioni, indice 0–3, spiegazione almeno 40 caratteri):
- Quiz generali: Carabinieri 0 non validi; Finanza 7 non validi.
- Quiz reparto: Carabinieri 3 non validi; Finanza 77 non validi.

### Migrazioni, funzioni, sicurezza
- Registro remoto: 80 migrazioni, da `20261106220910` a `20261204114433`.
- Le colonne fonte sono assenti da `quiz_questions` e `department_questions`; presenti nella banca veicoli.
- 14 Edge Functions risultano attive; nessuna è stata distribuita in questa esecuzione.
- Advisor: warning `auth_leaked_password_protection`; health checks completi.
- La documentazione Supabase aggiornata conferma che Leaked Password Protection usa Pwned Passwords API e richiede piano Pro o superiore: https://supabase.com/docs/guides/auth/password-security
- Log ultime 24 ore: 72 PgBouncer e 9 PostgreSQL; nessuna sorgente Edge/Auth nel riepilogo.

## Modifiche in questa esecuzione
- Aggiunto `supabase/diagnostics/release-gates-two-corps.sql` (solo SELECT).
- Aggiunto `docs/VERIFICA_2026-12-26.md`.
- Questo addendum registra i conteggi per reparto/mezzo e lo stato GitHub aggiornato.
- Nessun DDL, seed, modifica a utenti, credenziali, membership o progressi; nessun deploy o merge.

## Prossimi passi
1. Ottenere e fissare l'HEAD esatto della PR #5 e del branch storico; evitare rebase/force push finché il diff non è revisionato.
2. Riconciliare tutti gli 80 record remoti con la directory SQL del branch e individuare migrazioni locali non applicate, duplicate o rinominate.
3. Scrivere le 7 banche reparto Carabinieri mancanti e rendere indipendenti le banche Finanza; ogni contenuto deve avere fonte puntuale e revisione.
4. Correggere i 379 metadati fonte veicolo e i 87 record generali/reparto strutturalmente non validi; controllare anche duplicati e qualità semantica.
5. Portare il corpus a 7.000 prompt globalmente distinti, senza contare scenari del codice o duplicati come righe di banca dati.
6. Rimuovere Android/Capacitor solo dopo audit di tutti gli import e test web; introdurre lockfile riproducibile.
7. Test E2E autenticati e cross-Corpo, quindi CI sul commit finale e verifica Pages desktop/mobile.

**Gate rilascio: BLOCCATO.**
