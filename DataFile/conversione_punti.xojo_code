#tag Class
Protected Class conversione_punti
Inherits DataFile.ActiveRecordBase
	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.conversione_punti
		  //Usage:
		  //dim conversione_punti as DataFile.conversione_punti = DataFile.conversione_punti.FindByID( id )
		  dim s as string
		  s = "Select * from conversione_punti WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim conversione_punti as new DataFile.conversione_punti
		  conversione_punti.ReadRecord(rs)
		  return conversione_punti
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function FindByIDAffiliato(idAffiliato as Integer) As DataFile.conversione_punti
		  if OpenDB = False then
		    Return nil
		  end if
		  
		  //Usage:
		  //dim conversione_punti as DataFile.conversione_punti = DataFile.conversione_punti.FindByID( id )
		  dim s as string
		  s = "Select * from conversione_punti WHERE id_affiliato = " + str(idAffiliato)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim conversione_punti as new DataFile.conversione_punti
		  conversione_punti.ReadRecord(rs)
		  return conversione_punti
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.conversione_punti()
		  //Usage:
		  // dim aroconversione_punti() as DataFile.conversione_punti = DataFile.conversione_punti.List("fieldName = somevalue", "fieldName")
		  
		  dim aroconversione_punti() as DataFile.conversione_punti
		  dim s as string
		  
		  
		  s = "select  * From conversione_punti "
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
		    return aroconversione_punti
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.conversione_punti
		    oRecord.ReadRecord(rs)
		    
		    aroconversione_punti.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return aroconversione_punti
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_affiliato As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		prezzo As Double
	#tag EndProperty

	#tag Property, Flags = &h0
		punti As Double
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
			Name="prezzo"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Double"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="punti"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Double"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
