#tag Class
Protected Class associazione_affiliati
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub Validate(oErrors as BKS_ActiveRecord.ValidationErrors)
		  if punti_richiesti = 0 then
		    oErrors.Append "Inserire i punti richiesti"
		  end if
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function Find(idAffiliato As Int64, idPremio As Int64) As DataFile.associazione_affiliati
		  //Restituisce una associazione a partire da idAffiliato ed idPremio
		  dim lista() As DataFile.associazione_affiliati
		  
		  lista = DataFile.associazione_affiliati.List("id_affiliato="+Str(idAffiliato) +" AND id_premio="+Str(idPremio))
		  
		  if UBound(lista) = -1 then
		    Return nil
		  Else
		    Return lista(0)
		  end if
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.associazione_affiliati
		  //Usage:
		  //dim associazione_affiliati as DataFile.associazione_affiliati = DataFile.associazione_affiliati.FindByID( id )
		  dim s as string
		  s = "Select * from associazione_affiliati WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim associazione_affiliati as new DataFile.associazione_affiliati
		  associazione_affiliati.ReadRecord(rs)
		  return associazione_affiliati
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.associazione_affiliati()
		  //Usage:
		  // dim aroassociazione_affiliati() as DataFile.associazione_affiliati = DataFile.associazione_affiliati.List("fieldName = somevalue", "fieldName")
		  
		  dim aroassociazione_affiliati() as DataFile.associazione_affiliati
		  dim s as string
		  
		  
		  s = "select  * From associazione_affiliati "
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
		    return aroassociazione_affiliati
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.associazione_affiliati
		    oRecord.ReadRecord(rs)
		    
		    aroassociazione_affiliati.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return aroassociazione_affiliati
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_affiliato As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_premio As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		punti_richiesti As Double = 0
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
			Name="id_affiliato"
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
			Name="punti_richiesti"
			Visible=false
			Group="Behavior"
			InitialValue="0"
			Type="Double"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
