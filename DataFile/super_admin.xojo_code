#tag Class
Protected Class super_admin
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub Validate(oErrors as BKS_ActiveRecord.ValidationErrors)
		  if nome = "" then
		    oErrors.Append "Il nome non può essere vuoto"
		  end if
		  
		  if cognome = "" then
		    oErrors.Append "Il cognome non può essere vuoto"
		  end if
		  
		  if citta = "" then
		    oErrors.Append "La città non può essere vuota"
		  end if
		  
		  if tipo_documento = -1 then
		    oErrors.Append "Seleziona il tipo di documento"
		  end if
		  
		  if numero_documento = "" then
		    oErrors.Append "Inserire il numero del documento"
		  end if
		  
		  if provincia = "" then
		    oErrors.Append "La provincia non può essere vuota"
		  end if
		  
		  if data_scadenza = nil then
		    oErrors.Append "Inserire una data di scadenza valida"
		  end if
		  
		  if data_scadenza <> nil then
		    dim adesso As new Date
		    if ( data_scadenza.TotalSeconds - adesso.TotalSeconds ) < 0 Then
		      oErrors.Append "Controlla la data di scadenza del tuo documento"
		    end if
		  end if
		  
		  if email.Trim = "" then
		    oErrors.Append "Inserisci una email valida"
		  end if
		  
		  if email.InStr("@") = 0 then
		    oErrors.Append "Inserisci una email valida"
		  end if
		  
		  if telefono = "" then
		    oErrors.Append "Inserisci un numero di telefono valido"
		  end if
		  
		  if via = "" then
		    oErrors.Append "Inserisci un indirizzo valido"
		  end if
		  
		  if pec.Trim <> "" then
		    if pec.InStr("@") = 0 then
		      oErrors.Append "Inserisci una PEC valida"
		    end if
		  end if
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.super_admin
		  //Usage:
		  //dim super_admin as DataFile.super_admin = DataFile.super_admin.FindByID( id )
		  dim s as string
		  s = "Select * from super_admin WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim super_admin as new DataFile.super_admin
		  super_admin.ReadRecord(rs)
		  return super_admin
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByIDRegistrazione(id_utente_registrato as Integer) As DataFile.super_admin
		  //Usage:
		  //dim super_admin as DataFile.super_admin = DataFile.super_admin.FindByID( id )
		  dim s as string
		  s = "Select * from super_admin WHERE id_utente_registrato = " + str(id_utente_registrato)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim super_admin as new DataFile.super_admin
		  super_admin.ReadRecord(rs)
		  return super_admin
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getMessages() As DataFile.messagio_richiesta_premio()
		  dim lista() As DataFile.messagio_richiesta_premio
		  lista = DataFile.messagio_richiesta_premio.List("id_destinatario="+Str(id_utente_registrato), "data_inserimento DESC")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getUtenteRegistrato() As DataFile.utente_registrato
		  return datafile.utente_registrato.FindByID(id_utente_registrato)
		  
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.super_admin()
		  //Usage:
		  // dim arosuper_admin() as DataFile.super_admin = DataFile.super_admin.List("fieldName = somevalue", "fieldName")
		  
		  dim arosuper_admin() as DataFile.super_admin
		  dim s as string
		  
		  
		  s = "select  * From super_admin "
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
		    return arosuper_admin
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.super_admin
		    oRecord.ReadRecord(rs)
		    
		    arosuper_admin.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return arosuper_admin
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByCriteria(Dato as string) As DataFile.super_admin()
		  dim arosuper_admin() as DataFile.super_admin
		  arosuper_admin = DataFile.super_admin.List("nome LIKE '%"+Dato+"%' OR cognome LIKE '%"+Dato+"%'")
		  
		  return arosuper_admin
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByDocumentiScaduti() As DataFile.super_admin()
		  dim lista() As DataFile.super_admin
		  lista = DataFile.super_admin.List("(SELECT DATEDIFF(`data_scadenza`,NOW()) < 0)")
		  Return lista
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		blocco_affiliati As Boolean = False
	#tag EndProperty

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
		data_scadenza As Date
	#tag EndProperty

	#tag Property, Flags = &h0
		email As String
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_utente_registrato As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		nome As String
	#tag EndProperty

	#tag Property, Flags = &h0
		numero_documento As String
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
		telefono As String
	#tag EndProperty

	#tag Property, Flags = &h0
		tipo_documento As Integer = -1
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
			Name="tipo_documento"
			Visible=false
			Group="Behavior"
			InitialValue="-1"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="numero_documento"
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
			Name="telefono"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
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
			Name="partita_iva"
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
			Name="codice_fiscale"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="blocco_affiliati"
			Visible=false
			Group="Behavior"
			InitialValue="False"
			Type="Boolean"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
