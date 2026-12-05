# Standard editoriale e tracciabilità delle banche quiz

## Stato e scopo

Questo documento definisce i criteri minimi per trasformare le banche attuali in contenuti didattici verificabili. Si applica esclusivamente ai due ambienti del sito:
- Arma dei Carabinieri (`carabinieri`)
- Guardia di Finanza (`finanza`)

Non autorizza scritture automatiche sul database live, non certifica le domande già presenti e non sostituisce la revisione editoriale.

## 1. Gerarchia delle fonti

Usare la fonte più vicina possibile al fatto chiesto, in questo ordine:

1. **Normativa vigente**: Normattiva e Gazzetta Ufficiale per leggi, decreti, regolamenti e articoli. Registrare l'articolo e, se necessario, comma/lettera; controllare la versione vigente alla data della revisione.
2. **Fonti istituzionali del Corpo**: siti ufficiali Carabinieri e Guardia di Finanza per organizzazione, compiti, reparti, storia istituzionale e servizi.
3. **Amministrazioni competenti**: Ministero dell'Interno, Ministero dell'Economia e delle Finanze, Ministero della Difesa, MIT, Agenzia delle Entrate, ADM e altre amministrazioni titolari della materia.
4. **Documentazione tecnica primaria**: manuali o schede ufficiali del costruttore per dati tecnici di un modello/anno preciso. Non usare schede commerciali di rivenditori per caratteristiche decisive.
5. **Fonti secondarie**: ammesse soltanto per orientare la ricerca; non sono sufficienti da sole a convalidare una risposta.

Fonti iniziali di riferimento:
- Carabinieri, organizzazione: https://www.carabinieri.it/chi-siamo/oggi/organizzazione
- Carabinieri, organigramma: https://www.carabinieri.it/in-vostro-aiuto/amm-trasp/amm-trasp-cc/organizzazione/articolazione-degli-uffici/organigramma
- Guardia di Finanza, reparti: https://www.gdf.gov.it/it/chi-siamo/organizzazione/reparti
- Guardia di Finanza, reparti operativi: https://www.gdf.gov.it/it/chi-siamo/organizzazione/reparti/reparti-operativi
- Codice di procedura penale (D.P.R. 447/1988): https://www.normattiva.it/eli/id/1988/10/24/088G0492/CONSOLIDATED
- Compiti della Guardia di Finanza (D.Lgs. 68/2001): https://www.normattiva.it/atto/caricaDettaglioAtto?atto.codiceRedazionale=001G0124&atto.dataPubblicazioneGazzetta=2001-03-26&bloccoAggiornamentoBreadCrumb=true&dataVigenza=01%2F01%2F2025&generaTabId=true&qId=&tabID=&tipoDettaglio=singolavigenza&title=lbl.dettaglioAtto

Questi collegamenti sono un punto di partenza, non una citazione sufficiente per qualunque domanda. Ogni quesito deve indicare il passaggio puntuale che sostiene la risposta.

## 2. Requisiti di ogni quesito

Un quesito può essere pubblicato solo se supera tutti i controlli seguenti:

- Un solo obiettivo conoscitivo, formulato in modo preciso e non ambiguo.
- Quattro opzioni plausibili, distinte e grammaticalmente omogenee.
- Un solo indice di risposta corretta, zero-based, compreso tra 0 e 3.
- Spiegazione specifica: chiarisce perché la risposta è corretta e corregge l'equivoco più probabile. Vietate frasi passe-partout.
- Fonte HTTPS accessibile e pertinente al singolo fatto.
- Nota fonte di almeno 40 caratteri, con articolo/paragrafo/sezione o passaggio preciso e indicazione della versione/data quando la norma può cambiare.
- Data di verifica editoriale e stato della revisione registrati nel flusso di lavoro.
- Nessun dato operativo riservato, procedura non pubblica o dettaglio che non sia necessario alla finalità didattica.

Una fonte generica sulla home page di un Corpo non giustifica una domanda su una specifica competenza. Una nota come “fonte istituzionale” non è una citazione puntuale.

## 3. Distinzione tra i due Corpi

Le banche devono rimanere separate per Corpo e per reparto. Non si può copiare la stessa domanda in undici reparti cambiando soltanto il nome, né trasferire automaticamente quesiti Carabinieri nella Finanza.

La materia comune (ad esempio principi costituzionali o norme processuali) può comparire in entrambi gli ambienti solo quando la domanda è realmente pertinente a entrambi. In tal caso la duplicazione deve essere dichiarata nel registro editoriale e motivata; non conta come nuovo quesito ai fini dell'obiettivo dei 7.000 prompt distinti.

