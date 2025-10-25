#tag Module
Protected Module Metodi
	#tag Method, Flags = &h0
		Function Apici(s As String) As String
		  //Mette al posto di "////" un apice
		  
		  Return s.ReplaceAll("////", "'")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub bloccaTutti(lstSuperAdmin as WebListBox)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim tipoUtente as integer
		  tipoUtente = lstSuperAdmin.CellTag(lstSuperAdmin.ListIndex,4)
		  
		  if tipoUtente = Costanti.SUPER_ADMIN then
		    MsgBox "Un SuperAdmin non ha utenti affiliati"
		    exit sub
		  end if
		  
		  dim idAdmin as integer
		  idAdmin = lstSuperAdmin.RowTag(lstSuperAdmin.ListIndex)
		  dim unAdmin as DataFile.super_admin
		  unAdmin = datafile.super_admin.FindByID(idAdmin)
		  dim unUtente as DataFile.utente_registrato
		  unUtente = datafile.utente_registrato.FindByID(unAdmin.id_utente_registrato)
		  
		  dim listaAffiliati() as DataFile.ditta
		  listaAffiliati = datafile.ditta.ListByIdCreatore(unAdmin.id_utente_registrato)
		  
		  if listaAffiliati = nil then
		    MsgBox "Non sono disponibili affiliati o ditte"
		    exit sub
		  end if
		  //blocco l'admin
		  unUtente.attivo = false
		  unUtente.save
		  //Prendo tutte le ditte
		  for each affiliato as datafile.ditta in listaAffiliati
		    
		    //Controllo se è affiliato
		    if affiliato.tipo = costanti.TIPO_DITTA_AFFILIATA then
		      
		      //Prendo l'account di registrazione dell'affiliato
		      dim idAffiliatoRegistrato as integer
		      dim affiliatoRegistrato as DataFile.utente_registrato
		      idAffiliatoRegistrato = affiliato.id_utente_registrato
		      affiliatoRegistrato = datafile.utente_registrato.FindByID(idAffiliatoRegistrato)
		      
		      //blocco l'account
		      
		      affiliatoRegistrato.attivo = false
		      affiliatoRegistrato.save
		      
		      //prendo la lista degli impiegati
		      dim listaImpiegati() as DataFile.impiegato
		      dim unAffiliato as DataFile.ditta
		      
		      unAffiliato = datafile.ditta.GetByIDUtenteRegistrato(idAffiliatoRegistrato)
		      listaImpiegati = datafile.impiegato.ListByIdAffiliato(unAffiliato.id)
		      
		      if listaImpiegati <> nil then
		        for each impiegato as DataFile.impiegato in listaImpiegati
		          dim idImpiegatoRegistrato as integer
		          dim impiegatoRegistrato as DataFile.utente_registrato
		          idImpiegatoRegistrato = impiegato.id_utente_registrato
		          impiegatoRegistrato = datafile.utente_registrato.FindByID(idImpiegatoRegistrato)
		          //blocco l'account
		          impiegatoRegistrato.attivo = false
		          impiegatoRegistrato.Save
		        next
		      end if
		      
		      //Prendo la lista dei clienti dell'affiliato
		      dim listaClienti() as DataFile.cliente
		      listaClienti = datafile.cliente.ListByIdAffialiato(idAffiliatoRegistrato)
		      
		      //se esistono clienti prendo l'account di registrazione relativo ad ogni cliente
		      if listaClienti <> nil then
		        for each cliente as datafile.cliente in listaClienti
		          dim idClienteRegistrato as integer
		          dim clienteRegistrato as DataFile.utente_registrato
		          idClienteRegistrato = cliente.id_utente_registrato
		          clienteRegistrato = datafile.utente_registrato.FindByID(idClienteRegistrato)
		          //blocco l'account
		          
		          clienteRegistrato.attivo = false
		          clienteRegistrato.save
		        next
		      end if
		      
		      //controllo se è ditta convenzionata
		    elseif affiliato.tipo = costanti.TIPO_DITTA_CONVENZIONATA then
		      dim idDittaRegistrata as integer
		      dim dittaRegistrata as DataFile.utente_registrato
		      //prendo l'account di registrazione della ditta
		      idDittaRegistrata = affiliato.id_utente_registrato
		      dittaRegistrata = datafile.utente_registrato.FindByID(idDittaRegistrata)
		      //blocco  l'account
		      
		      dittaRegistrata.attivo = false
		      dittaRegistrata.Save
		    end if
		  next
		  
		  unAdmin.blocco_affiliati = true
		  unAdmin.Save
		  
		  CloseDB
		  
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Cripta(s As String) As String
		  Return EncodeHex(MD5(DeApici(s)))
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function DeApici(s As String) As String
		  //Mette al posto di "'" il set di caratteri "////"
		  Return s.ReplaceAll("'", "////")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function formattaEmail(messaggio as string) As string
		  dim s as string
		  s = messaggio.ReplaceAll(Chr(10),"<br>").ReplaceAll(chr(13),"<br>").ReplaceAll("è", "&egrave;").ReplaceAll("ì", "&igrave;").ReplaceAll("ò", "&ograve;")
		  
		  
		  return s
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function generaCodiceRichiestaUnivoco(idCliente As Integer, idPremio As Integer) As String
		  dim adesso As new Date
		  
		  dim codiceOutput As String
		  
		  dim stringaDaCriptare As String
		  stringaDaCriptare = Format(adesso.TotalSeconds, "############################################################") + Format(idCliente, "#################") + Format(idPremio, "####################")
		  
		  dim stringaCriptata As String
		  stringaCriptata = Cripta(stringaDaCriptare)
		  
		  dim lista() As DataFile.richiesta_premio
		  lista = DataFile.richiesta_premio.ListByCode(stringaCriptata)
		  
		  if UBound(lista) = -1 then
		    codiceOutput = stringaCriptata
		  Else
		    codiceOutput = generaCodiceRichiestaUnivoco(idCliente, idPremio) 
		  end if
		  
		  Return codiceOutput
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function generaPassword() As String
		  dim j as integer
		  dim password as string
		  dim lettere() as string
		  lettere = array("a","b","c","d","e","f","g","h","i","l","m","n","o","p","q","r","s","t","u","v","z","j","k","w","y","0","1","2","3","4","5","6","7","8","9")
		  
		  for i as integer =  0 to 9
		    dim r as new random
		    j = r.InRange(0,Ubound(lettere))
		    password = password + lettere(j)
		  next
		  
		  return password
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub InviaEmailAdmin(email as string, messaggio as string)
		  dim emailSender As new PHPEmailSender
		  emailSender.phpFileURL = "http://software.ipuntidellasalute.it/Includes/sendMail.php"
		  emailSender.FromAddress = NOME_UTENTE_EMAIL
		  emailSender.FromName = "I Punti Della Salute"
		  
		  emailSender.Recipient = email
		  emailSender.Subject = "Consegna Premio"
		  emailSender.BodyHTML = messaggio
		  emailSender.AccessToken = CHIAVE_CLASSE_EMAIL
		  emailSender.sendEmail()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub inviaEmailCliente(codiceUnivoco as string, emailCliente as string, unPremio As DataFile.premio , unAffiliato as DataFile.ditta)
		  dim indirizzoDitta as string
		  indirizzoDitta= unAffiliato.getIndirizzoHTML(unPremio.id)
		  
		  Dim s As String
		  s =  "Hai richiesto il premio: <b>"+unPremio.descrizione+"</b><br><br>"
		  s = s + "Il tuo codice univoco &egrave; ""<b>"+codiceUnivoco+"</b>""<br><br>"
		  s = s + "Recati presso:<br>" +indirizzoDitta+ "<br><br>"
		  s = s + "Prima di recarti alla ditta,controlla che il premio venga contrassegnato come ""Da Ritirare"" nello storico dei premi che hai richiesto."
		  s = s + "<br> Cordiali saluti."
		  
		  
		  dim emailSender As new PHPEmailSender
		  emailSender.phpFileURL = "http://software.ipuntidellasalute.it/Includes/sendMail.php"
		  emailSender.FromAddress = NOME_UTENTE_EMAIL
		  emailSender.FromName = "I Punti Della Salute"
		  
		  emailSender.Recipient = emailCliente
		  emailSender.Subject = "Richiesta Premio"
		  emailSender.BodyHTML = s
		  emailSender.AccessToken = CHIAVE_CLASSE_EMAIL
		  
		  emailSender.sendEmail()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub inviaEmailComunicazione(idDitta as int64 , emailCliente as string , Messaggio as string ,premio as string)
		  dim unaDitta as datafile.ditta
		  unaDitta = datafile.ditta.GetByIDUtenteRegistrato(idDitta)
		  
		  //Invio email
		  dim emailSender As new PHPEmailSender
		  emailSender.phpFileURL = "http://software.ipuntidellasalute.it/Includes/sendMail.php"
		  emailSender.FromAddress = unaDitta.email
		  
		  emailSender.Recipient = emailCliente
		  emailSender.Subject = "Comunicazione sul premio: "+premio
		  emailSender.BodyHTML = formattaEmail(Messaggio)
		  emailSender.AccessToken = CHIAVE_CLASSE_EMAIL
		  emailSender.sendEmail()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub inviaEmailPremio(emailAdmin As String, corpoMailAdmin As string,  emailDitta As String, corpoMailDitta As String)
		  //Invio email 1
		  dim emailSender As new PHPEmailSender
		  emailSender.phpFileURL = "http://software.ipuntidellasalute.it/Includes/sendMail.php"
		  emailSender.FromAddress = NOME_UTENTE_EMAIL
		  
		  emailSender.Recipient = emailDitta
		  emailSender.Subject =  "Richiesta Premio"
		  emailSender.BodyHTML = corpoMailDitta
		  emailSender.AccessToken = CHIAVE_CLASSE_EMAIL
		  
		  emailSender.sendEmail()
		  
		  //Invio email 2
		  emailSender = new PHPEmailSender
		  emailSender.phpFileURL = "http://software.ipuntidellasalute.it/Includes/sendMail.php"
		  emailSender.FromAddress = NOME_UTENTE_EMAIL
		  
		  emailSender.Recipient = emailAdmin
		  emailSender.Subject = "Richiesta Premio"
		  emailSender.BodyHTML = corpoMailAdmin
		  emailSender.AccessToken = CHIAVE_CLASSE_EMAIL
		  
		  emailSender.sendEmail()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub InviaPasswordViaEmail(username As String, password As String, email As String)
		  dim corpo As String 
		  corpo = "Ci è pervenuta la sua richiesta di iscrizione al servizio Raccolta Punti de ""I Punti della Salute"""+EndOfLine
		  corpo = corpo + "Il nome utente che dovrai usare per l'accesso è <b>" + username + "</b>"+EndOfLine
		  corpo = corpo + "La password che le è stata assegnata è <b>" + password+"</b>"+EndOfLine+EndOfLine
		  corpo = corpo + "Acceda al seguente link: <a href=""" + host + """>"+host+"</a>"+EndOfLine+EndOfLine
		  corpo = corpo + "Se il link non funziona, copia ed incolla il collegamento nella barra degli indirizzi del tuo browser."+EndOfLine
		  corpo = corpo + "Cordiali saluti"
		  
		  
		  //Invio email
		  dim emailSender As new PHPEmailSender
		  emailSender.phpFileURL = "http://software.ipuntidellasalute.it/Includes/sendMail.php"
		  emailSender.FromAddress = NOME_UTENTE_EMAIL
		  
		  emailSender.Recipient = email
		  emailSender.Subject = "Iscrizione al servizio ""I punti della salute"""
		  emailSender.BodyHTML = formattaEmail(corpo)
		  emailSender.AccessToken = CHIAVE_CLASSE_EMAIL
		  emailSender.sendEmail()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub nuovaPassword(lstVisualizza_Clienti as WebListBox, idCliente as integer)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim unUtente as DataFile.utente_registrato
		  
		  idCliente = lstVisualizza_Clienti.RowTag(lstVisualizza_Clienti.ListIndex).IntegerValue
		  unUtente = datafile.utente_registrato.FindByID(idCliente)
		  
		  if unUtente = nil then
		    MsgBox "Il cliente non ha una password in quanto non ha una  propria pagina"
		    exit sub
		  end if
		  
		  dim unCliente As DataFile.cliente
		  unCliente = DataFile.cliente.FindByIDRegistrazione(idCliente)
		  
		  dim pass As String
		  pass = generaPassword()
		  unUtente.password = Cripta(pass)
		  
		  InviaPasswordViaEmail(unUtente.username, pass, unCliente.email)
		  
		  unUtente.Save
		  MsgBox " La nuova password è stata inviata al cliente"
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstAffiliati(lstAffiliati As WebListBox)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  lstAffiliati.DeleteAllRows
		  
		  dim affiliati() As DataFile.ditta
		  affiliati = DataFile.ditta.List("id_creatore = "+CStr(Session.ID) + " AND tipo="+CStr(TIPO_DITTA_AFFILIATA))
		  
		  for Each unAffiliato As DataFile.ditta in affiliati
		    lstAffiliati.AddRow unAffiliato.ragione_sociale
		    lstAffiliati.Cell(lstAffiliati.LastIndex, 1) = unAffiliato.nome
		    lstAffiliati.Cell(lstAffiliati.LastIndex, 2) = unAffiliato.cognome
		    lstAffiliati.Cell(lstAffiliati.LastIndex, 3) = unAffiliato.citta
		    lstAffiliati.Cell(lstAffiliati.LastIndex, 4) = unAffiliato.telefono
		    lstAffiliati.RowTag(lstAffiliati.LastIndex) = unAffiliato.id
		    lstAffiliati.CellTag(lstAffiliati.LastIndex,2) = unAffiliato.id_utente_registrato
		  next
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstAssociaConvenzionato(lstAssociaConvenzionato as WebListBox,idAffiliato as integer , idCreatore as integer)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  lstAssociaConvenzionato.DeleteAllRows
		  
		  dim associazione() as DataFile.ditta
		  
		  associazione = DataFile.ditta.List("id_creatore="+Str(idCreatore)+ " AND tipo="+Str(TIPO_DITTA_CONVENZIONATA))'datafile.ditta.ListByNotAssocied(idAffiliato,idCreatore)
		  
		  if associazione = nil then
		    MsgBox "Impossibile prelevare le informazioni della ditta"
		    exit sub
		  end if
		  
		  for each associazioni as DataFile.ditta in associazione
		    lstAssociaConvenzionato.AddRow(associazioni.denominazione)
		    lstAssociaConvenzionato.RowTag(lstAssociaConvenzionato.LastIndex) = associazioni.id
		    
		  next
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstClienti(lstClienti As WebListBox)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  lstClienti.DeleteAllRows
		  
		  dim unAffiliato As DataFile.ditta
		  
		  if Session.tipoUtente = Costanti.AFFILIATO then
		    unAffiliato = DataFile.ditta.GetByIDUtenteRegistrato(Session.ID)
		  else
		    dim unImpiegato as DataFile.impiegato
		    unImpiegato = datafile.impiegato.FindByIDRegistrazione(Session.ID)
		    unAffiliato = unImpiegato.getDitta
		  end if
		  
		  if unAffiliato = Nil then
		    MsgBox "Impossibile prelevare le informazioni sulla ditta"
		    exit sub
		  end if
		  
		  dim clienti() As DataFile.cliente
		  clienti = DataFile.cliente.List("id_affiliato = "+Str(unAffiliato.id_utente_registrato))
		  
		  for Each unCliente As DataFile.cliente in clienti
		    lstClienti.AddRow unCliente.nome
		    lstClienti.Cell(lstClienti.LastIndex, 1) = unCliente.cognome
		    lstClienti.Cell(lstClienti.LastIndex, 2) = unCliente.codice_fiscale
		    lstClienti.Cell(lstClienti.LastIndex, 3) = CStr(unCliente.saldo_punti)
		    lstClienti.CellTag(lstClienti.LastIndex, 2) = unCliente.id_affiliato
		    lstClienti.RowTag(lstClienti.LastIndex) = unCliente.id
		  next
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstClientiAssociati(lstClientiAffiliati As WebListBox, idCliente As Integer)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  //Prendo la lista di clienti associati
		  dim listaClientiAssociati() As DataFile.associazione_clienti
		  listaClientiAssociati = DataFile.associazione_clienti.ListByAssociated(idCliente)
		  
		  CloseDB
		  
		  lstClientiAffiliati.DeleteAllRows()
		  //Stampo tutti i clienti associati
		  for Each clienteAssociato As DataFile.associazione_clienti in listaClientiAssociati
		    lstClientiAffiliati.AddRow(clienteAssociato.nome, clienteAssociato.cognome, clienteAssociato.codice_fiscale, Str(clienteAssociato.saldo_punti))
		    lstClientiAffiliati.RowTag(lstClientiAffiliati.LastIndex) = clienteAssociato.id
		  next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstComunicazioniClienti(lstComunicazioni As WebListBox, idClienteRegistrato As Integer)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim lista() As DataFile.comunicazione
		  lista = DataFile.comunicazione.ListPerClienteDaRichiesta(idClienteRegistrato)
		  
		  for Each elemento As DataFile.comunicazione in lista
		    lstComunicazioni.AddRow(elemento.messaggio, elemento.data_invio.LongDate)
		    lstComunicazioni.RowTag(lstComunicazioni.LastIndex) = elemento.id
		  next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstDitteAssociate(lstDitteAssociate as WebListBox, idAffiliato as integer, idCreatore as integer)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  lstDitteAssociate.DeleteAllRows
		  
		  dim listaditte() as datafile.ditta
		  listaditte = datafile.ditta.ListByAssociati(idAffiliato,idCreatore)
		  
		  if listaditte = nil then
		    MsgBox "Impossibile prelevare i dati delle ditte"
		    exit sub
		  end if
		  
		  for each ditta as datafile.ditta in listaditte
		    lstDitteAssociate.AddRow(ditta.ragione_sociale)
		  next
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstDitteConvenzionate(lstDitte As WebListBox)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  lstDitte.DeleteAllRows
		  
		  dim affiliati() As DataFile.ditta
		  affiliati = DataFile.ditta.List("id_creatore = "+CStr(Session.ID) + " AND tipo="+CStr(TIPO_DITTA_CONVENZIONATA))
		  
		  
		  for Each unAffiliato As DataFile.ditta in affiliati
		    lstDitte.AddRow unAffiliato.ragione_sociale
		    lstDitte.Cell(lstDitte.LastIndex, 1) = unAffiliato.nome
		    lstDitte.Cell(lstDitte.LastIndex, 2) = unAffiliato.cognome
		    lstDitte.Cell(lstDitte.LastIndex, 3) = unAffiliato.citta
		    lstDitte.Cell(lstDitte.LastIndex, 4) = unAffiliato.telefono
		    lstDitte.RowTag(lstDitte.LastIndex) = unAffiliato.id
		  next
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstImpiegati(lstImpiegati As WebListBox, idAffiliato As Integer)
		  if OpenDB = False then
		    exit sub
		  end if
		  
		  lstImpiegati.DeleteAllRows()
		  
		  dim impiegati() As DataFile.impiegato
		  impiegati = DataFile.impiegato.ListByIdAffiliato(idAffiliato)
		  
		  CloseDB
		  
		  for Each elemento As DataFile.impiegato in impiegati
		    lstImpiegati.AddRow(elemento.nome)
		    lstImpiegati.Cell(lstImpiegati.LastIndex, 1) = elemento.cognome
		    lstImpiegati.Cell(lstImpiegati.LastIndex, 2) = elemento.codice_fiscale
		    lstImpiegati.RowTag(lstImpiegati.LastIndex) = elemento.id
		  next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstMessaggiPremi(lstMessaggi As WebListBox, idOwner As Integer, tipo As TipoOwnerMessaggi)
		  lstMessaggi.DeleteAllRows
		  
		  dim lista() As DataFile.messagio_richiesta_premio
		  
		  if tipo = TipoOwnerMessaggi.Admin Then
		    dim unAdmin As DataFile.super_admin
		    unAdmin = DataFile.super_admin.FindByIDRegistrazione(idOwner)
		    if unAdmin <> nil Then
		      lista = unAdmin.getMessages()
		    Else
		      MsgBox "Errore nel prendere i dati dei messaggi"
		      exit sub
		    end if
		  ElseIf tipo = TipoOwnerMessaggi.dittaConvenzionata Or tipo = TipoOwnerMessaggi.dittaAffiliata Then
		    dim unaDittaConvenzionata As DataFile.ditta
		    unaDittaConvenzionata = DataFile.ditta.GetByIDUtenteRegistrato(idOwner)
		    if unaDittaConvenzionata <> nil Then
		      lista = unaDittaConvenzionata.getMessages()
		    Else
		      MsgBox "Errore nel prendere i dati dei messaggi"
		      exit sub
		    end if
		  Else
		    dim unImpiegato As DataFile.impiegato
		    unImpiegato = DataFile.impiegato.FindByIDRegistrazione(idOwner)
		    if unImpiegato = nil Then
		      MsgBox "Si è verificato un errore nel prelievo dei messaggi"
		      Return
		    end if
		    dim unConvenzionato As DataFile.ditta
		    unConvenzionato = DataFile.ditta.FindByID(unImpiegato.id_affiliato)
		    if unConvenzionato = nil Then
		      MsgBox "Si è verificato un errore nel prelievo dei messaggi"
		      Return
		    end if
		    lista = unConvenzionato.getMessages()
		  end if
		  
		  if UBound(lista) = -1 then
		    exit sub
		  end if
		  
		  for Each messaggio As DataFile.messagio_richiesta_premio in lista
		    lstMessaggi.AddRow(messaggio.messaggio)
		    lstMessaggi.RowTag(lstMessaggi.LastIndex) = messaggio.id
		    lstMessaggi.CellTag(lstMessaggi.LastIndex, 0) = messaggio.id_richiesta_premio
		  next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstMessaggiPremiAdminPerAffiliato(lstMessaggi As WebListBox, idAdminRegistrazione As Int64, idAffiliatoRegistrazione As Int64)
		  lstMessaggi.DeleteAllRows
		  
		  dim unAdmin As DataFile.super_admin
		  unAdmin = DataFile.super_admin.FindByIDRegistrazione(idAdminRegistrazione)
		  
		  if unAdmin = nil then
		    MsgBox "Impossibile prelevare le informazioni relative all'admin"
		    exit sub
		  end if
		  
		  dim lista() As DataFile.messagio_richiesta_premio
		  lista = DataFile.messagio_richiesta_premio.listByIdAffiliatoPerAdmin(idAffiliatoRegistrazione, unAdmin.id_utente_registrato)
		  
		  if UBound(lista) = -1 then
		    exit sub
		  end if
		  
		  for Each messaggio As DataFile.messagio_richiesta_premio in lista
		    lstMessaggi.AddRow(messaggio.messaggio)
		    lstMessaggi.RowTag(lstMessaggi.LastIndex) = messaggio.id
		    lstMessaggi.CellTag(lstMessaggi.LastIndex, 0) = messaggio.id_richiesta_premio
		  next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstPremiAffiliato(lstPremi As WebListBox, idAffiliato As Integer, tipoRichiedente As TipoVisualizzazionePremi)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim unAffiliato As DataFile.ditta
		  unAffiliato = DataFile.ditta.GetByIDUtenteRegistrato(idAffiliato)
		  
		  if unAffiliato = Nil then
		    MsgBox "Impossibile prelevare le informazioni relative alla ditta affiliata"
		    CloseDB
		    exit sub
		  end if
		  
		  dim lista() As DataFile.premio
		  lista = unAffiliato.getPremiAffiliato(idAffiliato)
		  
		  
		  if UBound(lista) = -1 then
		    MsgBox "Non vi sono premi disponibili"
		    exit sub
		  end if
		  
		  for Each premio As DataFile.premio in lista
		    lstPremi.AddRow(premio.descrizione, Str(premio.saldo_associazione(unAffiliato.id)))
		    lstPremi.RowTag(lstPremi.LastIndex) = premio.id
		  next
		  
		  Call CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstPremio(lstPremi As WebListBox, idDitta As Integer, ricerca As String)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  lstPremi.DeleteAllRows
		  
		  dim premi() As DataFile.premio
		  premi = DataFile.premio.ListByIdDitta(idDitta, ricerca)
		  
		  CloseDB
		  
		  //Stampo i premi
		  for each premio As DataFile.premio in premi
		    lstPremi.AddRow(premio.descrizione, Str(premio.prezzo_listino), Str(premio.prezzo_convenzione))
		    lstPremi.RowTag(lstPremi.LastIndex) = premio.id
		  next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstStoricoPremi(idCliente as integer, lstStoricoPremi as WebListBox, lbPunti as WebLabel)
		  if OpenDB = false then
		    lstStoricoPremi.DeleteAllRows
		    EXIT SUB
		  end if
		  dim ListaRichieste() as  DataFile.richiesta_premio
		  ListaRichieste = datafile.richiesta_premio.ListByIDCliente(idCliente)
		  dim sommaPunti as double
		  for each elemento as DataFile.richiesta_premio in ListaRichieste
		    dim unPremio as new DataFile.premio
		    unPremio = elemento.getPremio
		    lstStoricoPremi.AddRow(unPremio.descrizione)
		    lstStoricoPremi.Cell(lstStoricoPremi.LastIndex,1) =elemento.getStatoOrdine
		    lstStoricoPremi.Cell(lstStoricoPremi.LastIndex,2) = cstr(elemento.punti_scaricati)
		    lstStoricoPremi.RowTag(lstStoricoPremi.LastIndex) = elemento.id
		    sommaPunti = elemento.punti_scaricati + sommaPunti
		  next
		  lbpunti.Text = "Totale punti scaricati: "+cstr(sommaPunti)
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstStoricoPremiAffiliato(idCliente as integer, lstStoricoPremi as WebListBox, lbPunti as WebLabel)
		  if OpenDB = false then
		    lstStoricoPremi.DeleteAllRows
		    EXIT SUB
		  end if
		  dim ListaRichieste() as  DataFile.richiesta_premio
		  ListaRichieste = datafile.richiesta_premio.ListByIDClienteAffiliato(idCliente)
		  dim sommaPunti as double
		  for each elemento as DataFile.richiesta_premio in ListaRichieste
		    dim unPremio as new DataFile.premio
		    unPremio = elemento.getPremio
		    lstStoricoPremi.AddRow(unPremio.descrizione)
		    lstStoricoPremi.Cell(lstStoricoPremi.LastIndex,1) =elemento.getStatoOrdine
		    lstStoricoPremi.Cell(lstStoricoPremi.LastIndex,2) = cstr(elemento.punti_scaricati)
		    lstStoricoPremi.RowTag(lstStoricoPremi.LastIndex) = elemento.id
		    sommaPunti = elemento.punti_scaricati + sommaPunti
		  next
		  lbpunti.Text = "Totale punti scaricati: "+cstr(sommaPunti)
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstSuperAdmin(lstSuperAdmin as WebListBox)
		  if OpenDB = false then
		    lstSuperAdmin.DeleteAllRows
		    EXIT SUB
		  end if
		  
		  lstSuperAdmin.DeleteAllRows
		  
		  dim unUtenteRegistrato as DataFile.utente_registrato
		  dim listaSuperAdmin() as DataFile.super_admin
		  listaSuperAdmin = DataFile.super_admin.List
		  
		  dim adesso As new Date
		  
		  for each elemento as DataFile.super_admin in listaSuperAdmin
		    lstSuperAdmin.AddRow(elemento.ragione_sociale)
		    lstSuperAdmin.Cell(lstSuperAdmin.LastIndex,1) = elemento.nome
		    lstSuperAdmin.Cell(lstSuperAdmin.LastIndex,2) = elemento.via
		    lstSuperAdmin.Cell(lstSuperAdmin.LastIndex,3) = elemento.citta
		    lstSuperAdmin.Cell(lstSuperAdmin.LastIndex,4) = elemento.telefono
		    
		    
		    dim idSuperAdmin as integer
		    idSuperAdmin = elemento.id_utente_registrato
		    unUtenteRegistrato = DataFile.utente_registrato.FindByID(idSuperAdmin)
		    
		    lstSuperAdmin.CellTag(lstSuperAdmin.LastIndex,5) = unUtenteRegistrato.attivo
		    if unUtenteRegistrato.attivo then
		      lstSuperAdmin.Cell(lstSuperAdmin.LastIndex,5) = "Sì"
		    else
		      lstSuperAdmin.Cell(lstSuperAdmin.LastIndex,5) = "No"
		    end if
		    lstSuperAdmin.RowTag(lstSuperAdmin.LastIndex) = elemento.id
		    lstSuperAdmin.CellTag(lstSuperAdmin.LastIndex,2) = unUtenteRegistrato.tipo
		    'lstSuperAdmin.CellTag(lstSuperAdmin.LastIndex, 6) = unUtenteRegistrato.attivo
		    
		    if adesso.TotalSeconds - elemento.data_scadenza.TotalSeconds > 0 then
		      for j As Integer = 0 to lstSuperAdmin.ColumnCount-1
		        lstSuperAdmin.CellStyle(lstSuperAdmin.LastIndex, j) = cellaDocumentiScaduti
		      next
		    end if
		    
		  next
		  
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstVisualizzaClienti(lstVisualizzaClienti as WebListBox, id as integer)
		  if OpenDB = false then
		    lstVisualizzaClienti.DeleteAllRows
		    EXIT SUB
		  end if
		  
		  dim listaClienti() as DataFile.cliente
		  listaClienti = datafile.cliente.List("id_affiliato = "+str(id))
		  
		  for each cliente as DataFile.cliente in listaClienti
		    lstVisualizzaClienti.AddRow(cliente.nome)
		    lstVisualizzaClienti.Cell(lstVisualizzaClienti.LastIndex,1) = cliente.cognome
		    lstVisualizzaClienti.Cell(lstVisualizzaClienti.LastIndex,2) = cliente.codice_fiscale
		    lstVisualizzaClienti.Cell(lstVisualizzaClienti.LastIndex,3) = cstr(cliente.saldo_punti)
		    lstVisualizzaClienti.RowTag(lstVisualizzaClienti.LastIndex) = cliente.id_utente_registrato
		  Next
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub popolaLstVisualizzaLog(lstVisualizzaLog as WebListBox)
		  if OpenDB = false then
		    MsgBox "Impossibile accedere al database"
		    Exit Sub
		  end if
		  
		  lstVisualizzaLog.DeleteAllRows
		  
		  dim listalog() as datafile.log
		  listalog = datafile.log.List("1", "data_invio DESC")
		  
		  if listalog = nil then
		    MsgBox "Impossibile caricare i log"
		  end if
		  
		  for each log as datafile.log in listalog
		    lstVisualizzaLog.AddRow(log.messaggio)
		    lstVisualizzaLog.Cell(lstVisualizzaLog.LastIndex,1) = log.data_invio.ShortDate + " " + log.data_invio.ShortTime
		  next
		  
		  CloseDB
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub sbloccaTutti(lstSuperAdmin as WebListBox)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim tipoUtente as integer
		  tipoUtente = lstSuperAdmin.CellTag(lstSuperAdmin.ListIndex,4)
		  
		  if tipoUtente = Costanti.SUPER_ADMIN then
		    MsgBox "Un SuperAdmin non ha utenti affiliati"
		    exit sub
		  end if
		  
		  dim idAdmin as integer
		  idAdmin = lstSuperAdmin.RowTag(lstSuperAdmin.ListIndex)
		  dim unAdmin as DataFile.super_admin
		  unAdmin = datafile.super_admin.FindByID(idAdmin)
		  dim unUtente as DataFile.utente_registrato
		  unUtente = datafile.utente_registrato.FindByID(unAdmin.id_utente_registrato)
		  
		  dim listaAffiliati() as DataFile.ditta
		  listaAffiliati = datafile.ditta.ListByIdCreatore(unAdmin.id_utente_registrato)
		  
		  if listaAffiliati = nil then
		    MsgBox "Non sono disponibili affiliati o ditte"
		    exit sub
		  end if
		  
		  //sblocco l'admin
		  unUtente.attivo = true
		  unUtente.save
		  
		  //Prendo tutte le ditte
		  for each affiliato as datafile.ditta in listaAffiliati
		    
		    //Controllo se è affiliato
		    if affiliato.tipo = costanti.TIPO_DITTA_AFFILIATA then
		      
		      //Prendo l'account di registrazione dell'affiliato
		      dim idAffiliatoRegistrato as integer
		      dim affiliatoRegistrato as DataFile.utente_registrato
		      idAffiliatoRegistrato = affiliato.id_utente_registrato
		      affiliatoRegistrato = datafile.utente_registrato.FindByID(idAffiliatoRegistrato)
		      
		      //sblocco l'account
		      affiliatoRegistrato.attivo = true
		      affiliatoRegistrato.save
		      
		      //prendo la lista degli impiegati
		      dim listaImpiegati() as DataFile.impiegato
		      dim unAffiliato as DataFile.ditta
		      
		      unAffiliato = datafile.ditta.GetByIDUtenteRegistrato(idAffiliatoRegistrato)
		      listaImpiegati = datafile.impiegato.ListByIdAffiliato(unAffiliato.id)
		      
		      if listaImpiegati <> nil then
		        for each impiegato as DataFile.impiegato in listaImpiegati
		          dim idImpiegatoRegistrato as integer
		          dim impiegatoRegistrato as DataFile.utente_registrato
		          idImpiegatoRegistrato = impiegato.id_utente_registrato
		          impiegatoRegistrato = datafile.utente_registrato.FindByID(idImpiegatoRegistrato)
		          
		          //sblocco l'account
		          impiegatoRegistrato.attivo = true
		          impiegatoRegistrato.Save
		        next
		      end if
		      
		      //Prendo la lista dei clienti dell'affiliato
		      dim listaClienti() as DataFile.cliente
		      listaClienti = datafile.cliente.ListByIdAffialiato(idAffiliatoRegistrato)
		      
		      //se esistono clienti prendo l'account di registrazione relativo ad ogni cliente
		      if listaClienti <> nil then
		        for each cliente as datafile.cliente in listaClienti
		          dim idClienteRegistrato as integer
		          dim clienteRegistrato as DataFile.utente_registrato
		          idClienteRegistrato = cliente.id_utente_registrato
		          clienteRegistrato = datafile.utente_registrato.FindByID(idClienteRegistrato)
		          // sblocco l'account
		          
		          clienteRegistrato.attivo = true
		          clienteRegistrato.save
		        next
		      end if
		      
		      //controllo se è ditta convenzionata
		    elseif affiliato.tipo = costanti.TIPO_DITTA_CONVENZIONATA then
		      dim idDittaRegistrata as integer
		      dim dittaRegistrata as DataFile.utente_registrato
		      
		      //prendo l'account di registrazione della ditta
		      idDittaRegistrata = affiliato.id_utente_registrato
		      dittaRegistrata = datafile.utente_registrato.FindByID(idDittaRegistrata)
		      
		      //blocco o sblocco l'account
		      dittaRegistrata.attivo = true
		      dittaRegistrata.Save
		    end if
		  next
		  unAdmin.blocco_affiliati = false
		  unAdmin.Save
		  
		  CloseDB
		  
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function sqlify(s As String) As String
		  Return s.ReplaceAll("'", "\'")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub stampaNumeroClientiTotali(lbTotaleClienti As WebLabel)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  dim listaClienti() As DataFile.cliente
		  
		  if Session.tipoUtente = AFFILIATO then
		    listaClienti = DataFile.cliente.ListByIdAffialiato(Session.ID)
		  elseif Session.tipoUtente = IMPIEGATO then
		    dim unAffiliato as datafile.ditta
		    dim unImpiegato as DataFile.impiegato
		    unImpiegato = datafile.impiegato.FindByIDRegistrazione(Session.ID)
		    unAffiliato = unImpiegato.getDitta
		    listaClienti = datafile.cliente.ListByIdAffialiato(unAffiliato.id_utente_registrato)
		  end if
		  
		  CloseDB
		  
		  dim numeroClienti As Integer
		  numeroClienti = UBound(listaClienti) + 1
		  
		  lbTotaleClienti.Text = "Totale Clienti: " + Str(numeroClienti)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub visualizzaErrore(oError As BKS_ActiveRecord.ValidationErrors)
		  if oError = Nil then
		    exit sub
		  end if
		  
		  MsgBox oError.Error(0)
		End Sub
	#tag EndMethod


	#tag ViewBehavior
		#tag ViewProperty
			Name="Name"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Index"
			Visible=true
			Group="ID"
			InitialValue="-2147483648"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Super"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Left"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Top"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Module
#tag EndModule
