# Documentazione Tecnica - Punti della Salute

## Indice
1. [Architettura del Sistema](#architettura-del-sistema)
2. [Modelli di Dati](#modelli-di-dati)
3. [Classi e Metodi](#classi-e-metodi)
4. [Interfaccia Utente](#interfaccia-utente)
5. [Database Schema](#database-schema)
6. [Sicurezza](#sicurezza)
7. [Configurazione](#configurazione)
8. [API e Servizi](#api-e-servizi)

## Architettura del Sistema

### Framework e Tecnologie
- **Xojo Web2**: Framework principale per applicazioni web
- **MySQL Community Server**: Database relazionale
- **ActiveRecord Pattern**: Pattern per accesso ai dati
- **PHP Script**: Per invio email esterno

### Struttura Modulare

#### Modulo BKS (Business Knowledge System)
```
BKS/
├── BKS_ActiveRecord/          # Pattern ActiveRecord
├── BKS_Core/                  # Core del framework
└── BKS_Database/              # Gestione database
```

#### Modulo DataFile
```
DataFile/
├── ActiveRecordBase.xojo_code     # Classe base per modelli
├── utente_registrato.xojo_code    # Utenti sistema
├── cliente.xojo_code              # Clienti programma
├── ditta.xojo_code                # Aziende
├── premio.xojo_code               # Premi
├── richiesta_premio.xojo_code     # Richieste premi
├── impiegato.xojo_code            # Impiegati
├── associazione_clienti.xojo_code # Associazioni clienti
├── associazione_affiliati.xojo_code # Associazioni affiliati
├── conversione_punti.xojo_code    # Conversioni punti
├── comunicazione.xojo_code        # Messaggi
└── log.xojo_code                  # Log sistema
```

## Modelli di Dati

### Classe Base: ActiveRecordBase

```xojo
Protected Class ActiveRecordBase
Inherits BKS_ActiveRecord.ActiveRecordBase
```

**Funzionalità**:
- Gestione connessione database
- Operazioni CRUD standard
- Validazione dati
- Eventi lifecycle (BeforeCreate, AfterCreate, BeforeSave, AfterSave, BeforeDelete, AfterDelete)

### Entità Principali

#### 1. utente_registrato
**Scopo**: Utente base del sistema

**Proprietà**:
- `id As Integer`: Identificatore univoco
- `username As String`: Nome utente
- `password As String`: Password (hash MD5)
- `tipo As Integer`: Tipo utente (vedi Costanti)
- `attivo As Boolean`: Stato attivazione
- `tentativi_accesso As Integer`: Contatore tentativi
- `richiesto_cambio_password As Boolean`: Flag cambio password

**Metodi Principali**:
```xojo
Shared Function FindByID(id as Integer) As DataFile.utente_registrato
Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.utente_registrato()
Shared Function ListByUsername(username as string) As DataFile.utente_registrato()
Function SaveWithoutPassword() As Boolean
```

**Eventi**:
- `AfterDelete()`: Elimina record super_admin associati
- `Validate()`: Validazione username, password, tipo

#### 2. cliente
**Scopo**: Cliente del programma fedeltà

**Proprietà**:
- `id As Integer`: ID cliente
- `id_utente_registrato As Integer`: Riferimento utente
- `nome As String`: Nome cliente
- `cognome As String`: Cognome cliente
- `codice_fiscale As String`: Codice fiscale
- `telefono As String`: Numero telefono
- `email As String`: Email cliente
- `saldo_punti As Int64`: Punti disponibili
- `ha_pagina As Boolean`: Flag pagina personale
- `id_affiliato As Integer`: Affiliato di riferimento
- `id_gruppo As Integer`: Gruppo di appartenenza

**Metodi Principali**:
```xojo
Function getSaldo() As Int64                    # Calcola saldo totale
Function scaricaPunti(punti As Int64) As Boolean  # Scarica punti
Function getAssociati() As DataFile.cliente()     # Clienti associati
Shared Function ListByAssociated(idCliente As Int64) As DataFile.cliente()
Shared Function ListByIdAffialiato(idAffiliato As Integer) As DataFile.cliente()
```

**Eventi**:
- `AfterDelete()`: Elimina utente_registrato, associazioni, richieste
- `Validate()`: Validazione dati personali

#### 3. ditta
**Scopo**: Azienda (affiliata o convenzionata)

**Proprietà**:
- `id As Integer`: ID ditta
- `id_utente_registrato As Integer`: Riferimento utente
- `nome As String`: Nome rappresentante
- `cognome As String`: Cognome rappresentante
- `ragione_sociale As String`: Ragione sociale
- `partita_iva As String`: Partita IVA
- `codice_fiscale As String`: Codice fiscale
- `via As String`: Indirizzo
- `citta As String`: Città
- `provincia As String`: Provincia
- `denominazione As String`: Denominazione azienda
- `id_creatore As Integer`: ID creatore
- `tipo As Integer`: Tipo ditta (affiliata/convenzionata)
- `pec As String`: Email PEC
- `email As String`: Email
- `telefono As String`: Telefono

**Metodi Principali**:
```xojo
Function getAdmin() As DataFile.utente_registrato
Function getPremiAffiliato() As DataFile.premio()
Function getRichieste(Optional codice As String = "") As DataFile.richiesta_premio()
Function getConversione() As DataFile.conversione_punti
Function getIndirizzo() As String
Function getIndirizzoHTML() As String
Shared Function GetByIDUtenteRegistrato(idUtente As Integer) As DataFile.ditta
```

**Eventi**:
- `AfterDelete()`: Gestione eliminazione in base al tipo
- `Validate()`: Validazione dati aziendali

#### 4. premio
**Scopo**: Premio disponibile per i clienti

**Proprietà**:
- `id As Integer`: ID premio
- `descrizione As String`: Descrizione premio
- `prezzo_listino As Double`: Prezzo listino
- `id_ditta_convenzionata As Integer`: Ditta convenzionata
- `prezzo_convenzione As Double`: Prezzo convenzione

**Metodi Principali**:
```xojo
Function getDitta() As DataFile.ditta
Function saldo_associazione(idAffiliato As Integer) As Double
Shared Function ListByIdDitta(idDitta As Integer, Optional criterio As String = "") As DataFile.premio()
```

**Eventi**:
- `Validate()`: Validazione descrizione e prezzi

#### 5. richiesta_premio
**Scopo**: Richiesta di premio da parte di un cliente

**Proprietà**:
- `id As Integer`: ID richiesta
- `id_premio As Integer`: Premio richiesto
- `id_cliente As Integer`: Cliente richiedente
- `codice_univoco As String`: Codice univoco richiesta
- `punti_scaricati As Double`: Punti utilizzati
- `stato_ordine As Integer`: Stato ordine
- `data_richiesta As Date`: Data richiesta

**Metodi Principali**:
```xojo
Function getCliente() As DataFile.cliente
Function getPremio() As DataFile.premio
Function getStatoOrdine() As String
Function setStato(nuovoStato As Integer) As Integer
Shared Function ListByIDCliente(idCliente As Integer) As DataFile.richiesta_premio()
```

**Eventi**:
- `BeforeCreate()`: Imposta data richiesta
- `AfterCreate()`: Crea messaggi e invia email

**Costanti Stato**:
- `ERRORE_RISCONTRATO`: Errore durante aggiornamento
- `NESSUN_PROBLEMA_RISCONTRATO`: Aggiornamento riuscito
- `PREMIO_GIA_CONSEGNATO`: Premio già consegnato
- `PREMIO_GIA_SBLOCCATO`: Premio già sbloccato
- `RICHIESTA_SBLOCCO`: Richiesta di sblocco

#### 6. impiegato
**Scopo**: Impiegato di un affiliato

**Proprietà**:
- `id As Integer`: ID impiegato
- `nome As String`: Nome
- `cognome As String`: Cognome
- `codice_fiscale As String`: Codice fiscale
- `id_affiliato As Integer`: Affiliato di appartenenza
- `password As String`: Password
- `richiesto_cambio_password As Boolean`: Flag cambio password
- `pec As String`: Email PEC
- `id_utente_registrato As Integer`: Riferimento utente
- `permessi_gestione_clienti As Boolean`: Permesso gestione clienti
- `permessi_gestione_associazioni As Boolean`: Permesso associazioni
- `permessi_gestione_prenotazioni As Boolean`: Permesso prenotazioni
- `email As String`: Email

**Metodi Principali**:
```xojo
Function getDitta() As DataFile.ditta
Shared Function GetByCriteria(criterio As String) As DataFile.impiegato()
Shared Function ListByIdAffiliato(idAffiliato As Integer) As DataFile.impiegato()
```

**Eventi**:
- `AfterDelete()`: Elimina utente_registrato associato
- `Validate()`: Validazione dati impiegato

### Entità di Supporto

#### associazione_clienti
**Scopo**: Associazione tra clienti per condivisione punti

**Proprietà**:
- `id As Integer`: ID associazione
- `id_cliente As Integer`: Cliente principale
- `nome As String`: Nome cliente associato
- `cognome As String`: Cognome cliente associato
- `codice_fiscale As String`: Codice fiscale
- `saldo_punti As Int64`: Punti associati

#### associazione_affiliati
**Scopo**: Associazione tra affiliati e premi

**Proprietà**:
- `id As Integer`: ID associazione
- `id_affiliato As Integer`: Affiliato
- `id_premio As Integer`: Premio
- `punti_richiesti As Double`: Punti richiesti

**Eventi**:
- `Validate()`: Controllo punti richiesti > 0

#### conversione_punti
**Scopo**: Configurazione conversione punti per affiliato

**Proprietà**:
- `id As Integer`: ID conversione
- `id_affiliato As Integer`: Affiliato
- `prezzo As Double`: Prezzo in euro
- `punti As Double`: Punti corrispondenti

#### comunicazione
**Scopo**: Messaggi di sistema

**Proprietà**:
- `id As Integer`: ID comunicazione
- `id_richiesta As Integer`: Richiesta associata
- `messaggio As String`: Testo messaggio
- `data_invio As Date`: Data invio

**Eventi**:
- `BeforeCreate()`: Imposta data invio

#### log
**Scopo**: Log delle attività

**Proprietà**:
- `id As Integer`: ID log
- `messaggio As String`: Messaggio log
- `data_invio As Date`: Data/ora
- `id_destinatario As Integer`: Destinatario (opzionale)

**Eventi**:
- `BeforeSave()`: Imposta data invio con timezone

## Classi e Metodi

### Modulo Costanti
Definisce tutte le costanti del sistema:

```xojo
// Tipi utente
Const SUPER_ADMIN As Integer = 1
Const ADMIN As Integer = 2
Const AFFILIATO As Integer = 3
Const CLIENTE As Integer = 4
Const DITTA_CONVENZIONATA As Integer = 5
Const IMPIEGATO As Integer = 6

// Tipi documento
Const CARTAIDENTITA As String = "Carta Identità"
Const PASSAPORTO As String = "Passaporto"
Const PATENTE As String = "Patente"

// Stati ordine
Const STATO_ORDINE_RICHIESTO As Integer = 1
Const STATO_ORDINE_SBLOCCATO As Integer = 2
Const STATO_ORDINE_CONSEGNATO As Integer = 3

// Tipi ditta
Const TIPO_DITTA_AFFILIATA As Integer = 1
Const TIPO_DITTA_CONVENZIONATA As Integer = 2
```

### Modulo Metodi
Contiene funzioni utility e business logic:

#### Funzioni Stringa
```xojo
Function Apici(testo As String) As String
Function DeApici(testo As String) As String
Function sqlify(testo As String) As String
```

#### Funzioni Password
```xojo
Function generaPassword() As String
Function Cripta(password As String) As String
```

#### Funzioni Email
```xojo
Function formattaEmail(email As String) As String
Function InviaEmailAdmin(oggetto As String, messaggio As String, destinatario As String) As Boolean
Function inviaEmailCliente(oggetto As String, messaggio As String, destinatario As String) As Boolean
Function inviaEmailComunicazione(oggetto As String, messaggio As String, destinatario As String) As Boolean
Function inviaEmailPremio(oggetto As String, messaggio As String, destinatario As String) As Boolean
Function InviaPasswordViaEmail(password As String, destinatario As String) As Boolean
```

#### Funzioni Business Logic
```xojo
Function bloccaTutti(lstSuperAdmin as WebListBox) As Boolean
Function sbloccaTutti(lstSuperAdmin as WebListBox) As Boolean
Function nuovaPassword(lstVisualizza_Clienti as WebListBox, idCliente as integer) As Boolean
Function generaCodiceRichiestaUnivoco(idCliente As Integer, idPremio As Integer) As String
```

#### Funzioni Popolamento UI
```xojo
Function popolaLstAffiliati(lst As WebListBox) As Boolean
Function popolaLstClienti(lst As WebListBox) As Boolean
Function popolaLstPremio(lst As WebListBox) As Boolean
Function popolaLstStoricoPremi(lst As WebListBox) As Boolean
Function popolaLstSuperAdmin(lst As WebListBox) As Boolean
// ... molte altre funzioni di popolamento
```

### Classe Session
Gestisce la sessione utente:

**Proprietà**:
- `cambioPasswordRichiesto As Boolean`: Flag cambio password
- `gDB As MySQLCommunityServer`: Connessione database
- `gestioneAssociazioniAffiliato As Boolean`: Permesso associazioni
- `gestioneClientiAffiliato As Boolean`: Permesso gestione clienti
- `gestionePrenotazioniClienteAffiliato As Boolean`: Permesso prenotazioni
- `ID As Int64`: ID utente
- `idImpiegato As Int64`: ID impiegato (-1 se non impiegato)
- `tipoUtente As Integer`: Tipo utente
- `username As String`: Nome utente

**Eventi**:
- `Open()`: Inizializzazione sessione, controllo host, timeout
- `TimedOut()`: Gestione timeout sessione

### Classe PHPEmailSender
Gestisce l'invio email:

**Proprietà**:
- `AccessToken As String`: Token accesso
- `BodyHTML As String`: Corpo HTML
- `FromAddress As String`: Mittente
- `FromName As String`: Nome mittente
- `phpFileURL As String`: URL script PHP
- `Recipient As String`: Destinatario
- `Subject As String`: Oggetto

**Metodi**:
```xojo
Function sendEmail() As Boolean
```

### Modulo DataFile
Gestisce la connessione database:

**Funzioni**:
```xojo
Function OpenDB() As Boolean
Function CloseDB() As Boolean
Sub Register(db as MySQLCommunityServer)
```

## Interfaccia Utente

### Pagine Principali

#### wpLogin
**Scopo**: Pagina di accesso al sistema

**Componenti**:
- `ccLogin`: Container login principale
- Logo sistema

**Funzionalità**:
- Autenticazione utenti
- Redirect in base al tipo utente

#### wpAdmin
**Scopo**: Dashboard amministratore

**Componenti**:
- `ccAdmin`: Container principale admin
- Controllo cambio password obbligatorio

**Funzionalità**:
- Gestione affiliati
- Gestione clienti
- Gestione premi
- Visualizzazione statistiche

#### wpClienti
**Scopo**: Dashboard cliente

**Componenti**:
- Header con logo cliente
- `ccContenutoCliente`: Contenuto principale
- Pulsanti logout e cambio password

**Funzionalità**:
- Visualizzazione punti
- Richiesta premi
- Storico richieste
- Comunicazioni

#### wpDitte
**Scopo**: Dashboard ditte convenzionate

**Componenti**:
- Lista messaggi
- Campo ricerca
- Navigazione premi e richieste

**Funzionalità**:
- Gestione premi
- Visualizzazione richieste
- Gestione messaggi

#### wpSuperAdmin
**Scopo**: Dashboard super amministratore

**Componenti**:
- `ccGestioneSuperAdmin`: Container gestione

**Funzionalità**:
- Gestione completa sistema
- Gestione super admin
- Log sistema
- Configurazioni avanzate

### Finestre di Dialogo

#### wdCambioPassword
**Scopo**: Cambio password utente

**Componenti**:
- Campo password (2 volte)
- Pulsante conferma
- Pulsante chiusura

**Funzionalità**:
- Validazione password
- Aggiornamento database
- Gestione cambio obbligatorio

#### wdPrenotaPremio
**Scopo**: Richiesta premio

**Componenti**:
- Lista convenzionati
- Lista premi
- Pulsante richiesta

**Funzionalità**:
- Selezione convenzionato
- Visualizzazione premi disponibili
- Controllo punti sufficienti
- Creazione richiesta

#### wdConversionePunti
**Scopo**: Configurazione conversione punti

**Componenti**:
- Campo importo
- Campo punti
- Pulsante salva

**Funzionalità**:
- Configurazione rapporto euro/punti
- Salvataggio configurazione

### Componenti Riutilizzabili

#### ccLogin
**Scopo**: Form di login

**Componenti**:
- `ccLoginPane`: Pannello login

#### ccAdmin
**Scopo**: Pannello amministratore

**Componenti**:
- `ccAdminInterno`: Contenuto interno
- `ccGestioneAffiliatoInterno`: Gestione affiliati
- `ccGestioneDittaInterno`: Gestione ditte
- `ccVisualizzazionePremiInterno`: Visualizzazione premi
- `ccVisualizzaRichiestePremiInterno`: Richieste premi
- `ccPremiAdminInterno`: Gestione premi admin
- `ccVisualizzaLogInterno`: Log sistema

#### ccContenutoCliente
**Scopo**: Contenuto cliente

**Componenti**:
- `ccComunicazioniClienteInterno`: Comunicazioni
- Pannelli gestione punti e premi

## Database Schema

### Tabelle Principali

#### utente_registrato
```sql
CREATE TABLE utente_registrato (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    tipo INT NOT NULL,
    attivo BOOLEAN DEFAULT TRUE,
    tentativi_accesso INT DEFAULT 0,
    richiesto_cambio_password BOOLEAN DEFAULT FALSE
);
```

#### cliente
```sql
CREATE TABLE cliente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_utente_registrato INT NOT NULL,
    nome VARCHAR(255) NOT NULL,
    cognome VARCHAR(255) NOT NULL,
    codice_fiscale VARCHAR(16) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(255),
    saldo_punti BIGINT DEFAULT 0,
    ha_pagina BOOLEAN DEFAULT FALSE,
    id_affiliato INT,
    id_gruppo INT,
    FOREIGN KEY (id_utente_registrato) REFERENCES utente_registrato(id),
    FOREIGN KEY (id_affiliato) REFERENCES ditta(id)
);
```

#### ditta
```sql
CREATE TABLE ditta (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_utente_registrato INT NOT NULL,
    nome VARCHAR(255) NOT NULL,
    cognome VARCHAR(255) NOT NULL,
    ragione_sociale VARCHAR(255),
    partita_iva VARCHAR(11),
    codice_fiscale VARCHAR(16),
    via VARCHAR(255),
    citta VARCHAR(255),
    provincia VARCHAR(2),
    denominazione VARCHAR(255),
    id_creatore INT,
    tipo INT NOT NULL,
    pec VARCHAR(255),
    email VARCHAR(255),
    telefono VARCHAR(20),
    FOREIGN KEY (id_utente_registrato) REFERENCES utente_registrato(id),
    FOREIGN KEY (id_creatore) REFERENCES ditta(id)
);
```

#### premio
```sql
CREATE TABLE premio (
    id INT PRIMARY KEY AUTO_INCREMENT,
    descrizione TEXT NOT NULL,
    prezzo_listino DECIMAL(10,2) NOT NULL,
    id_ditta_convenzionata INT NOT NULL,
    prezzo_convenzione DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_ditta_convenzionata) REFERENCES ditta(id)
);
```

#### richiesta_premio
```sql
CREATE TABLE richiesta_premio (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_premio INT NOT NULL,
    id_cliente INT NOT NULL,
    codice_univoco VARCHAR(255) UNIQUE NOT NULL,
    punti_scaricati DECIMAL(10,2) NOT NULL,
    stato_ordine INT NOT NULL,
    data_richiesta DATETIME NOT NULL,
    FOREIGN KEY (id_premio) REFERENCES premio(id),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id)
);
```

### Tabelle di Supporto

#### associazione_clienti
```sql
CREATE TABLE associazione_clienti (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    nome VARCHAR(255) NOT NULL,
    cognome VARCHAR(255) NOT NULL,
    codice_fiscale VARCHAR(16) NOT NULL,
    saldo_punti BIGINT DEFAULT 0,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id)
);
```

#### associazione_affiliati
```sql
CREATE TABLE associazione_affiliati (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_affiliato INT NOT NULL,
    id_premio INT NOT NULL,
    punti_richiesti DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_affiliato) REFERENCES ditta(id),
    FOREIGN KEY (id_premio) REFERENCES premio(id)
);
```

#### conversione_punti
```sql
CREATE TABLE conversione_punti (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_affiliato INT NOT NULL,
    prezzo DECIMAL(10,2) NOT NULL,
    punti DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_affiliato) REFERENCES ditta(id)
);
```

#### impiegato
```sql
CREATE TABLE impiegato (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cognome VARCHAR(255) NOT NULL,
    codice_fiscale VARCHAR(16) UNIQUE NOT NULL,
    id_affiliato INT NOT NULL,
    password VARCHAR(255) NOT NULL,
    richiesto_cambio_password BOOLEAN DEFAULT FALSE,
    pec VARCHAR(255),
    id_utente_registrato INT NOT NULL,
    permessi_gestione_clienti BOOLEAN DEFAULT FALSE,
    permessi_gestione_associazioni BOOLEAN DEFAULT FALSE,
    permessi_gestione_prenotazioni BOOLEAN DEFAULT FALSE,
    email VARCHAR(255),
    FOREIGN KEY (id_affiliato) REFERENCES ditta(id),
    FOREIGN KEY (id_utente_registrato) REFERENCES utente_registrato(id)
);
```

#### comunicazione
```sql
CREATE TABLE comunicazione (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_richiesta INT NOT NULL,
    messaggio TEXT NOT NULL,
    data_invio DATETIME NOT NULL,
    FOREIGN KEY (id_richiesta) REFERENCES richiesta_premio(id)
);
```

#### log
```sql
CREATE TABLE log (
    id INT PRIMARY KEY AUTO_INCREMENT,
    messaggio TEXT NOT NULL,
    data_invio DATETIME NOT NULL,
    id_destinatario INT DEFAULT -1
);
```

## Sicurezza

### Autenticazione
- **Password**: Hash MD5 (da aggiornare a bcrypt)
- **Sessioni**: Timeout 5 minuti
- **Tentativi**: Controllo tentativi accesso
- **Host**: Verifica host per debug/release

### Autorizzazione
- **Ruoli**: Controllo accesso basato su tipo utente
- **Permessi**: Gestione granulare per impiegati
- **Validazione**: Controlli su tutti i form

### Validazione Dati
- **Input**: Sanitizzazione input utente
- **SQL**: Protezione injection
- **Email**: Validazione formato email
- **Codice Fiscale**: Validazione formato italiano

## Configurazione

### Database
```xojo
// Debug
Session.gDB.Host = "localhost"
Session.gDB.DatabaseName = "punti_salute_debug"
Session.gDB.Username = "debug_user"
Session.gDB.Password = "debug_pass"

// Release
Session.gDB.Host = "production_host"
Session.gDB.DatabaseName = "punti_salute"
Session.gDB.Username = "prod_user"
Session.gDB.Password = "prod_pass"
```

### Email
```xojo
// DatiEmail Module
Const CHIAVE_CLASSE_EMAIL As String = "email_key"
Const INDIRIZZO_EMAIL As String = "smtp.example.com"
Const NOME_UTENTE_EMAIL As String = "email_user"
Const PASSWORD_EMAIL As String = "email_pass"
Const PORTA_EMAIL As String = "587"
```

### Sessioni
```xojo
// Session timeout
Session.Timeout = 300  // 5 minuti

// Host security
If Session.Host <> "localhost" And DebugBuild Then
    // Security check
End If
```

## API e Servizi

### Email Service
**Endpoint**: PHP script esterno
**Metodo**: HTTPSocket POST
**Parametri**:
- `AccessToken`: Token autenticazione
- `FromAddress`: Mittente
- `FromName`: Nome mittente
- `Recipient`: Destinatario
- `Subject`: Oggetto
- `BodyHTML`: Corpo HTML

### Database Service
**Tipo**: MySQL Community Server
**Pattern**: ActiveRecord
**Connessione**: Singleton per sessione
**Transazioni**: Gestite automaticamente

### Logging Service
**Tipo**: Database logging
**Livelli**: Info, Warning, Error
**Rotazione**: Manuale
**Archiviazione**: Database

---

*Documentazione tecnica generata automaticamente dal sistema di analisi del codice*
