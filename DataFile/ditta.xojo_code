#tag Class
Protected Class ditta
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub AfterDelete()
		  //Se è una ditta convenzionata allora elimino anche tutti i premi creati da questa ditta
		  if tipo = TIPO_DITTA_CONVENZIONATA then
		    dim premi() As DataFile.premio
		    premi = DataFile.premio.ListByIdDitta(self.id)
		    
		    for each premio As DataFile.premio in premi
		      premio.Delete()
		    next
		  end if
		  
		  //Se è una ditta affiliata, cancello anche tutti gli impiegati
		  //In questo caso cancello anche la conversione di punti!
		  if tipo = TIPO_DITTA_AFFILIATA then
		    dim impiegati() As DataFile.impiegato
		    impiegati = DataFile.impiegato.ListByIdAffiliato(self.id)
		    
		    for each impiegato As DataFile.impiegato in impiegati
		      if OpenDB() Then
		        impiegato.Delete
		      end if
		    next
		    
		    dim conversione As DataFile.conversione_punti
		    conversione = DataFile.conversione_punti.FindByIDAffiliato(self.id)
		    if conversione <> nil Then
		      conversione.Delete
		    end if
		  end if
		  
		  //Cancello l'utente_registrato
		  dim unUtenteRegistrato As DataFile.utente_registrato
		  unUtenteRegistrato = DataFile.utente_registrato.FindByID(self.id_utente_registrato)
		  
		  if unUtenteRegistrato <> nil then
		    unUtenteRegistrato.Delete()
		  end if
		  
		End Sub
	#tag EndEvent

	#tag Event
		Sub Validate(oErrors as BKS_ActiveRecord.ValidationErrors)
		  if nome.Trim = "" then
		    oErrors.Append "Il nome non può essere vuoto"
		  end if
		  
		  if cognome.Trim = "" then
		    oErrors.Append "Il cognome non può essere vuoto"
		  end if
		  
		  if codice_fiscale.Trim = "" then
		    oErrors.Append "Il codice fiscale non può essere vuoto"
		  end if
		  
		  if partita_iva.Trim = "" then
		    oErrors.Append "La partita IVA non può essere vuota"
		  end if
		  
		  if via.Trim = "" then
		    oErrors.Append "La via non può essere vuota"
		  end if
		  
		  if citta.Trim = "" then
		    oErrors.Append "La città non può essere vuota"
		  end if
		  
		  if provincia.Trim = "" then
		    oErrors.Append "La provincia non può essere vuota"
		  end if
		  
		  if ragione_sociale.Trim = "" then
		    oErrors.Append "La ragione sociale non può essere vuota"
		  end if
		  
		  if denominazione.Trim = "" then
		    oErrors.Append "La denominazione non può essere vuota"
		  end if
		  
		  if id_creatore = -1 then
		    oErrors.Append "Deve esserci un admin che ha creato l'affiliato"
		  end if
		  
		  if pec.Trim <> "" then
		    if pec.InStr("@") = 0 then
		      oErrors.Append "Inserire una PEC valida"
		    end if
		  end if
		  
		  if email.Trim = "" then
		    oErrors.Append "La mail non può essere vuota"
		  end if
		  
		  if email.InStr("@") = 0 Then
		    oErrors.Append "Inserire una e-mail valida"
		  end if
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.ditta
		  //Usage:
		  //dim ditta as DataFile.ditta = DataFile.ditta.FindByID( id )
		  dim s as string
		  s = "Select * from ditta WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim ditta as new DataFile.ditta
		  ditta.ReadRecord(rs)
		  return ditta
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByIdPremio(idPremio As Integer) As DataFile.ditta
		  dim unaDitta As DataFile.ditta
		  
		  dim unPremio As DataFile.premio
		  unPremio = DataFile.premio.FindByID(idPremio)
		  
		  if unPremio = nil then
		    Return unaDitta
		  end if
		  
		  unaDitta = DataFile.ditta.FindByID(unPremio.id_ditta_convenzionata)
		  Return unaDitta
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByWord(parolaDaCercare As String, tipoRicerca As TipoRicercaDitta, idAdminCreatore As Integer) As DataFile.ditta()
		  dim lista() As DataFile.ditta
		  
		  dim sqlRicerca As String
		  sqlRicerca = "( nome LIKE '%"+parolaDaCercare +"%' OR cognome LIKE '%"+ parolaDaCercare + "%' ) AND id_creatore = "+CStr(idAdminCreatore)+" AND tipo="
		  
		  if tipoRicerca = TipoRicercaDitta.Affiliato then
		    sqlRicerca = sqlRicerca + CStr(Costanti.TIPO_DITTA_AFFILIATA)
		  Else
		    sqlRicerca = sqlRicerca + CStr(Costanti.TIPO_DITTA_CONVENZIONATA)
		  end if
		  
		  lista = DataFile.ditta.List(sqlRicerca)
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getAdmin() As DataFile.super_admin
		  dim unAdmin As DataFile.super_admin
		  unAdmin = DataFile.super_admin.FindByIDRegistrazione(id_creatore)
		  Return unAdmin
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function GetByIDUtenteRegistrato(idUtenteRegistrato as Integer) As DataFile.ditta
		  //Usage:
		  //dim affiliato as DataFile.affiliato = DataFile.affiliato.FindByID( id )
		  dim s as string
		  s = "Select * from ditta WHERE id_utente_registrato = " + str(idUtenteRegistrato)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim affiliato as new DataFile.ditta
		  affiliato.ReadRecord(rs)
		  return affiliato
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getConversione(idAffiliato as integer) As DataFile.conversione_punti
		  dim unaConversione As DataFile.conversione_punti
		  unaConversione = conversione_punti.FindByIDAffiliato(id)
		  Return unaConversione
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getIndirizzo(idPremio as integer) As String
		  dim unaDitta as DataFile.ditta
		  dim indirizzo as string
		  unaDitta = datafile.ditta.FindByIdPremio(idPremio)
		  
		  indirizzo = unaDitta.ragione_sociale + EndOfLine + "Via: " + unaDitta.via + EndOfLine + "Città: "+unaDitta.citta + EndOfLine + "Provincia: " + unaDitta.provincia+EndOfLine+"Numero di telefono: " + unaDitta.telefono
		  
		  return indirizzo
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getIndirizzoHTML(idPremio as integer) As string
		  return getIndirizzo(idPremio).ReplaceAll(EndOfLine,"<br>").ReplaceAll("à", "&agrave;").ReplaceAll("è", "&egrave;")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getMessages() As DataFile.messagio_richiesta_premio()
		  dim lista() As DataFile.messagio_richiesta_premio
		  lista = DataFile.messagio_richiesta_premio.List("id_destinatario = "+ str(id_utente_registrato), "data_inserimento DESC")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getPremiAffiliato(idAffiliatoRegistrato as integer) As datafile.premio()
		  dim lista() As DataFile.premio
		  
		  if tipo = TIPO_DITTA_CONVENZIONATA Then
		    Return lista
		  end if
		  
		  lista = datafile.premio.List("`id` IN (SELECT `id_premio` FROM `associazione_affiliati` WHERE `id_affiliato` = "+str(id)+")")
		  
		  return lista 
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getRichieste() As DataFile.richiesta_premio()
		  dim lista() As DataFile.richiesta_premio
		  lista = DataFile.richiesta_premio.List("(`id_premio` IN (SELECT `premio`.`id` FROM `premio` WHERE `id_ditta_convenzionata`="+Str(id)+"))")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getRichieste(codice As String) As DataFile.richiesta_premio()
		  dim lista() As DataFile.richiesta_premio
		  lista = DataFile.richiesta_premio.List("(`id_premio` IN (SELECT `premio`.`id` FROM `premio` WHERE `id_ditta_convenzionata`="+Str(id)+")) AND (`codice_univoco`='"+sqlify(codice)+"')")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.ditta()
		  //Usage:
		  // dim aroditta() as DataFile.ditta = DataFile.ditta.List("fieldName = somevalue", "fieldName")
		  
		  dim aroditta() as DataFile.ditta
		  dim s as string
		  
		  
		  s = "select  * From ditta "
		  if sCriteria <> "" then
		    s = s + " WHERE " + sCriteria
		  end
		  
		  
		  if sOrderBy.trim <> "" then 
		    s = s + " ORDER BY " + sOrderBy
		  end
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  If Session.gdb.error then
		    break
		    System.debugLog Session.gDB.ErrorMessage
		    return aroditta
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.ditta
		    oRecord.ReadRecord(rs)
		    
		    aroditta.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return aroditta
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByAssociati(idAffiliato as integer, idCreatore as integer) As DataFile.ditta()
		  dim ditta() As DataFile.ditta
		  ditta = DataFile.ditta.List("`id` IN (SELECT `id_ditta_convenzionata` FROM `associazione_affiliati` WHERE `id_affiliato` = "+str(idAffiliato)+") AND (`tipo` = "+str(TIPO_DITTA_CONVENZIONATA)+") AND (`id_creatore` = "+str(idCreatore)+")")
		  Return ditta
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdCreatore(idCreatore as integer) As datafile.ditta()
		  dim ditta() As DataFile.ditta
		  ditta = DataFile.ditta.List("`id_creatore` = "+str(idCreatore))
		  Return ditta
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdCreatore(idCreatore as integer, tipo As TipoRicercaDitta) As datafile.ditta()
		  dim sql As String = "`id_creatore` = "+str(idCreatore)
		  
		  if tipo = TipoRicercaDitta.Affiliato Then
		    sql = sql + " AND tipo = " + Str(Costanti.TIPO_DITTA_AFFILIATA)
		  Else
		    sql = sql + " AND tipo = " +Str(Costanti.TIPO_DITTA_CONVENZIONATA)
		  end if
		  
		  dim ditta() As DataFile.ditta
		  ditta = DataFile.ditta.List(sql)
		  Return ditta
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByNotAssocied(idAffiliato as integer , idCreatore as integer) As DataFile.ditta()
		  dim ditta() As DataFile.ditta
		  ditta = DataFile.ditta.List("`id` NOT IN (SELECT `id_ditta_convenzionata` FROM `associazione_affiliati` WHERE `id_affiliato` = "+str(idAffiliato)+") AND (`tipo` = "+str(TIPO_DITTA_CONVENZIONATA)+") AND (`id_creatore` = "+str(idCreatore)+")")
		  Return ditta
		  
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		citta As String
	#tag EndProperty

	#tag Property, Flags = &h0
		codice_fiscale As String
	#tag EndProperty

	#tag Property, Flags = &h0
		cognome As String
	#tag EndProperty

	#tag Property, Flags = &h0
		denominazione As String
	#tag EndProperty

	#tag Property, Flags = &h0
		email As String
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_creatore As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_utente_registrato As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		nome As String
	#tag EndProperty

	#tag Property, Flags = &h0
		partita_iva As String
	#tag EndProperty

	#tag Property, Flags = &h0
		pec As String
	#tag EndProperty

	#tag Property, Flags = &h0
		provincia As String
	#tag EndProperty

	#tag Property, Flags = &h0
		ragione_sociale As String
	#tag EndProperty

	#tag Property, Flags = &h0
		telefono As string
	#tag EndProperty

	#tag Property, Flags = &h0
		tipo As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		via As String
	#tag EndProperty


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
		#tag ViewProperty
			Name="id"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="id_utente_registrato"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="nome"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="cognome"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="ragione_sociale"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="partita_iva"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="codice_fiscale"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="via"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="citta"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="provincia"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="denominazione"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="id_creatore"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="tipo"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="pec"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="email"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="telefono"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="string"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
