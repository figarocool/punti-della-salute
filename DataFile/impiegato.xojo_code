#tag Class
Protected Class impiegato
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub AfterDelete()
		  'if OpenDB = False then
		  'exit sub
		  'end if
		  
		  dim unUtenteRegistrato As DataFile.utente_registrato
		  unUtenteRegistrato = DataFile.utente_registrato.FindByID(self.id_utente_registrato)
		  
		  if unUtenteRegistrato <> nil then
		    unUtenteRegistrato.Delete
		  end if
		End Sub
	#tag EndEvent

	#tag Event
		Sub Validate(oErrors as BKS_ActiveRecord.ValidationErrors)
		  if nome.Trim = "" then
		    oErrors.Append "Inserire un nome valido"
		  end if
		  
		  if cognome.Trim = "" then
		    oErrors.Append "Inserire un cognome valido"
		  end if
		  
		  if codice_fiscale.Trim= "" then
		    oErrors.Append "Inserire un codice fiscale valido"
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
		Shared Function FindByID(id as Integer) As DataFile.impiegato
		  //Usage:
		  //dim impiegato as DataFile.impiegato = DataFile.impiegato.FindByID( id )
		  dim s as string
		  s = "Select * from impiegato WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim impiegato as new DataFile.impiegato
		  impiegato.ReadRecord(rs)
		  return impiegato
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByIDRegistrazione(idUtenteRegistrato as Integer) As DataFile.impiegato
		  //Usage:
		  //dim impiegato as DataFile.impiegato = DataFile.impiegato.FindByIDRegistrazione( idUtenteRegistrato  )
		  dim s as string
		  s = "Select * from impiegato WHERE id_utente_registrato = " + str(idUtenteRegistrato)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim impiegato as new DataFile.impiegato
		  impiegato.ReadRecord(rs)
		  return impiegato
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function GetByCriteria(idAffiliato As Integer, codiceFiscale As String) As DataFile.impiegato()
		  //Usage:
		  // dim aroimpiegato() as DataFile.impiegato = DataFile.impiegato.List("fieldName = somevalue", "fieldName")
		  
		  dim aroimpiegato() as DataFile.impiegato
		  aroimpiegato = DataFile.impiegato.List("id_affiliato="+CStr(idAffiliato) + " AND codice_fiscale"+codiceFiscale)
		  return aroimpiegato
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getDitta() As datafile.ditta
		  dim ditta as DataFile.ditta
		  
		  ditta = datafile.ditta.FindByID(id_affiliato)
		  
		  return ditta
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.impiegato()
		  //Usage:
		  // dim aroimpiegato() as DataFile.impiegato = DataFile.impiegato.List("fieldName = somevalue", "fieldName")
		  
		  dim aroimpiegato() as DataFile.impiegato
		  dim s as string
		  
		  
		  s = "select  * From impiegato "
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
		    return aroimpiegato
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.impiegato
		    oRecord.ReadRecord(rs)
		    
		    aroimpiegato.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return aroimpiegato
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdAffiliato(idAffiliato As Integer) As DataFile.impiegato()
		  //Usage:
		  // dim aroimpiegato() as DataFile.impiegato = DataFile.impiegato.List("fieldName = somevalue", "fieldName")
		  
		  dim aroimpiegato() as DataFile.impiegato
		  aroimpiegato = DataFile.impiegato.List("id_affiliato="+CStr(idAffiliato))
		  return aroimpiegato
		End Function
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
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_affiliato As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_utente_registrato As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		nome As String
	#tag EndProperty

	#tag Property, Flags = &h0
		password As String
	#tag EndProperty

	#tag Property, Flags = &h0
		pec As String
	#tag EndProperty

	#tag Property, Flags = &h0
		permessi_gestione_associazioni As Boolean = True
	#tag EndProperty

	#tag Property, Flags = &h0
		permessi_gestione_clienti As Boolean = True
	#tag EndProperty

	#tag Property, Flags = &h0
		permessi_gestione_prenotazioni As Boolean = True
	#tag EndProperty

	#tag Property, Flags = &h0
		richiesto_cambio_password As Boolean = True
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
			Name="id_affiliato"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="password"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="richiesto_cambio_password"
			Visible=false
			Group="Behavior"
			InitialValue="True"
			Type="Boolean"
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
			Name="id_utente_registrato"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="permessi_gestione_clienti"
			Visible=false
			Group="Behavior"
			InitialValue="True"
			Type="Boolean"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="permessi_gestione_associazioni"
			Visible=false
			Group="Behavior"
			InitialValue="True"
			Type="Boolean"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="permessi_gestione_prenotazioni"
			Visible=false
			Group="Behavior"
			InitialValue="True"
			Type="Boolean"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="email"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
