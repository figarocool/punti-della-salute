# Punti della Salute - Sistema di Gestione Fedeltà

## Panoramica del Progetto

**Punti della Salute** è un sistema web-based sviluppato in Xojo Web2 per la gestione di programmi fedeltà nel settore sanitario. Il sistema permette la gestione di clienti, affiliati, premi e conversioni di punti, con un'architettura multi-ruolo che supporta diversi tipi di utenti.

## Architettura del Sistema

### Tecnologie Utilizzate
- **Framework**: Xojo Web2
- **Database**: MySQL Community Server
- **Pattern**: ActiveRecord per l'accesso ai dati
- **Comunicazione**: Email via PHP script esterno

### Struttura del Progetto

```
puntidellasalute/
├── BKS/                          # Framework ActiveRecord
├── DataFile/                     # Modelli di dati e classi database
├── Login/                        # Componenti di autenticazione
├── PaginaAdmin/                  # Interfaccia amministratore
├── PaginaCliente/                # Interfaccia cliente
├── PaginaDitta/                  # Interfaccia ditte convenzionate
├── PaginaSAdmin/                 # Interfaccia super amministratore
├── Pagina Affiliati/             # Interfaccia affiliati
├── Dialog/                       # Finestre di dialogo
├── Stili Generali/               # Stili CSS
├── Classi/                       # Classi utility
└── Images/                       # Risorse grafiche
```

## Ruoli Utente

### 1. Super Amministratore (`SUPER_ADMIN`)
- **Funzioni**: Gestione completa del sistema
- **Accesso**: Tutte le funzionalità
- **Interfaccia**: `wpSuperAdmin` con `ccGestioneSuperAdmin`

### 2. Amministratore (`ADMIN`)
- **Funzioni**: Gestione affiliati, clienti, premi
- **Accesso**: Funzioni amministrative limitate
- **Interfaccia**: `wpAdmin` con `ccAdmin`

### 3. Affiliato (`AFFILIATO`)
- **Funzioni**: Gestione clienti associati, visualizzazione premi
- **Accesso**: Gestione clienti e visualizzazione dati
- **Interfaccia**: `Pagina Affiliati`

### 4. Cliente (`CLIENTE`)
- **Funzioni**: Visualizzazione punti, richiesta premi
- **Accesso**: Solo proprie informazioni e premi
- **Interfaccia**: `wpClienti` con `ccContenutoCliente`

### 5. Ditta Convenzionata (`DITTA_CONVENZIONATA`)
- **Funzioni**: Gestione premi, visualizzazione richieste
- **Accesso**: Gestione premi e richieste
- **Interfaccia**: `wpDitte`

### 6. Impiegato (`IMPIEGATO`)
- **Funzioni**: Gestione clienti per conto dell'affiliato
- **Accesso**: Limitato ai clienti dell'affiliato
- **Interfaccia**: Varia in base ai permessi

## Modelli di Dati Principali

### Entità Core

#### `utente_registrato`
- **Scopo**: Utente base del sistema
- **Proprietà**: `id`, `username`, `password`, `tipo`, `attivo`, `tentativi_accesso`, `richiesto_cambio_password`
- **Metodi**: `FindByID`, `List`, `ListByUsername`, `SaveWithoutPassword`

#### `cliente`
- **Scopo**: Cliente del programma fedeltà
- **Proprietà**: `id`, `id_utente_registrato`, `nome`, `cognome`, `codice_fiscale`, `telefono`, `email`, `saldo_punti`, `ha_pagina`, `id_affiliato`, `id_gruppo`
- **Metodi**: `getSaldo`, `scaricaPunti`, `getAssociati`, `ListByAssociated`

#### `ditta`
- **Scopo**: Azienda (affiliata o convenzionata)
- **Proprietà**: `id`, `id_utente_registrato`, `nome`, `cognome`, `ragione_sociale`, `partita_iva`, `codice_fiscale`, `via`, `citta`, `provincia`, `denominazione`, `id_creatore`, `tipo`, `pec`, `email`, `telefono`
- **Metodi**: `getAdmin`, `getPremiAffiliato`, `getRichieste`, `ListByAssociati`

#### `premio`
- **Scopo**: Premio disponibile per i clienti
- **Proprietà**: `id`, `descrizione`, `prezzo_listino`, `id_ditta_convenzionata`, `prezzo_convenzione`
- **Metodi**: `getDitta`, `saldo_associazione`, `ListByIdDitta`

#### `richiesta_premio`
- **Scopo**: Richiesta di premio da parte di un cliente
- **Proprietà**: `id`, `id_premio`, `id_cliente`, `codice_univoco`, `punti_scaricati`, `stato_ordine`, `data_richiesta`
- **Metodi**: `getCliente`, `getPremio`, `setStato`, `getStatoOrdine`

### Entità di Supporto

#### `associazione_clienti`
- **Scopo**: Associazione tra clienti per condivisione punti
- **Proprietà**: `id`, `id_cliente`, `nome`, `cognome`, `codice_fiscale`, `saldo_punti`

#### `associazione_affiliati`
- **Scopo**: Associazione tra affiliati e premi
- **Proprietà**: `id`, `id_affiliato`, `id_premio`, `punti_richiesti`

#### `conversione_punti`
- **Scopo**: Configurazione conversione punti per affiliato
- **Proprietà**: `id`, `id_affiliato`, `prezzo`, `punti`

#### `impiegato`
- **Scopo**: Impiegato di un affiliato
- **Proprietà**: `id`, `nome`, `cognome`, `codice_fiscale`, `id_affiliato`, `password`, `richiesto_cambio_password`, `pec`, `id_utente_registrato`, `permessi_gestione_clienti`, `permessi_gestione_associazioni`, `permessi_gestione_prenotazioni`, `email`

