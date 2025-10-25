#tag Class
Protected Class richiesta_premio
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub AfterCreate()
		  //Creo i messaggi che verranno visualizzati da admin e convenzionati
		  //Prendo il cliente
		  dim unCliente As DataFile.cliente
		  unCliente = DataFile.cliente.FindByID(id_cliente)
		  dim unPremio As DataFile.premio
		  unPremio = DataFile.premio.FindByID(id_premio)
		  dim unaConvenzionata As DataFile.ditta
		  unaConvenzionata = DataFile.ditta.FindByID(unPremio.id_ditta_convenzionata)
		  dim unAdmin As DataFile.super_admin
		  unAdmin = DataFile.super_admin.FindByIDRegistrazione(unaConvenzionata.id_creatore)
		  dim unaRichiesta as DataFile.richiesta_premio
		  unaRichiesta = datafile.richiesta_premio.FindByIDPremio(id_premio)
		  
		  if unCliente = Nil Then
		    MsgBox "Impossibile prendere i dati del cliente"
		    exit sub
		  end if
		  if unPremio = Nil Then
		    MsgBox "Impossibile prendere i dati del premio"
		    exit sub
		  end if
		  if unaRichiesta = nil then
		    MsgBox "Impossibile prendere i dati della richiesta"
		    exit sub
		  end if
		  
		  dim messaggioAdmin As new DataFile.messagio_richiesta_premio
		  dim messaggioConvenzionato As new DataFile.messagio_richiesta_premio
		  //Associo le proprietà per il messaggio all'admin
		  messaggioAdmin.id_richiesta_premio = id
		  messaggioAdmin.messaggio = "L'utente " + unCliente.nome + " (Cod.Fiscale: " + unCliente.codice_fiscale + ") ha richiesto il premio '" + unPremio.descrizione+"'"
		  messaggioAdmin.id_destinatario = unAdmin.id_utente_registrato
		  //Prendo le proprietà per il messaggio al convenzionato
		  messaggioConvenzionato.id_richiesta_premio = id
		  messaggioConvenzionato.messaggio = "L'utente " + unCliente.nome + " (Cod.Fiscale: " + unCliente.codice_fiscale + ") ha richiesto il premio '" + unPremio.descrizione+"'"
		  messaggioConvenzionato.id_destinatario = unaConvenzionata.id_utente_registrato
		  //Salvo
		  messaggioAdmin.Save
		  messaggioConvenzionato.Save
		  inviaEmailPremio(unAdmin.email, messaggioAdmin.messaggio, unaConvenzionata.email, messaggioConvenzionato.messaggio)
		  //Invio email
		  inviaEmailCliente(unaRichiesta.codice_univoco, unCliente.email, unPremio, unaConvenzionata)
		   
		End Sub
	#tag EndEvent

	#tag Event
		Sub BeforeCreate()
		  data_richiesta = new Date
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.richiesta_premio
		  //Usage:
		  //dim richiesta_premio as DataFile.richiesta_premio = DataFile.richiesta_premio.FindByID( id )
		  dim s as string
		  s = "Select * from richiesta_premio WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim richiesta_premio as new DataFile.richiesta_premio
		  richiesta_premio.ReadRecord(rs)
		  return richiesta_premio
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByIDPremio(idPremio as integer) As DataFile.richiesta_premio
		  //Usage:
		  //dim richiesta_premio as DataFile.richiesta_premio = DataFile.richiesta_premio.FindByID( id )
		  dim s as string
		  s = "Select * from richiesta_premio WHERE id_premio = " + str(idPremio)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim richiesta_premio as new DataFile.richiesta_premio
		  richiesta_premio.ReadRecord(rs)
		  return richiesta_premio
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getCliente() As DataFile.cliente
		  dim unCliente As DataFile.cliente
		  unCliente = DataFile.cliente.FindByID(id_cliente)
		  Return unCliente
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getPremio() As DataFile.premio
		  dim unPremio As DataFile.premio
		  unPremio = DataFile.premio.FindByID(id_premio)
		  Return unPremio
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getStatoOrdine() As String
		  if stato_ordine = STATO_ORDINE_CONSEGNATO Then
		    Return "Consegnato"
		  elseif stato_ordine = STATO_ORDINE_RICHIESTO Then
		    Return "Richiesto"
		  elseif stato_ordine = STATO_ORDINE_SBLOCCATO Then
		    Return "Sbloccato"
		  Elseif stato_ordine = STATO_ORDINE_IN_ATTESA Then
		    Return "In attesa"
		  ElseIf stato_ordine = STATO_ORDINE_DA_RITIRARE Then
		    Return "Da ritirare"
		  end if
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.richiesta_premio()
		  //Usage:
		  // dim arorichiesta_premio() as DataFile.richiesta_premio = DataFile.richiesta_premio.List("fieldName = somevalue", "fieldName")
		  
		  dim arorichiesta_premio() as DataFile.richiesta_premio
		  dim s as string
		  
		  
		  s = "select  * From richiesta_premio "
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
		    return arorichiesta_premio
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.richiesta_premio
		    oRecord.ReadRecord(rs)
		    
		    arorichiesta_premio.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return arorichiesta_premio
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByAdmin(idAdmin As Integer) As DataFile.richiesta_premio()
		  dim lista() As DataFile.richiesta_premio
		  lista = DataFile.richiesta_premio.ListByAdmin(idAdmin, "")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByAdmin(idAdmin As Integer, ricerca As String) As DataFile.richiesta_premio()
		  dim lista() As DataFile.richiesta_premio
		  
		  dim sql As String
		  sql = "(`id_premio` IN (SELECT `id` FROM `premio` WHERE (`id_ditta_convenzionata` IN (SELECT `id` FROM `ditta` WHERE (`id_creatore`="+Str(idAdmin)+") AND (`tipo`="+Str(TIPO_DITTA_CONVENZIONATA)+")))"
		  
		  if ricerca <> "" then
		    sql = sql + " AND (descrizione LIKE '%"+sqlify(ricerca)+"%')"
		  end if
		  
		  sql = sql + ")) AND (`stato_ordine`="+Str(STATO_ORDINE_RICHIESTO)+")"
		  
		  lista = DataFile.richiesta_premio.List(sql)
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByCode(Codice As String) As DataFile.richiesta_premio()
		  dim lista() As DataFile.richiesta_premio
		  lista = DataFile.richiesta_premio.List("codice_univoco = '"+sqlify(Codice)+"'")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIDCliente(idCliente as integer) As DataFile.richiesta_premio()
		  dim lista() As DataFile.richiesta_premio
		  lista = DataFile.richiesta_premio.List("`id_cliente` IN (SELECT `id` FROM `cliente` WHERE (`codice_fiscale` IN (SELECT `codice_fiscale` FROM `cliente` WHERE `id_utente_registrato`="+str(idCliente)+")))", "data_richiesta DESC")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIDClienteAffiliato(idCliente as integer) As DataFile.richiesta_premio()
		  dim lista() As DataFile.richiesta_premio
		  lista = DataFile.richiesta_premio.List("`id_cliente`="+Str(idCliente), "data_richiesta DESC")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIDClienteSingolo(idCliente as integer) As DataFile.richiesta_premio()
		  dim lista() As DataFile.richiesta_premio
		  lista = DataFile.richiesta_premio.List("`id_cliente`="+str(idCliente))
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function setStato(statoRichiesta As statoRichiestaOrdine) As Integer
		  //Questo metodo torna 0 se non si sono verificati errori
		  //Torna RICHIESTA_SBLOCCO se l'ordine ancora non è stato sbloccato dal Admin
		  //Torna PREMIO_GIA_CONSEGNATO se il premio è già stato consegnato
		  //
		  
		  //Se la richiesta viene contrassegnata come "Consegnato"
		  if statoRichiesta = statoRichiestaOrdine.Consegnato then
		    'Se lo stato è ancora richiesto
		    if stato_ordine = STATO_ORDINE_RICHIESTO Then
		      Return RICHIESTA_SBLOCCO
		    end if
		    'Se è stato già consegnato
		    if stato_ordine = STATO_ORDINE_CONSEGNATO Then
		      Return PREMIO_GIA_CONSEGNATO
		    end if
		    'Aggiorno nel DB
		    stato_ordine = STATO_ORDINE_CONSEGNATO
		    
		    'Elimino dal database i messaggi riferiti alla ditta convenzionata e che riguardano la richiesta
		    dim unaDitta As DataFile.ditta
		    unaDitta = DataFile.ditta.FindByIdPremio(id_premio)
		    If unaDitta = nil Then
		      Return ERRORE_RISCONTRATO
		    end if
		    self.Save()
		    dim lista() As DataFile.messagio_richiesta_premio
		    lista = DataFile.messagio_richiesta_premio.ListByIdDittaIdRichiesta(unaDitta.id, id)
		    for Each elemento As DataFile.messagio_richiesta_premio in lista
		      elemento.Delete
		    next
		    Return NESSUN_PROBLEMA_RISCONTRATO
		  end if
		  
		  //Se la richiesta viene contrassegnata come "Sbloccato"
		  if statoRichiesta = statoRichiestaOrdine.Sbloccato then
		    if stato_ordine = STATO_ORDINE_CONSEGNATO Then
		      Return PREMIO_GIA_CONSEGNATO
		    end if
		    if stato_ordine = STATO_ORDINE_SBLOCCATO Then
		      Return PREMIO_GIA_SBLOCCATO
		    end if
		    stato_ordine = STATO_ORDINE_SBLOCCATO
		    //Creo un messaggio in cui dico che l'admin ha sbloccato il premio
		    dim unPremio As DataFile.premio
		    unPremio = self.getPremio
		    dim unCliente As DataFile.cliente
		    unCliente = self.getCliente
		    dim unMessaggio As new DataFile.messagio_richiesta_premio
		    unMessaggio.id_destinatario = unPremio.getDitta.id_utente_registrato
		    unMessaggio.messaggio = "L'admin ha sbloccato il premio " + unPremio.descrizione + " per l'utente " + unCliente.nome + " ( Cod.Fiscale " + unCliente.codice_fiscale + " )"
		    unMessaggio.id_richiesta_premio = id
		    //Creo il messaggio per l'admin
		    dim altroMessaggio As new DataFile.messagio_richiesta_premio
		    dim unAdmin As DataFile.super_admin
		    unAdmin = unPremio.getDitta.getAdmin 
		    altroMessaggio.id_destinatario = unAdmin.id_utente_registrato
		    altroMessaggio.id_richiesta_premio = id
		    altroMessaggio.messaggio = "Hai sbloccato il premio " + unPremio.descrizione + " per l'utente " + unCliente.nome + " ( Cod.Fiscale " + unCliente.codice_fiscale + " )"
		    //Salvo i messaggi e la richiesta aggiornata
		    self.Save
		    unMessaggio.Save
		    altroMessaggio.Save
		    //Invio email
		    inviaEmailPremio(unAdmin.email, altroMessaggio.messaggio, unPremio.getDitta.email, unMessaggio.messaggio)
		    Return NESSUN_PROBLEMA_RISCONTRATO
		  end if
		  
		  //Se la richiesta viene contrassegnata come da ritirare
		  if statoRichiesta = statoRichiestaOrdine.DaRitirare then
		    if stato_ordine = STATO_ORDINE_CONSEGNATO Then
		      Return PREMIO_GIA_CONSEGNATO
		    end if
		    stato_ordine = STATO_ORDINE_DA_RITIRARE
		    self.Save
		    Return NESSUN_PROBLEMA_RISCONTRATO
		  end if
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		codice_univoco As String
	#tag EndProperty

	#tag Property, Flags = &h0
		data_richiesta As date
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_cliente As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_premio As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		punti_scaricati As Double
	#tag EndProperty

	#tag Property, Flags = &h0
		stato_ordine As Integer
	#tag EndProperty


	#tag Constant, Name = ERRORE_RISCONTRATO, Type = Double, Dynamic = False, Default = \"3", Scope = Public
	#tag EndConstant

	#tag Constant, Name = NESSUN_PROBLEMA_RISCONTRATO, Type = Double, Dynamic = False, Default = \"0", Scope = Public
	#tag EndConstant

	#tag Constant, Name = PREMIO_GIA_CONSEGNATO, Type = Double, Dynamic = False, Default = \"2", Scope = Public
	#tag EndConstant

	#tag Constant, Name = PREMIO_GIA_SBLOCCATO, Type = Double, Dynamic = False, Default = \"4", Scope = Public
	#tag EndConstant

	#tag Constant, Name = RICHIESTA_SBLOCCO, Type = Double, Dynamic = False, Default = \"1", Scope = Public
	#tag EndConstant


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
			Name="id_premio"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="id_cliente"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="codice_univoco"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="punti_scaricati"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Double"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="stato_ordine"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
