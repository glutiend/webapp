// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

const String ppIt = r'''
## Privacy Policy di GlutiEnd

**Versione:** 2.0
**Data di entrata in vigore:** 23 dicembre 2026
**Data di ultimo aggiornamento:** 23 dicembre 2026

---

La presente Privacy Policy descrive le modalità di trattamento dei dati personali effettuato attraverso l'applicazione mobile e web **GlutiEnd**, sviluppata nel rispetto del **Regolamento (UE) 2016/679 (GDPR)**, del **Codice in materia di protezione dei dati personali (D.Lgs. 196/2003, come modificato dal D.Lgs. 101/2018)** e dei provvedimenti del Garante per la protezione dei dati personali e dell'EDPB applicabili.

---

# Finalità dell'applicazione

GlutiEnd è un'applicazione che consente agli utenti di consultare informazioni relative ai prodotti alimentari mediante la scansione dei codici a barre, con particolare attenzione alle esigenze delle persone affette da celiachia o intolleranza al lattosio.

L'applicazione permette inoltre agli utenti di configurare specifiche preferenze alimentari, ricevere indicazioni basate su filtri informativi preimpostati, scaricare cataloghi locali per l'utilizzo offline, partecipare alla community interna attraverso la condivisione di segnalazioni relative ai prodotti e, per gli utenti autenticati, contribuire al database pubblico collaborativo **Open Food Facts** ([https://world.openfoodfacts.org](https://world.openfoodfacts.org)).

**Fonti dati e licenze di Open Food Facts**

GlutiEnd consulta i dati dei prodotti alimentari e consente di inviare nuovi contributi al progetto **Open Food Facts**, associazione senza scopo di lucro francese (*Loi 1901*), che rende disponibili i contenuti secondo tre licenze aperte distinte:

* **Open Database License (ODbL 1.0)** per il database nel suo complesso (con obblighi di attribuzione e condivisione alle stesse condizioni, *Share-Alike*);
* **Database Contents License (DbCL 1.0)** per i singoli contenuti testuali e strutturati del database;
* **Creative Commons Attribution-ShareAlike 3.0 (CC BY-SA 3.0)** per le fotografie dei prodotti inviate dai contributori.

**Importante – Limitazione di responsabilità**

Le informazioni fornite da GlutiEnd hanno esclusivamente finalità informative e di supporto all'utente.

L'applicazione **non costituisce un dispositivo medico**, **non fornisce consulenze mediche**, **non ha valore diagnostico o terapeutico** e **non produce effetti o valutazioni aventi valore legale**.

Le informazioni visualizzate non sostituiscono in alcun modo:

* il parere di un medico o di altro professionista sanitario qualificato;
* la consultazione delle etichette ufficiali dei prodotti alimentari;
* le informazioni fornite direttamente dal produttore.

Le valutazioni generate dall'applicazione si basano esclusivamente sui dati disponibili nel database (provenienti da Open Food Facts e dalle segnalazioni della community) e sulle impostazioni configurate dall'utente e potrebbero non riflettere variazioni nella composizione dei prodotti, aggiornamenti delle ricette da parte dei produttori, errori di inserimento collaborativo o informazioni non disponibili.

L'utente è sempre tenuto a verificare autonomamente la composizione e l'etichettatura dei prodotti prima del consumo.

---

# 1. Titolare del Trattamento

Il Titolare del Trattamento dei dati personali è:

**Emanuele Ciotola**

E-mail:
**supporto-glutiend@googlegroups.com**

Per qualsiasi richiesta relativa al trattamento dei dati personali o all'esercizio dei diritti previsti dal GDPR e dal Codice Privacy italiano è possibile contattare il Titolare al suddetto indirizzo.

---

# 2. Tipologie di dati trattati

L'applicazione tratta esclusivamente i dati necessari al proprio funzionamento, alla sicurezza tecnica e all'erogazione delle funzionalità offerte, secondo il principio di minimizzazione (art. 5, par. 1, lett. c GDPR).

## 2.1 Utenti anonimi

Quando GlutiEnd viene utilizzata senza effettuare l'accesso, i dati personali dell'utente e le preferenze configurate rimangono esclusivamente sul dispositivo e vengono memorizzati localmente tramite **SharedPreferences** (o *LocalStorage* su Web).

Tra questi rientrano:

* cronologia delle scansioni;
* impostazioni dell'applicazione e preferenza del catalogo offline;
* preferenze relative alle funzionalità alimentari e sanitarie selezionate dall'utente.

Tali dati personali **non vengono trasmessi ai server del Titolare**.

Gli utenti anonimi **non possono** inviare nuovi prodotti né caricare fotografie su Open Food Facts tramite l'applicazione; possono esclusivamente consultare i prodotti, utilizzare le funzioni locali/offline e consultare, inviare o votare segnalazioni testuali interne alla community (associate al solo `uid` tecnico di sessione anonima su Cloud Firestore e soggette a misure tecniche di protezione anti-spam).

Le segnalazioni pubblicate nella community possono contenere esclusivamente:

* informazioni relative all'alimento o prodotto segnalato;
* eventuali note inserite dall'utente;
* il motivo della segnalazione.

L'identità dell'utente che effettua la segnalazione, inclusi **nome, cognome, indirizzo e-mail o altri dati identificativi**, **non viene mai resa pubblica né associata visibilmente alla segnalazione in nessuna circostanza**.

Anche le segnalazioni effettuate da altri utenti possono essere consultate dagli utilizzatori dell'applicazione, indipendentemente dall'autenticazione.

---

## 2.2 Utenti autenticati

L'utente può autenticarsi mediante **Firebase Authentication** utilizzando un account:

* Google;
* Facebook.

A seguito dell'autenticazione vengono acquisiti dal provider i dati necessari all'identificazione dell'utente, che possono comprendere:

* nome;
* cognome;
* indirizzo e-mail;
* numero di telefono, ove disponibile o associato al profilo utilizzato per l'autenticazione.

A tali informazioni viene associato un identificativo univoco dell'utente (**User ID / `uid`**).

GlutiEnd non accede alle credenziali di autenticazione dell'utente, quali password o strumenti equivalenti, e non tratta tali informazioni.

Solo gli utenti autenticati possono usufruire della sincronizzazione cloud su più dispositivi, della gestione account e della funzione di contribuzione di nuovi prodotti e fotografie verso Open Food Facts.

---

## 2.3 Dati memorizzati nel database cloud

Per gli utenti autenticati vengono memorizzati su **Cloud Firestore**, associati all'identificativo dell'utente (`uid`):

* cronologia delle scansioni;
* elenco delle segnalazioni inviate;
* voti espressi sulle segnalazioni della community e metadati tecnici minimi necessari al funzionamento delle regole di sicurezza e alle misure anti-spam;
* impostazioni relative alle preferenze alimentari:
  * Avvertimento Additivi;
  * Filtro Rigido Contaminazioni;
  * Intolleranza al Lattosio;
  * eventuali impostazioni relative agli avvisi sulle contaminazioni;
* preferenza relativa al *tier* del database offline selezionato (ove sincronizzata sull'account);
* lingua selezionata;
* tema grafico scelto;
* riferimenti tecnici relativi all'accettazione della versione vigente dei documenti legali (Termini e Privacy Policy).

I dati identificativi ottenuti mediante l'autenticazione (nome, cognome, indirizzo e-mail ed eventuale numero di telefono, ove disponibile) sono utilizzati esclusivamente per:

* consentire la gestione dell'account;
* associare correttamente i dati dell'utente al relativo profilo;
* verificare l'identità e i permessi dell'utente nell'accesso ai servizi cloud e alle contribuzioni;
* fornire le funzionalità riservate agli utenti autenticati.

---

## 2.4 Cookie e Tecnologie di Archiviazione Locale

GlutiEnd (sia nella versione Web App che come applicazione Mobile) non utilizza cookie di profilazione, strumenti di tracciamento pubblicitario o sistemi di analytics di terze parti gestiti dal Titolare.

L'applicazione utilizza esclusivamente tecnologie di archiviazione locale strettamente necessarie (come *SharedPreferences* su dispositivi mobili e *LocalStorage / cookie tecnici* su browser) al solo fine di:

* mantenere la sessione utente attiva in modo sicuro tramite Firebase Authentication;
* memorizzare localmente le preferenze dell'utente (es. lingua, tema grafico, tier offline) e la conferma di accettazione della versione vigente dei documenti legali.

Poiché si tratta esclusivamente di strumenti tecnici indispensabili per l'erogazione del servizio richiesto dall'utente, ai sensi della Direttiva ePrivacy, dell'art. 122 del D.Lgs. 196/2003 e dei provvedimenti del Garante per la protezione dei dati personali, non è richiesto il preventivo consenso dell'utente per il loro utilizzo. L'utente viene informato della loro presenza tramite la presente Privacy Policy, senza necessità di banner cookie o documenti separati.

I dati memorizzati localmente rimangono sul dispositivo dell'utente fino alla loro eliminazione o alla disinstallazione dell'applicazione.

---

## 2.5 Database locale per l'utilizzo offline

GlutiEnd consente all'utente di scaricare sul proprio dispositivo una copia locale di dati relativi ai prodotti alimentari, al fine di permettere la consultazione e la scansione dei prodotti anche in assenza di una connessione Internet.

I pacchetti del database offline (**`gluten_free`**, **`euro_core`**, **`america_core`**, **`global_top`**) sono generati a partire dai *dump* pubblici di **Open Food Facts** (distribuiti sotto licenza **ODbL 1.0**) e vengono scaricati tramite **GitHub Releases** (sulla versione Web tramite il proxy **Cloudflare Workers** per ragioni tecniche di instradamento e sicurezza CORS).

Il database offline:

* contiene esclusivamente informazioni relative ai prodotti alimentari e **non contiene dati personali dell'utente**;
* può essere aggiornato o eliminato separatamente dalle Impostazioni dell'applicazione (mentre la semplice pulizia della cache preserva i prodotti salvati nella cronologia dell'utente);
* costituisce una copia statica aggiornata al momento della sua pubblicazione e potrebbe pertanto non riflettere modifiche o aggiornamenti successivi presenti online;
* non associa automaticamente i prodotti consultati offline al profilo personale dell'utente né li utilizza per creare profili comportamentali.

Al ripristino della connessione Internet (e nel rispetto delle preferenze di rete dell'utente), l'applicazione può eseguire una **verifica e sincronizzazione automatica in background** delle informazioni relative ai prodotti scansionati offline, inclusa la gestione di eventuali indicatori di rimozione o obsolescenza (*"lapidi"*) per prodotti non più presenti o non più aggiornati.

---

## 2.6 Dati trattati per la contribuzione prodotti tramite Cloudflare Workers e KV

Quando un utente autenticato sceglie volontariamente di inviare un nuovo prodotto o relative fotografie a **Open Food Facts** tramite la funzionalità dedicata di GlutiEnd, il flusso di dati avviene nel modo seguente:

1. Il dispositivo dell'utente trasmette il **Firebase ID Token**, i dati strutturati del prodotto e le fotografie compresse selezionate al proxy edge **Cloudflare Workers (`glutiend-off-proxy`)**;
2. Il Worker verifica crittograficamente la validità del Firebase ID Token tramite Firebase e legge l'identificativo univoco dell'utente (**`uid`**);
3. **Pseudonimizzazione verso Open Food Facts:** nessun dato identificativo in chiaro (`nome`, `cognome`, `e-mail`, numero di telefono o `uid` Firebase) viene trasmesso a Open Food Facts. Il Worker calcola un identificativo crittografico con *salt* (**`app_uuid = SHA256(uid + salt)`**) e invia il contributo a Open Food Facts utilizzando l'account applicativo dedicato di GlutiEnd (**`OFF_USER_ID`**);
4. **Archiviazione tecnica su Cloudflare KV:** per garantire la sicurezza del servizio e prevenire abusi, vengono memorizzate su **Cloudflare KV** le seguenti chiavi tecniche associate all'`uid` dell'utente:
   * chiave **`rl:<uid>:<data>`**, utilizzata per applicare il limite giornaliero massimo di **10 invii/giorno** per utente;
   * eventuale chiave **`ban:<uid>`**, registrata esclusivamente qualora l'utente venga sospeso dalla funzione di contribuzione per abusi, spam o violazioni dei Termini d'Uso.

**Qualificazione giuridica dell'hash con *salt* (`SHA256(uid + salt)`)**

L'identificativo `app_uuid = SHA256(uid + salt)` costituisce un **dato personale pseudonimizzato ai sensi dell'art. 4, punto 5, del GDPR lato Titolare** — e **non** un dato anonimo assoluto — poiché il Titolare conosce la chiave/*salt* utilizzata e può potenzialmente ri-associare tale identificativo all'`uid` originario e quindi al profilo dell'utente autenticato. L'uso della funzione di hash con *salt* è adottato quale misura di minimizzazione e sicurezza per evitare che i dati identificativi reali dell'utente siano comunicati a Open Food Facts o esposti pubblicamente.

---

## 2.7 Distinzione tra elaborazione locale on-device e trasmissioni verso terzi

Al fine di garantire la massima trasparenza sui flussi informativi, si distinguono rigorosamente le operazioni eseguite esclusivamente sul dispositivo dalle trasmissioni verso infrastrutture o soggetti terzi:

* **Elaborazione esclusivamente locale (on-device):**
  * acquisizione e decodifica dei codici a barre tramite fotocamera;
  * ritaglio prospettico, ridimensionamento e compressione JPEG delle fotografie prima dell'eventuale invio confermato;
  * riconoscimento ottico dei caratteri (**OCR on-device**) sui testi delle etichette tramite `google_mlkit_text_recognition` su Android e iOS (funzionalità disabilitata su Web), con cancellazione immediata del file temporaneo elaborato e senza alcun invio dell'immagine o del testo a servizi OCR cloud;
  * archiviazione locale tramite *SharedPreferences* / *LocalStorage* per utenti anonimi e cache/preferenze tecniche;
  * consultazione del database SQLite offline già scaricato sul dispositivo;
  * lettura del tema di sistema e rilevazione iniziale della lingua del dispositivo.
* **Trasmissioni verso fornitori e terze parti:**
  * **Google Ireland Limited (Firebase Authentication e Cloud Firestore):** gestione account, sessione e sincronizzazione cloud per utenti autenticati, segnalazioni interne, voti e misure anti-spam;
  * **Meta Platforms Ireland Limited / Google Ireland Limited (Social Login):** verifica delle credenziali di autenticazione in qualità di Titolari autonomi (solo in fase di login scelto dall'utente);
  * **Cloudflare, Inc. (Cloudflare Workers e KV):** verifica crittografica del token, instradamento tecnico verso Open Food Facts e GitHub Releases (su Web), applicazione di limiti di invio (`rl:<uid>:<data>`) ed eventuali sospensioni (`ban:<uid>`), trasmissione in transito dei contributi prodotto e delle fotografie confermate dall'utente;
  * **GitHub, Inc. (GitHub Pages e GitHub Releases):** erogazione statica della Web App e dei pacchetti SQLite dei database offline (con raccolta di soli metadati tecnici di connessione);
  * **Open Food Facts:** consultazione dei dati prodotto e ricezione volontaria dei nuovi prodotti e delle foto compresse pubblicate dall'utente autenticato (con `app_uuid` pseudonimizzato e account applicativo `OFF_USER_ID`, senza PII in chiaro);
  * **Google ML Kit SDK (Android/iOS):** nessuna trasmissione di immagini o testo OCR; l'SDK potrebbe inviare a Google esclusivamente metriche tecniche di diagnostica ed errore come precisato al § 8 e al § 14.7.

---

# 3. Dati appartenenti a categorie particolari (Art. 9 GDPR)

GlutiEnd consente all'utente di configurare specifiche preferenze personali finalizzate alla consultazione delle informazioni sui prodotti alimentari. Tali impostazioni possono riflettere lo stato di salute o particolari esigenze alimentari dell'utente e, pertanto, possono costituire **categorie particolari di dati personali**, ai sensi dell'**art. 9 del Regolamento (UE) 2016/679 (GDPR)**.

Le impostazioni disponibili nell'applicazione sono le seguenti:

* **Avvertimento Additivi**: genera un avviso in presenza di ingredienti quali amidi modificati o aromi la cui origine non sia specificata, affinché l'utente possa effettuare ulteriori verifiche.
* **Filtro Rigido Contaminazioni**: considera come **"Vietato"** qualsiasi alimento la cui etichetta riporti diciture quali **"può contenere tracce di glutine"** o formulazioni equivalenti relative alla possibile contaminazione da glutine.
* **Intolleranza al Lattosio**: verifica la presenza di ingredienti quali lattosio, burro, latte in polvere o siero del latte, segnalandone l'eventuale presenza secondo le funzionalità dell'applicazione.

Al **primo avvio dell'applicazione** risultano abilitate per impostazione predefinita esclusivamente le seguenti opzioni cautelative generiche:

* Avvertimento Additivi;
* Filtro Rigido Contaminazioni.

L'opzione **Intolleranza al Lattosio** è inizialmente disabilitata e può essere attivata dall'utente in qualsiasi momento.

Il trattamento di tali informazioni quale preferenza personalizzata riconducibile allo stato di salute avviene **esclusivamente previo consenso esplicito dell'utente**, ai sensi dell'**art. 9, paragrafo 2, lettera a) del GDPR**.

L'utente è libero di modificare, attivare o disattivare in qualsiasi momento le suddette impostazioni secondo le proprie esigenze personali.

Tali scelte sono effettuate sotto la responsabilità dell'utente, il quale riconosce che GlutiEnd costituisce esclusivamente uno **strumento di supporto informativo** e non sostituisce:

* la verifica delle etichette dei prodotti;
* le informazioni fornite dal produttore;
* il parere di un medico o di altro professionista sanitario qualificato.

L'eventuale modifica delle impostazioni e l'utilizzo delle informazioni fornite dall'applicazione avvengono pertanto **a esclusivo rischio dell'utente**.

L'utente può in ogni momento modificare le proprie preferenze o revocare il consenso precedentemente prestato, senza pregiudicare la liceità del trattamento effettuato prima della revoca.

---

# 4. Finalità del trattamento

I dati personali raccolti attraverso GlutiEnd sono trattati per le seguenti finalità:

* consentire la scansione dei codici a barre e la consultazione delle informazioni relative ai prodotti alimentari;
* consentire la consultazione delle informazioni relative ai prodotti anche in assenza di una connessione Internet, mediante l'eventuale database locale scaricato dall'utente, nonché sincronizzare e verificare automaticamente in background le informazioni dei prodotti scansionati offline al ritorno della connessione;
* permettere la personalizzazione dell'esperienza dell'utente tramite la configurazione delle preferenze alimentari e delle impostazioni dell'applicazione;
* consentire agli utenti autenticati la sincronizzazione dei dati tra dispositivi diversi;
* permettere la partecipazione alla community interna attraverso l'invio, la gestione, il voto e la consultazione delle segnalazioni relative ai prodotti;
* consentire agli utenti autenticati di contribuire al database pubblico collaborativo **Open Food Facts**, inclusa l'assistenza alla compilazione tramite **OCR eseguito localmente sul dispositivo**;
* gestire l'autenticazione tramite provider esterni quali Google e Facebook;
* garantire il corretto funzionamento tecnico dell'applicazione, la sicurezza dell'infrastruttura e la protezione dei dati trattati;
* prevenire abusi, spam, manipolazioni di voti o segnalazioni, sovrascritture improprie di prodotti (es. controlli di conflitto HTTP `409`) e violazioni dei Termini d'Uso mediante verifica crittografica dei token, *rate limiting* e meccanismi di sospensione temporanea/revoca.

---

# 5. Base giuridica del trattamento

Ogni flusso di trattamento si fonda su una specifica base giuridica prevista dal GDPR:

* **Categorie particolari di dati personali (preferenze alimentari/sanitarie, § 3):** consenso esplicito dell'interessato (**art. 9, par. 2, lett. a GDPR**), liberamente revocabile in qualsiasi momento.
* **Erogazione del servizio principale (scansione barcode, consultazione online/offline, verifica in background, archiviazione locale, autenticazione, sincronizzazione cloud su Firestore, segnalazioni interne):** esecuzione del servizio richiesto dall'utente e delle misure connesse ai Termini d'Uso (**art. 6, par. 1, lett. b GDPR**).
* **Contribuzione volontaria di nuovi prodotti e fotografie verso Open Food Facts:** esecuzione del servizio specificamente richiesto dall'utente (**art. 6, par. 1, lett. b GDPR**) nonché azione volontaria e consenso esplicito dell'utente espresso prima della trasmissione per la pubblicazione pubblica dei contenuti e delle fotografie sotto licenze libere (**art. 6, par. 1, lett. a GDPR**).
* **Sicurezza dell'infrastruttura, prevenzione abusi e pseudonimizzazione:** legittimo interesse del Titolare (**art. 6, par. 1, lett. f GDPR**), previa valutazione di proporzionalità e minimizzazione, con riferimento specifico a:
  * verifica crittografica del Firebase ID Token e protezione anti-spam su segnalazioni e voti;
  * *rate limiting* giornaliero (chiave `rl:<uid>:<data>` su Cloudflare KV), prevenzione di sovrascritture improprie (`409`) e gestione di eventuali sospensioni dalla contribuzione (chiave `ban:<uid>` su Cloudflare KV);
  * pseudonimizzazione dell'identificativo utente tramite hash crittografico con *salt* (`SHA256(uid + salt)`) al fine di proteggere l'identità reale dell'utente rispetto a Open Food Facts.
* **Obblighi legali:** adempimento di obblighi previsti dalla normativa europea o nazionale applicabile (**art. 6, par. 1, lett. c GDPR**), ove ricorrenti.
* **Tecnologie di archiviazione locale strettamente necessarie (*SharedPreferences*, *LocalStorage*, cookie tecnici):** esenzione dal consenso ex Direttiva ePrivacy e **art. 122, comma 1, D.Lgs. 196/2003**, in quanto strettamente necessarie alla fornitura del servizio richiesto.

---

# 6. Minori

L'utilizzo di GlutiEnd è vietato ai minori di **14 anni**.

In conformità all'**art. 8 del GDPR** e all'**art. 2-quinquies del Codice Privacy italiano (D.Lgs. 196/2003, come modificato dal D.Lgs. 101/2018)** in materia di consenso digitale dei minori, l'applicazione non è destinata a utenti di età inferiore ai 14 anni e non raccoglie consapevolmente dati personali riferibili a tali soggetti.

Qualora il Titolare venga a conoscenza della presenza di dati appartenenti a un minore di 14 anni, provvederà alla loro tempestiva cancellazione.

---

# 7. Accesso a funzionalità e informazioni del dispositivo

Per garantire il corretto funzionamento delle funzionalità offerte, GlutiEnd può accedere ad alcune funzionalità e informazioni del dispositivo dell'utente.

## Fotocamera e selezione immagini

La fotocamera (e l'eventuale selezione di immagini dalla galleria, ove utilizzata dall'utente) viene impiegata per **due finalità rigorosamente distinte**:

* **1. Scansione del codice a barre (elaborazione esclusivamente locale):**
  * La fotocamera viene utilizzata al solo scopo di rilevare e decodificare il codice a barre dei prodotti.
  * Le immagini acquisite durante la scansione del codice a barre **non vengono salvate, trasmesse né utilizzate per finalità diverse dalla decodifica locale**.

* **2. Aggiunta di un nuovo prodotto su Open Food Facts (solo utenti autenticati):**
  * L'utente può acquisire o selezionare fotografie del prodotto e della relativa etichetta per proporne l'inserimento sul database pubblico **Open Food Facts**.
  * Il ritaglio prospettico, la compressione in formato JPEG e il riconoscimento ottico dei caratteri (**OCR on-device**, effettuato tramite `google_mlkit_text_recognition` su Android e iOS; disabilitato sulla versione Web) avvengono **esclusivamente in locale sul dispositivo dell'utente**.
  * Il file temporaneo generato sul dispositivo per l'esecuzione dell'OCR viene **eliminato immediatamente** al termine dell'elaborazione; **nessuna fotografia né alcun testo estratto viene inviato a servizi OCR cloud**.
  * **Solo a seguito di revisione e conferma esplicita da parte dell'utente**, le immagini compresse selezionate e i dati testuali confermati vengono trasmessi tramite il proxy **Cloudflare Workers** a **Open Food Facts** per la pubblicazione pubblica sotto licenza **CC BY-SA 3.0**.
  * **Avviso importante per la riservatezza:** poiché le immagini inviate diventano pubbliche e liberamente accessibili su Open Food Facts, l'utente è espressamente invitato a **non inquadrare volti, mani, persone, scontrini fiscali, documenti, targhe, etichette personali o altri dati personali** nelle fotografie scattate o selezionate.

---

## Connessione Internet

L'applicazione verifica, ove necessario, lo **stato e la tipologia della connessione Internet** (ad esempio **Wi-Fi rispetto alla rete dati mobile**) al fine di determinare se le funzionalità online possano essere utilizzate e di rispettare la preferenza **Solo Wi-Fi** (su Android) o le impostazioni di protezione dei dati mobili (su Web) prima di scaricare i cataloghi offline o eseguire la sincronizzazione e la verifica in background dei prodotti scansionati offline.

La connessione Internet è necessaria, in particolare, per:

* effettuare l'autenticazione tramite i provider supportati;
* sincronizzare i dati degli utenti autenticati;
* accedere ai servizi cloud utilizzati dall'applicazione;
* recuperare, verificare e aggiornare le informazioni sui prodotti e i cataloghi offline;
* consentire la consultazione e l'invio di segnalazioni della community e di nuovi prodotti verso Open Food Facts.

Lo stato e la tipologia della connessione vengono utilizzati esclusivamente per la gestione tecnica delle funzionalità e per il contenimento del consumo dati dell'utente e non vengono conservati né utilizzati per finalità di profilazione o tracciamento.

---

## Tema di sistema

Il permesso relativo al tema di sistema viene utilizzato esclusivamente per adattare automaticamente l'interfaccia grafica dell'applicazione alla modalità chiara o scura configurata sul dispositivo dell'utente.

---

## Lingua del dispositivo e lingua dell'interfaccia

Al primo avvio, l'applicazione può leggere la lingua configurata sul dispositivo al fine di determinare automaticamente la lingua dell'interfaccia.

La lingua così determinata viene utilizzata per configurare l'interfaccia e, per gli utenti autenticati, può essere salvata nel database associato all'account al fine di mantenere la preferenza e sincronizzarla tra i dispositivi.

La lingua dell'interfaccia non viene utilizzata per finalità di profilazione, tracciamento o pubblicità.

---

# 8. Assenza di pubblicità, tracciamento e profilazione

GlutiEnd adotta una politica di rigorosa tutela della riservatezza degli utenti.

L'applicazione:

* è completamente gratuita;
* non contiene pubblicità;
* non utilizza strumenti di analytics commerciali o comportamentali;
* non utilizza Google Analytics;
* non utilizza Firebase Crashlytics;
* non effettua profilazione degli utenti;
* non svolge attività di tracciamento inter-app o cross-site;
* non vende dati personali;
* non comunica né cede dati personali a terzi per finalità commerciali o di marketing.

**Precisazioni sui componenti tecnici terzi**

* **Google ML Kit (`google_mlkit_text_recognition`):** l'OCR viene eseguito **interamente on-device**, senza trasmissione di fotografie o testi estratti a server Google Cloud OCR né impiego per finalità pubblicitarie o di profilazione. Come documentato dal fornitore per gli SDK ML Kit su Android, la libreria potrebbe tuttavia trasmettere autonomamente a Google (tramite connessione HTTPS cifrata e senza cessione a terze parti) limitate informazioni tecniche di diagnostica e utilizzo relative all'SDK (es. modello dispositivo, versione app/OS, identificativi per-installazione non finalizzati a identificare univocamente l'utente, tipi di evento e codici di errore), esclusivamente per diagnostica tecnica dell'SDK stesso.
* **Cloudflare Workers (`glutiend-off-proxy`):** il proxy edge viene utilizzato esclusivamente quale intermediario tecnico di rete, sicurezza, gestione CORS / `User-Agent`, verifica crittografica del token e *rate limiting*, senza alcuno scopo di analytics, tracciamento comportamentale o profilazione commerciale.

---

# 9. Conservazione dei dati

## 9.1 Utenti anonimi

Quando l'utente utilizza GlutiEnd senza autenticazione, i dati personali e le preferenze configurate rimangono esclusivamente memorizzati localmente sul dispositivo tramite **SharedPreferences** (o *LocalStorage* su Web).

Tali dati vengono conservati fino a quando:

* l'utente li elimina tramite le funzionalità disponibili nell'applicazione;
* l'applicazione viene disinstallata;
* il dispositivo viene ripristinato o i dati locali vengono cancellati.

Le segnalazioni relative ai prodotti inviate alla community costituiscono un trattamento distinto e vengono conservate nel database cloud dell'applicazione finché utili alla consultazione da parte degli altri utenti o fino a rimozione per obsolescenza o moderazione.

---

## 9.2 Database locale per l'utilizzo offline

I dati relativi ai prodotti contenuti nel database offline vengono conservati localmente sul dispositivo fino a quando l'utente:

* elimina il database tramite le funzionalità disponibili nell'applicazione;
* sostituisce il database con una diversa configurazione o *tier*;
* disinstalla l'applicazione;
* elimina i relativi dati locali, ove previsto dal sistema operativo.

---

## 9.3 Utenti autenticati

Per gli utenti autenticati i dati vengono conservati mediante una modalità di **doppia memorizzazione**:

* localmente sul dispositivo dell'utente, per consentire un utilizzo rapido dell'applicazione;
* nel database cloud Cloud Firestore, per consentire la sincronizzazione delle informazioni tra dispositivi diversi e il mantenimento delle funzionalità associate all'account.

I dati associati all'account rimangono conservati fino alla loro eliminazione secondo le modalità descritte al § 10.

---

## 9.4 Dati tecnici su Cloudflare KV

Le chiavi tecniche memorizzate su **Cloudflare KV** per la funzionalità di contribuzione prodotti sono soggette ai seguenti termini di conservazione:

* **Chiave di rate limiting (`rl:<uid>:<data>`):** conservata automaticamente con scadenza **TTL di 24 ore**, decorse le quali viene eliminata in modo automatico dai sistemi Cloudflare KV.
* **Chiave di sospensione/ban (`ban:<uid>`):** conservata per il tempo strettamente necessario alla tutela della sicurezza del servizio, all'integrità del database collaborativo e alla prevenzione della reiterazione di abusi, e comunque fino alla revoca della sospensione o al massimo per **24 mesi** dalla data di applicazione o dall'ultimo accertamento motivato di violazione, salvo diverso obbligo di legge o necessità di accertamento, esercizio o difesa di un diritto in sede competente. La misura è soggetta a riesame periodico o su richiesta motivata dell'interessato; la permanenza dell'identificativo tecnico durante il periodo di validità della sospensione è finalizzata a impedire tentativi fraudolenti di elusione o riutilizzo abusivo del servizio di contribuzione.

---

## 9.5 Dati pubblicati su Open Food Facts

I dati alimentari, le fotografie e l'identificativo pseudonimizzato (`app_uuid`) trasmessi volontariamente a **Open Food Facts** vengono conservati da quest'ultima in qualità di Titolare autonomo del trattamento secondo le proprie policy di conservazione ([https://world.openfoodfacts.org/privacy](https://world.openfoodfacts.org/privacy)) e in conformità alla natura pubblica e collaborativa del database sotto licenze aperte (ODbL 1.0, DbCL 1.0 e CC BY-SA 3.0).

---

## 9.6 Log tecnici di rete ed erogazione

I metadati tecnici di connessione e i log infrastrutturali trattati incidentalmente dai fornitori di rete e hosting (**Cloudflare, Inc.** e **GitHub, Inc. / GitHub B.V.**) per garantire sicurezza, disponibilità ed erogazione dei servizi vengono conservati per i tempi tecnici limitati previsti dai rispettivi DPA e policy di sicurezza.

---

# 10. Diritto alla cancellazione e gestione dell'account (Art. 17 GDPR)

L'utente dispone di due modalità distinte per la gestione della cancellazione dei propri dati presso il Titolare, fermi restando i limiti relativi ai contenuti già pubblicati su Open Food Facts.

## 10.1 Eliminazione dell'account tramite funzione interna dell'applicazione

Qualora l'utente utilizzi l'apposita funzione interna di eliminazione dell'account disponibile in GlutiEnd (previa verifica di sessione recente), l'applicazione procede in sequenza a:

* eliminare i documenti associati all'`uid` su **Cloud Firestore** (impostazioni, preferenze alimentari e cronologia delle scansioni) e ad anonimizzare le eventuali segnalazioni interne inviate alla community (rimuovendo il collegamento all'`uid`);
* eliminare il relativo **profilo di autenticazione Firebase Authentication**, rimuovendo definitivamente l'associazione con e-mail, nome, cognome ed eventuali dati del provider;
* cancellare i dati locali memorizzati sul dispositivo per tale account.

L'eliminazione tramite funzione interna **non rimuove automaticamente** eventuali chiavi tecniche su **Cloudflare KV** (`rl:<uid>:<data>`, che scade automaticamente dopo 24 ore, o eventuali chiavi `ban:<uid>` soggette ai termini di cui al § 9.4) né i contributi (dati e fotografie) già pubblicati su **Open Food Facts** (§ 10.3). Qualora per errori di rete o interruzioni parziali durante la procedura dovesse residuare qualche record su Cloud Firestore, l'utente può richiedere la verifica e rimozione completa secondo le modalità di cui al § 10.2.

---

## 10.2 Cancellazione completa e definitiva dei dati (Wipe dei dati)

Qualora l'utente desideri la cancellazione fisica completa e definitiva di tutti i record associati al proprio identificativo presenti nei sistemi cloud controllati dal Titolare, deve inoltrare una richiesta esplicita a:

**supporto-glutiend@googlegroups.com**

La richiesta deve essere inviata **prima di procedere all'eliminazione del profilo tramite l'applicazione**, utilizzando lo stesso indirizzo e-mail associato all'account utilizzato per l'accesso, affinché il Titolare possa verificare l'identità del richiedente e individuare correttamente l'`uid` collegato.

Qualora l'utente elimini preventivamente il proprio profilo dall'applicazione senza aver inoltrato la richiesta di *Data Wipe*, potrebbe non essere più possibile verificare l'identità del richiedente e individuare i dati precedentemente associati all'account eliminato.

A seguito della verifica dell'identità (e senza ingiustificato ritardo, comunque entro **1 mese** dal ricevimento ex art. 12, par. 3, GDPR), il Titolare procederà alla cancellazione definitiva:

* dei documenti associati all'`uid` su Cloud Firestore;
* delle eventuali chiavi tecniche residue collegate all'`uid` su **Cloudflare KV** (inclusa l'eventuale chiave `rl:<uid>:<data>` qualora ancora attiva prima della scadenza automatica delle 24 ore), **salva l'eventuale conservazione temporanea di una chiave `ban:<uid>` attiva** ove ciò risulti strettamente necessario e proporzionato per la tutela della sicurezza anti-abuso o per l'accertamento, l'esercizio o la difesa di un diritto in sede competente, ai sensi dell'**art. 17, par. 3, lett. e)** e dell'**art. 6, par. 1, lett. f) del GDPR**, nel rispetto del principio di minimizzazione.

---

## 10.3 Limite fondamentale al diritto di cancellazione verso Open Food Facts

**Si informa espressamente l'utente che una volta che dati del prodotto e fotografie sono stati confermati, inviati e pubblicati su Open Food Facts, tali contenuti escono dal controllo tecnico e giuridico del Titolare** ed entrano a far parte di un database pubblico gestito da **Open Food Facts** (quale **Titolare autonomo del trattamento**) sotto licenze libere e irrevocabili (**ODbL 1.0 / DbCL 1.0 / CC BY-SA 3.0**).

Di conseguenza:

* **né l'eliminazione dell'account in-app né la richiesta di *Data Wipe* inviata al Titolare comportano la cancellazione dei prodotti o delle fotografie già pubblicati su Open Food Facts**, né di eventuali copie già legittimamente estratte o ridistribuite da terzi in forza di tali licenze aperte;
* per qualsiasi richiesta di accesso, rettifica o cancellazione (artt. 15–17 GDPR) riguardante contenuti presenti su Open Food Facts, l'utente dovrà rivolgersi direttamente a **Open Food Facts** all'indirizzo **`privacy@openfoodfacts.org`**, nei limiti previsti dalla normativa vigente, dalla Privacy Policy di Open Food Facts e dalle caratteristiche delle licenze aperte applicabili.

---

# 11. Diritti dell'interessato

Ai sensi degli articoli 15–22 del GDPR, l'interessato può esercitare in qualsiasi momento il diritto di:

* ottenere conferma dell'esistenza dei propri dati personali e accedervi (art. 15 GDPR);
* richiedere la rettifica dei dati inesatti o l'integrazione di quelli incompleti (art. 16 GDPR);
* richiedere la cancellazione dei dati nei casi previsti dalla normativa e fermi i limiti di cui al § 10.3 (art. 17 GDPR);
* ottenere la limitazione del trattamento (art. 18 GDPR);
* ricevere i propri dati in formato strutturato, di uso comune e leggibile da dispositivo automatico, ove applicabile (art. 20 GDPR);
* opporsi al trattamento fondato sul legittimo interesse del Titolare per motivi connessi alla propria situazione particolare (art. 21 GDPR);
* revocare il consenso precedentemente prestato in qualsiasi momento, senza pregiudicare la liceità del trattamento basata sul consenso prima della revoca (art. 7, par. 3 GDPR);
* proporre reclamo al **Garante per la Protezione dei Dati Personali** (`https://www.garanteprivacy.it`) o all'autorità di controllo competente nello Stato membro di residenza abituale o di lavoro (art. 77 GDPR).

Per l'esercizio dei propri diritti è possibile contattare il Titolare all'indirizzo:

**supporto-glutiend@googlegroups.com**

Il Titolare risponde alle richieste senza ingiustificato ritardo e, in ogni caso, entro **1 mese** dal ricevimento (prorogabile di ulteriori 2 mesi in casi di particolare complessità, previa comunicazione all'interessato ex art. 12, par. 3 GDPR).

---

# 12. Sicurezza dei dati

I dati personali sono trattati mediante strumenti informatici e misure tecniche e organizzative adeguate a garantirne riservatezza, integrità, disponibilità e resilienza, in conformità all'**art. 32 GDPR**.

Tra le principali misure adottate rientrano:

* **cifratura in transito** mediante protocolli HTTPS/TLS per tutte le comunicazioni tra applicazione, proxy edge e servizi cloud;
* **pseudonimizzazione** dell'identificativo utente tramite hash crittografico con *salt* (`SHA256(uid + salt)`) prima dell'inoltro delle contribuzioni a Open Food Facts;
* **verifica crittografica lato edge/server del Firebase ID Token** da parte di Cloudflare Workers prima di elaborare qualsiasi richiesta di contribuzione;
* **cancellazione immediata dei file temporanei OCR** sul dispositivo al termine dell'elaborazione locale;
* **rafforzamento delle Firestore Security Rules**, con controlli di autorizzazione granulari, validazione strutturale e limiti anti-spam sulle segnalazioni e sui voti;
* **rate limiting giornaliero** e meccanismi di controllo conflitti e sospensione per prevenire sovrascritture o abusi;
* limitazione dell'accesso ai dati cloud ai soli soggetti autorizzati mediante le misure di sicurezza messe a disposizione da Firebase e Cloudflare.

---

# 13. Modifiche alla presente Privacy Policy

Il Titolare si riserva il diritto di modificare o aggiornare la presente Privacy Policy per adeguarla a:

* modifiche normative o provvedimenti delle autorità di controllo;
* evoluzioni tecniche dell'applicazione o dei fornitori utilizzati;
* variazioni delle modalità o delle finalità del trattamento dei dati personali.

La versione aggiornata sarà resa disponibile all'interno dell'applicazione e sul sito ufficiale di GlutiEnd, con indicazione della nuova versione e della data di ultimo aggiornamento. In caso di modifiche sostanziali che incidano sui trattamenti o sui destinatari dei dati, l'applicazione richiederà nuovamente la presa visione e, ove necessario, la rinnovata accettazione e prestazione del consenso esplicito da parte dell'utente.

---

# 14. Fornitori di Servizi e Trasferimento dei Dati

Per l'erogazione delle funzionalità offerte da GlutiEnd, il Titolare si avvale di fornitori tecnologici qualificati che trattano dati personali nei limiti strettamente necessari all'esecuzione dei servizi descritti.

## 14.1 Infrastruttura Cloud (Google Firebase)

Per le funzionalità di autenticazione e archiviazione dei dati, GlutiEnd utilizza la piattaforma **Google Firebase**, fornita da **Google Ireland Limited**, con sede in Gordon House, Barrow Street, Dublin 4, Irlanda.

In particolare, l'applicazione utilizza:

* **Firebase Authentication**, per la gestione dell'autenticazione degli utenti;
* **Cloud Firestore**, per la memorizzazione e sincronizzazione dei dati degli utenti autenticati e delle segnalazioni della community.

Per i trattamenti effettuati per conto del Titolare nell'ambito dei servizi Firebase, **Google Ireland Limited opera quale Responsabile del Trattamento ai sensi dell'art. 28 GDPR**. Restano ferme le eventuali attività di trattamento per le quali Google agisce quale Titolare autonomo secondo la documentazione privacy ufficiale di Firebase.

---

## 14.2 Localizzazione dei dati e trasferimenti verso Paesi terzi (Firebase)

Il database **Cloud Firestore** utilizzato da GlutiEnd è configurato nella multi-regione europea:

**`eur3` – Europa (`europe-west1` Belgio e `europe-west4` Paesi Bassi, con regione *witness* `europe-north1` Finlandia)**

corrispondente a infrastrutture localizzate interamente all'interno dell'Unione Europea.

Qualora Google dovesse effettuare trasferimenti tecnici di dati personali verso Paesi situati al di fuori dello Spazio Economico Europeo (SEE), tali trasferimenti saranno effettuati nel rispetto degli articoli 44 e seguenti del GDPR e garantiti mediante strumenti riconosciuti, tra cui:

* il **Data Privacy Framework UE-USA (DPF)**, ove applicabile;
* le **Clausole Contrattuali Tipo (Standard Contractual Clauses – SCC)** approvate dalla Commissione Europea.

---

## 14.3 Servizi di autenticazione tramite provider esterni (Social Login)

L'utente può scegliere di autenticarsi tramite:

* Google;
* Facebook.

Durante la procedura di autenticazione:

* **Google Ireland Limited**;
* **Meta Platforms Ireland Limited**

agiscono in qualità di **Titolari Autonomi del Trattamento**, limitatamente alle attività necessarie alla verifica delle credenziali, alla gestione dell'identità digitale e all'erogazione del servizio di autenticazione.

GlutiEnd riceve esclusivamente i dati necessari alla creazione e gestione dell'account (nome, cognome, indirizzo e-mail ed eventuale numero di telefono disponibile). Per ogni ulteriore trattamento effettuato direttamente dai provider esterni si rinvia alle rispettive informative privacy ufficiali (Google Privacy Policy e Meta Privacy Policy).

---

## 14.4 Cloudflare, Inc. (Infrastruttura Proxy Edge e Rate Limiting – Workers e KV)

Per l'instradamento sicuro delle richieste Web (verso Open Food Facts e GitHub Releases), per la gestione delle contribuzioni prodotti (Mobile e Web), per la verifica dei token Firebase e per il *rate limiting* / gestione sospensioni tramite KV, GlutiEnd utilizza i servizi **Cloudflare Workers** e **Cloudflare KV** forniti da **Cloudflare, Inc.** (con sede negli Stati Uniti).

* **Ruolo privacy:** per il trattamento dei dati personali effettuato per conto del Titolare attraverso i servizi Workers e KV, **Cloudflare, Inc. opera quale Responsabile del Trattamento ai sensi dell'art. 28 GDPR**, sulla base del **Cloudflare Customer Data Processing Addendum (DPA)**. Per specifiche attività infrastrutturali proprie (quali la gestione amministrativa dell'account cliente o la protezione generale della propria rete globale), Cloudflare può agire quale Titolare autonomo nei limiti della propria Privacy Policy.
* **Dati trattati:** metadati tecnici di connessione (es. indirizzo IP), Firebase ID Token (per sola verifica), `uid` (per la gestione delle chiavi tecniche `rl:<uid>:<data>` e `ban:<uid>` su KV), payload del prodotto e fotografie compresse in transito verso Open Food Facts.
* **Trasferimenti extra-SEE:** considerata la natura distribuita della rete globale Cloudflare, i dati possono essere trattati anche al di fuori dello SEE (inclusi gli Stati Uniti). Tali trasferimenti sono regolati ai sensi degli artt. 44 ss. GDPR mediante la certificazione al **Data Privacy Framework UE-USA (DPF)** (ove applicabile) e le **Clausole Contrattuali Tipo (SCC – Module 2: Controller-to-Processor)** approvate dalla Commissione Europea, unitamente alle misure tecniche e organizzative supplementari previste dal DPA Cloudflare.

---

## 14.5 GitHub, Inc. e GitHub B.V. (Hosting Web App e Download Database Offline – GitHub Pages e GitHub Releases)

Per l'erogazione della versione Web di GlutiEnd (**GitHub Pages**) e per la distribuzione dei file SQLite dei cataloghi offline (**GitHub Releases**), il Titolare utilizza l'infrastruttura fornita da **GitHub, Inc.** (88 Colin P. Kelly Jr. St., San Francisco, CA, Stati Uniti) e, per gli utenti situati nello Spazio Economico Europeo (SEE), da **GitHub B.V.** (Prins Bernhardplein 200, 1097JB Amsterdam, Paesi Bassi).

* **Ruolo privacy:** GitHub tratta i dati tecnici connessi all'erogazione statica della pagina e dei pacchetti scaricati e alla sicurezza della propria piattaforma secondo quanto indicato nella *GitHub General Privacy Statement* (operando quale Titolare autonomo per i log infrastrutturali e di sicurezza della propria piattaforma).
* **Dati trattati:** esclusivamente metadati tecnici di connessione (es. indirizzo IP, *user-agent* e log tecnici di download) necessari al recapito dei file statici richiesti dal browser o dall'applicazione (su Web filtrati attraverso il proxy Cloudflare Workers). Nessun dato sanitario o account GlutiEnd viene trasmesso a GitHub.
* **Trasferimenti extra-SEE:** garantiti ai sensi degli artt. 44 ss. GDPR tramite la certificazione di GitHub al **Data Privacy Framework UE-USA (DPF)** e/o le **Clausole Contrattuali Tipo (SCC)** previste dai termini ufficiali di GitHub.

---

## 14.6 Open Food Facts (Database Collaborativo Destinatario delle Contribuzioni)

Per la consultazione dei prodotti alimentari e per la pubblicazione volontaria dei nuovi prodotti e fotografie confermati dall'utente autenticato, GlutiEnd interagisce con **Open Food Facts**, associazione senza scopo di lucro costituita ai sensi della legge francese del 1° luglio 1901 (*association « Loi 1901 »*), con sede in **21 rue des Iles, 94100 Saint-Maur-des-Fossés, Francia (UE/SEE)** ([https://world.openfoodfacts.org](https://world.openfoodfacts.org)).

* **Ruolo privacy:** **Titolare autonomo del trattamento** per tutti i contributi (dati prodotto e fotografie) e i metadati tecnici ricevuti sul proprio servizio.
* **Dati ricevuti:** dati strutturati del prodotto alimentare, fotografie compresse selezionate dall'utente (pubblicate sotto licenza **CC BY-SA 3.0**), identificativo dell'account applicativo di GlutiEnd (`OFF_USER_ID`) e identificativo pseudonimizzato **`app_uuid` (`SHA256(uid + salt)`)**. **Nessuna PII in chiaro** (nome, cognome, e-mail, numero di telefono o `uid` Firebase) viene trasmessa a Open Food Facts.
* **Trasferimenti extra-SEE:** i server principali dell'associazione hanno sede in Francia (UE/SEE). Per ogni dettaglio sul trattamento autonomo, sui diritti dell'interessato e sui sub-fornitori di Open Food Facts si rinvia alla Privacy Policy ufficiale ([https://world.openfoodfacts.org/privacy](https://world.openfoodfacts.org/privacy), contatto **`privacy@openfoodfacts.org`**) e ai Termini d'Uso ([https://world.openfoodfacts.org/terms-of-use](https://world.openfoodfacts.org/terms-of-use)).

---

## 14.7 Google ML Kit (Riconoscimento Ottico dei Caratteri On-Device)

La funzione di lettura assistita delle etichette mediante OCR su dispositivi Android e iOS utilizza la libreria **Google ML Kit (`google_mlkit_text_recognition`)**. L'elaborazione dell'immagine e l'estrazione del testo avvengono **esclusivamente in locale sul dispositivo**, senza trasmissione delle fotografie o del testo riconosciuto a server Google Cloud OCR. L'eventuale invio di metriche tecniche di diagnostica ed errore da parte dell'SDK verso Google avviene unicamente per finalità tecniche dell'SDK stesso secondo la documentazione ufficiale per sviluppatori Google ML Kit, senza scopi pubblicitari né cessione a terzi.

---

# 15. Assenza di decisioni automatizzate (Art. 22 GDPR)

GlutiEnd utilizza filtri e criteri informativi configurati dall'applicazione per fornire indicazioni relative ai prodotti alimentari.

Le classificazioni generate dall'applicazione, quali ad esempio **"Vietato"**, **"Consentito"**, **"Attenzione"** o indicazioni equivalenti, costituiscono esclusivamente informazioni di supporto basate sui dati disponibili e sulle impostazioni selezionate dall'utente.

**L'applicazione non effettua processi decisionali automatizzati aventi effetti giuridici o analogamente significativi sull'utente ai sensi dell'art. 22 GDPR.**

---

# 16. Lingua delle Informative e dei Termini

La presente Privacy Policy, nonché i Termini e Condizioni d'Uso e gli eventuali ulteriori documenti legali relativi all'Applicazione, sono redatti originariamente in **lingua italiana**. Eventuali traduzioni in altre lingue sono fornite esclusivamente a fini di cortesia e per agevolare la comprensione da parte dell'Utente. In caso di discrepanze, incongruenze o difformità interpretative tra la versione in lingua italiana e qualsiasi versione tradotta, prevarrà la versione in lingua italiana, nei limiti massimi consentiti dalla normativa applicabile.

---

# Contatti del Titolare del Trattamento

**Emanuele Ciotola**

**E-mail:**
**supporto-glutiend@googlegroups.com**
''';