#### `comunicazione`
- **Scopo**: Messaggi di sistema
- **Proprietà**: `id`, `id_richiesta`, `messaggio`, `data_invio`

#### `log`
- **Scopo**: Log delle attività
- **Proprietà**: `id`, `messaggio`, `data_invio`, `id_destinatario`

## Funzionalità Principali

### 1. Sistema di Autenticazione
- **Login**: Verifica credenziali e tipo utente
- **Sessioni**: Gestione timeout (5 minuti)
- **Cambio Password**: Forzato per nuovi utenti
- **Sicurezza**: Controllo host per debug/release

### 2. Gestione Punti
- **Saldo**: Calcolo punti totali (inclusi associati)
- **Scarico**: Deduzione punti per richieste premi
- **Conversione**: Configurazione rapporto punti/euro per affiliato
- **Associazioni**: Condivisione punti tra clienti

### 3. Sistema Premi
- **Catalogo**: Premi disponibili per affiliato
- **Richiesta**: Processo di richiesta premi
- **Stati**: Gestione stati ordine (richiesto, sbloccato, consegnato)
- **Notifiche**: Email automatiche per cambi stato

### 4. Gestione Utenti
- **Clienti**: Registrazione, associazione, gestione punti
- **Affiliati**: Gestione aziende affiliate
- **Impiegati**: Gestione dipendenti con permessi specifici
- **Super Admin**: Gestione completa sistema

### 5. Comunicazioni
- **Email**: Invio automatico notifiche
- **Messaggi**: Sistema messaggi interno
- **Log**: Tracciamento attività

## Interfaccia Utente

### Pagine Principali
- **`wpLogin`**: Pagina di accesso
- **`wpAdmin`**: Dashboard amministratore
- **`wpClienti`**: Dashboard cliente
- **`wpDitte`**: Dashboard convenzionate
- **`wpSuperAdmin`**: Dashboard super amministratore

### Finestre di Dialogo
- **`wdCambioPassword`**: Cambio password
- **`wdPrenotaPremio`**: Richiesta premi
- **`wdConversionePunti`**: Configurazione conversione
- **`wdCalendario`**: Selezione date
- **Varie finestre di gestione**: Clienti, affiliati, premi, etc.

### Componenti Riutilizzabili
- **`ccLogin`**: Form di login
- **`ccAdmin`**: Pannello amministratore
- **`ccContenutoCliente`**: Contenuto cliente
- **`ccGestioneSuperAdmin`**: Gestione super admin

## Configurazione Database

### Connessione
- **Debug**: Configurazione per sviluppo
- **Release**: Configurazione per produzione
- **Timeout**: Gestione sessioni

### Tabelle Principali
- `utente_registrato`: Utenti del sistema
- `cliente`: Clienti del programma
- `ditta`: Aziende affiliate/convenzionate
- `premio`: Premi disponibili
- `richiesta_premio`: Richieste premi
- `associazione_clienti`: Associazioni clienti
- `associazione_affiliati`: Associazioni affiliati-premi
- `conversione_punti`: Configurazioni conversione
- `impiegato`: Impiegati affiliati
- `comunicazione`: Messaggi sistema
- `log`: Log attività

## Sicurezza

### Autenticazione
- **Password**: Hash MD5 (da aggiornare)
- **Sessioni**: Timeout automatico
- **Tentativi**: Controllo tentativi accesso
- **Host**: Verifica host per sicurezza

### Autorizzazione
- **Ruoli**: Controllo accesso basato su tipo utente
- **Permessi**: Gestione granulare per impiegati
- **Validazione**: Controlli su tutti i form

## Email e Notifiche

### Sistema Email
- **PHP Script**: Invio email esterno
- **Configurazione**: Parametri SMTP in `DatiEmail`
- **Tipi**: Notifiche premi, comunicazioni, password

### Notifiche Automatiche
- **Richiesta Premio**: Notifica admin e ditta
- **Cambio Stato**: Notifica interessati
- **Password**: Invio nuova password

## Logging e Monitoraggio

### Log Sistema
- **Attività**: Tracciamento operazioni
- **Errori**: Log errori database
- **Accessi**: Monitoraggio login

### Debug
- **Build**: Distinzione debug/release
- **Log**: Output debug per sviluppo
- **Timezone**: Gestione fuso orario

## Configurazione e Deploy

### File di Configurazione
- **Database**: Parametri connessione
- **Email**: Configurazione SMTP
- **Costanti**: Valori sistema

### Build
- **Debug**: Configurazione sviluppo
- **Release**: Configurazione produzione
- **Host**: Controllo ambiente

## Note Tecniche

### Limitazioni Attuali
- **Password**: Hash MD5 (raccomandato upgrade a bcrypt)
- **Sicurezza**: Miglioramenti necessari per produzione
- **Performance**: Ottimizzazioni database possibili

### Estensioni Future
- **API**: Esposizione servizi REST
- **Mobile**: App mobile companion
- **Analytics**: Dashboard analytics avanzate
- **Integrazioni**: Connessioni sistemi esterni

## Supporto e Manutenzione

### Backup
- **Database**: Backup regolari MySQL
- **File**: Backup file progetto
- **Log**: Archiviazione log sistema

### Monitoraggio
- **Performance**: Monitoraggio query database
- **Errori**: Controllo log errori
- **Sicurezza**: Audit accessi

---

*Documentazione generata automaticamente dal sistema di analisi del codice*
