#tag Class
Protected Class cliente
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub AfterDelete()
		  //Dopo aver eliminato il cliente elimino l'utente registrato se esiste
		  dim unUtenteRegistrato As DataFile.utente_registrato
		  unUtenteRegistrato = DataFile.utente_registrato.FindByID(id_utente_registrato)
		  if unUtenteRegistrato <> Nil then
		    unUtenteRegistrato.Delete()
		  end if
		  
		  //Elimino tutte le associazioni a quel cliente
		  dim lista() As DataFile.associazione_clienti
		  if OpenDB = True Then
		    lista = DataFile.associazione_clienti.ListByIdCliente(self.id)
		    for each elemento As DataFile.associazione_clienti in lista
		      elemento.Delete()
		    next
		  end if
		  
		  //Elimino tutte le richieste inviate
		  if OpenDB Then
		    dim listaRichieste() As DataFile.richiesta_premio
		    listaRichieste = DataFile.richiesta_premio.ListByIDClienteSingolo(id)
		    for Each elemento As DataFile.richiesta_premio in listaRichieste
		      elemento.Delete
		    next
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
		  
		  if email.Trim <> "" Then
		    if email.InStr("@") = 0 Then
		      oErrors.Append "Inserire una e-mail valida"
		    end if
		  end if
		  
		  if ha_pagina = False then
		    exit sub
		  end if
		  
		  if email.Trim = "" then
		    oErrors.Append "La mail non può essere vuota"
		  end if
		  
		  if email.InStr("@") = 0 Then
		    oErrors.Append "Inserire una e-mail valida"
		  end if
		  
		  if telefono.Trim = "" then
		    oErrors.Append "Il numero di telefono non può essere vuoto"
		  end if
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function Find(idAffiliato as Integer, codiceFiscale As String) As DataFile.cliente
		  //Usage:
		  //dim cliente as DataFile.cliente = DataFile.cliente.Find( idAffiliato, codiceFiscale  )
		  dim s as string
		  s = "Select * from cliente WHERE id_affiliato = " + str(idAffiliato) + " AND codice_fiscale = '" + sqlify(codiceFiscale)+"'"
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim cliente as new DataFile.cliente
		  cliente.ReadRecord(rs)
		  return cliente
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.cliente
		  //Usage:
		  //dim cliente as DataFile.cliente = DataFile.cliente.FindByID( id )
		  dim s as string
		  s = "Select * from cliente WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim cliente as new DataFile.cliente
		  cliente.ReadRecord(rs)
		  return cliente
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByIDRegistrazione(idUtenteRegistrato as Integer) As DataFile.cliente
		  //Usage:
		  //dim cliente as DataFile.cliente = DataFile.cliente.FindByIDRegistrazione( idUtenteRegistrato  )
		  dim s as string
		  s = "Select * from cliente WHERE id_utente_registrato = " + str(idUtenteRegistrato)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim cliente as new DataFile.cliente
		  cliente.ReadRecord(rs)
		  return cliente
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getAssociati() As DataFile.associazione_clienti()
		  dim lista() As DataFile.associazione_clienti
		  lista = DataFile.associazione_clienti.List("id_cliente="+Str(me.id))
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getSaldo() As Int64
		  dim listaAssociati() As DataFile.associazione_clienti
		  listaAssociati = getAssociati
		  
		  if UBound(listaAssociati) = -1 then
		    Return saldo_punti
		  end if
		  
		  dim saldo As Int64
		  for each associato As DataFile.associazione_clienti in listaAssociati
		    saldo = saldo + associato.saldo_punti
		  next
		  
		  saldo = saldo + saldo_punti
		  
		  Return saldo
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.cliente()
		  //Usage:
		  // dim arocliente() as DataFile.cliente = DataFile.cliente.List("fieldName = somevalue", "fieldName")
		  
		  dim arocliente() as DataFile.cliente
		  dim s as string
		  
		  
		  s = "select  * From cliente "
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
		    return arocliente
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.cliente
		    oRecord.ReadRecord(rs)
		    
		    arocliente.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return arocliente
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByAssociated(idCliente As Integer) As DataFile.cliente()
		  //Metodo per prendere la lista di clienti associati al cliente con l'id passato
		  dim clienti() As DataFile.cliente
		  clienti = DataFile.cliente.List("(`id` IN (SELECT `id_affiliato` FROM `associazione_clienti` WHERE `id_cliente`="+str(idCliente)+")) AND NOT(`id`="+str(idCliente)+")")
		  Return clienti
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByCodFiscale(codiceFiscale As String) As DataFile.cliente()
		  dim lista() As DataFile.cliente
		  lista = DataFile.cliente.List("codice_fiscale='"+sqlify(codiceFiscale)+"'")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdAffialiato(idAffiliato As Integer) As DataFile.cliente()
		  dim lista() As DataFile.cliente
		  lista = DataFile.cliente.List("id_affiliato = " + str(idAffiliato))
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByNotAssociated(idCliente As Integer, idAffiliato As Integer) As DataFile.cliente()
		  //Metodo per prendere la lista di clienti non associati al cliente con l'id passato
		  dim clienti() As DataFile.cliente
		  clienti = DataFile.cliente.List("NOT(`id` IN (SELECT `id_affiliato` FROM `associazione_clienti` WHERE `id_cliente`="+str(idCliente)+")) AND NOT(`id`="+str(idCliente)+") AND (`id_affiliato`="+str(idAffiliato)+")")
		  Return clienti
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByWord(Dato as string, idAffiliato As Integer) As DataFile.cliente()
		  Dato = sqlify(Dato)
		  
		  dim sql As String
		  sql  = "(nome LIKE '%"+sqlify(Dato)+"%' OR cognome LIKE '%"+sqlify(Dato)+"%' OR codice_fiscale LIKE '%"+sqlify(Dato)+"%')"
		  
		  if idAffiliato <> -1 then
		    sql = sql + " AND id_affiliato = " + Str(idAffiliato)
		  end if
		  
		  dim arocliente() as DataFile.cliente
		  arocliente = DataFile.cliente.List(sql)
		  
		  return arocliente
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub scaricaPunti(puntiRichiesti As Int64)
		  //Se bastano i punti li scarico dall'utente
		  if saldo_punti >= puntiRichiesti Then
		    saldo_punti = saldo_punti - puntiRichiesti
		    Save()
		    exit sub
		  end if
		  
		  //I punti del cliente non bastano, quindi bisogna scalare dai punti dagli associati
		  dim listaAssociati() As DataFile.associazione_clienti
		  listaAssociati = getAssociati
		  dim puntiRimastiDaScaricare As Int64
		  puntiRimastiDaScaricare = puntiRichiesti
		  
		  if saldo_punti < puntiRichiesti then
		    puntiRichiesti = puntiRichiesti - saldo_punti
		    saldo_punti = 0
		    Save
		  end if
		  
		  for Each associato As DataFile.associazione_clienti in listaAssociati
		    //Se non ci sono punti da scaricare esco
		    if puntiRimastiDaScaricare = 0 Then
		      exit sub
		    end if
		    //Se ci sono punti da scaricare:
		    if associato.saldo_punti >= puntiRimastiDaScaricare Then
		      associato.saldo_punti = associato.saldo_punti - puntiRimastiDaScaricare
		    Else
		      puntiRimastiDaScaricare = puntiRimastiDaScaricare - associato.saldo_punti
		      associato.saldo_punti = 0
		    end if
		    associato.Save
		  next
		End Sub
	#tag EndMethod


	#tag Property, Flags = &h0
		codice_fiscale As String
	#tag EndProperty

	#tag Property, Flags = &h0
		cognome As String
	#tag EndProperty

	#tag Property, Flags = &h0
		email As String
	#tag EndProperty

	#tag Property, Flags = &h0
		ha_pagina As Boolean = True
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_affiliato As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_gruppo As Integer = 1
	#tag EndProperty

	#tag Property, Flags = &h0
		id_utente_registrato As Integer = -1
	#tag EndProperty

	#tag Property, Flags = &h0
		nome As String
	#tag EndProperty

	#tag Property, Flags = &h0
		saldo_punti As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		telefono As String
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
			InitialValue="-1"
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
			Name="codice_fiscale"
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
			Name="saldo_punti"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="ha_pagina"
			Visible=false
			Group="Behavior"
			InitialValue="True"
			Type="Boolean"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="id_affiliato"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="id_gruppo"
			Visible=false
			Group="Behavior"
			InitialValue="1"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
