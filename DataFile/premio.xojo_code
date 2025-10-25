#tag Class
Protected Class premio
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub Validate(oErrors as BKS_ActiveRecord.ValidationErrors)
		  if descrizione.Trim = "" then
		    oErrors.Append "La descrizione non può essere vuota"
		  end if
		  
		  if prezzo_listino = 0 then
		    oErrors.Append "Inserire un valore valido per il prezzo di listino"
		  end if
		  
		  if prezzo_convenzione = 0 then
		    oErrors.Append "Inserire un valore valido per il prezzo di convenzione"
		  end if
		  
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.premio
		  //Usage:
		  //dim premio as DataFile.premio = DataFile.premio.FindByID( id )
		  dim s as string
		  s = "Select * from premio WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim premio as new DataFile.premio
		  premio.ReadRecord(rs)
		  return premio
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function getDitta() As DataFile.ditta
		  dim unaDitta As DataFile.ditta
		  unaDitta = DataFile.ditta.FindByID(id_ditta_convenzionata)
		  Return unaDitta
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.premio()
		  //Usage:
		  // dim aropremio() as DataFile.premio = DataFile.premio.List("fieldName = somevalue", "fieldName")
		  
		  dim aropremio() as DataFile.premio
		  dim s as string
		  
		  
		  s = "select  * From premio "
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
		    return aropremio
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.premio
		    oRecord.ReadRecord(rs)
		    
		    aropremio.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return aropremio
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdDitta(idDitta As Integer) As DataFile.premio()
		  dim premi() As DataFile.premio
		  premi = DataFile.premio.ListByIdDitta(idDitta, "")
		  Return premi
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdDitta(idDitta As Integer, ricerca As String) As DataFile.premio()
		  dim premi() As DataFile.premio
		  dim sql As String
		  sql = "(id_ditta_convenzionata="+CStr(idDitta)+")"
		  if ricerca <> "" then
		    sql = sql + " AND (descrizione LIKE '%"+sqlify(ricerca)+"%')"
		  end if
		  premi = DataFile.premio.List(sql)
		  Return premi
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdDittaNonPosseduti(idDittaConvenzionata As int64, idAffiliato As Int64) As DataFile.premio()
		  dim lista() As DataFile.premio
		  lista = DataFile.premio.List("(`id_ditta_convenzionata`="+Str(idDittaConvenzionata)+") AND NOT (`id` IN (SELECT `id_premio` FROM `associazione_affiliati` WHERE `id_affiliato`="+Str(idAffiliato)+"))")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdDittaPosseduti(idAffiliato As Int64) As DataFile.premio()
		  dim lista() As DataFile.premio
		  lista = DataFile.premio.List("`id` IN (SELECT `id_premio` FROM `associazione_affiliati` WHERE `id_affiliato`="+Str(idAffiliato)+")")
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function saldo_associazione(idAffiliato As Int64) As Int64
		  dim associazione As DataFile.associazione_affiliati
		  associazione = DataFile.associazione_affiliati.Find(idAffiliato, id)
		  
		  if associazione = Nil Then
		    Return -1 
		  Else
		    Return associazione.punti_richiesti
		  end if
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		descrizione As String
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_ditta_convenzionata As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		prezzo_convenzione As Double
	#tag EndProperty

	#tag Property, Flags = &h0
		prezzo_listino As Double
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
			Name="descrizione"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="prezzo_listino"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Double"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="id_ditta_convenzionata"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="prezzo_convenzione"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Double"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