Le domande sulla Guardia di Finanza devono riflettere le sue competenze economico-finanziarie, tributarie, doganali, di polizia giudiziaria e aeronavali nei limiti delle fonti applicabili. Non trasformare i suoi scenari in una copia di quelli di pattuglia stradale dell'Arma.

## 4. Cataloghi e tassonomia dei reparti

Il requisito di 11 voci per Corpo è un vincolo del catalogo didattico del prodotto, non la prova che i due Corpi abbiano undici reparti ufficiali equivalenti o una gerarchia organizzativa identica.

L'organizzazione ufficiale dei Carabinieri distingue, tra l'altro, componenti territoriali, addestrative, mobili/specializzate e forestali/ambientali/agroalimentari. La Guardia di Finanza descrive comandi territoriali, speciali e aeronavali, organi esecutivi, istituti di istruzione e strutture di supporto. Le categorie non sono intercambiabili.

Prima di attivare una voce:
- specificare se rappresenta un comando, una componente, una specialità, un istituto o un'area tematica didattica;
- indicare l'eventuale dipendenza gerarchica da un'altra struttura;
- evitare di presentare una componente subordinata come comando autonomo;
- associare quiz soltanto se esiste un ambito didattico autonomo e documentabile;
- far verificare la denominazione e la dipendenza su fonte istituzionale aggiornata.

In particolare, il Comando Carabinieri per la Tutela Agroalimentare non deve essere presentato come livello gerarchico parallelo al CUFAA senza esplicitare la relazione di dipendenza indicata dalla fonte istituzionale. Il catalogo di ripristino attualmente nel branch contiene questa sovrapposizione potenziale: la relativa migrazione resta sospesa e richiede revisione prima di qualsiasi applicazione.

## 5. Banche dei mezzi didattici

Ogni mezzo deve essere identificato con modello, versione/allestimento e, quando rilevante, anno o serie. Non generalizzare una caratteristica tecnica a tutte le varianti dello stesso nome commerciale.

Per ogni mezzo:
- 30 quesiti di fisica;
- 40 quesiti tecnici;
- 30 quesiti di normativa/circolazione;
- 100 quesiti effettivamente distinti nella singola banca;
- fonte del costruttore per le caratteristiche tecniche e fonte normativa per le regole stradali;
- nessuna specifica dedotta da immagini o da schede non ufficiali.

Le domande sui mezzi navali devono usare terminologia nautica corretta e fonti specifiche dell'unità/classe. Non applicare automaticamente ai mezzi navali la ripartizione o i concetti propri dei veicoli terrestri, salvo che il quesito riguardi una norma effettivamente comune.

## 6. Unicità e obiettivo dei 7.000 quesiti

Il numero di righe nel database non equivale al numero di quesiti unici.

Per ogni inserimento:
1. normalizzare il testo (minuscole, spazi, punteggiatura e forme equivalenti);
2. confrontare il prompt con tutte le banche dei due Corpi;
3. bloccare duplicati esatti;
4. sottoporre a revisione i quasi-duplicati semantici: cambiare parole o ordine delle opzioni non crea un nuovo quesito;
5. assegnare una categoria e un obiettivo formativo;
6. conteggiare il quesito nel totale solo dopo la revisione della fonte e della risposta.

Il target di 7.000 è un obiettivo di contenuto approvato e distinto globalmente, non un target da raggiungere con placeholder, parafrasi artificiali o repliche per reparto.

## 7. Controlli di rilascio

Un quesito è **BOZZA** finché non è stato verificato da un revisore. È **APPROVATO** soltanto quando fonte, nota, risposta, spiegazione, opzioni e unicità sono state controllate. I quesiti senza fonte puntuale non devono essere serviti dai motori quiz.

Prima di ogni rilascio eseguire:
- controllo di completezza fonte per ogni banca;
- controllo di quattro opzioni e indice risposta;
- controllo di duplicati esatti e semantici;
- controllo della specificità delle spiegazioni;
- verifica della normativa vigente;
- verifica della separazione tra Corpo/reparto;
- test dei motori quiz e della gestione degli errori.

Le diagnostiche SQL sono read-only. Nessuna migrazione o distribuzione deve essere eseguita finché la cronologia Supabase non è stata riconciliata e i quesiti non superano i criteri editoriali.

## 8. Priorità operative emerse dall'audit

1. Ricostruire banche generali Carabinieri e Finanza con fonte puntuale su ogni quesito.
2. Separare realmente le undici banche Finanza: attualmente riutilizzano gli stessi 100 prompt.
3. Riscrivere prompt modello e spiegazioni generiche nelle banche Carabinieri.
4. Bonificare duplicati tra le banche dei mezzi e completare le note fonte mancanti.
5. Validare la tassonomia degli undici elementi Carabinieri prima di applicare la migrazione di catalogo.
6. Riconciliare la storia delle migrazioni remote prima di qualsiasi modifica allo schema live.
