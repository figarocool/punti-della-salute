#tag Class
Protected Class associazione_clienti
Inherits DataFile.ActiveRecordBase
	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.associazione_clienti
		  //Usage:
		  //dim associazione_clienti as DataFile.associazione_clienti = DataFile.associazione_clienti.FindByID( id )
		  dim s as string
		  s = "Select * from associazione_clienti WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim associazione_clienti as new DataFile.associazione_clienti
		  associazione_clienti.ReadRecord(rs)
		  return associazione_clienti
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function findByIdClienti(idCliente As Integer, idAssociato As Integer) As DataFile.associazione_clienti
		  dim associazione() As DataFile.associazione_clienti
		  associazione = DataFile.associazione_clienti.List("`id_cliente`="+Str(idCliente)+" AND `id_affiliato` = "+Str(idAssociato))
		  
		  if UBound(associazione) = -1 then
		    Return Nil
		  end if
		  
		  Return associazione(0)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.associazione_clienti()
		  //Usage:
		  // dim aroassociazione_clienti() as DataFile.associazione_clienti = DataFile.associazione_clienti.List("fieldName = somevalue", "fieldName")
		  
		  dim aroassociazione_clienti() as DataFile.associazione_clienti
		  dim s as string
		  
		  
		  s = "select  * From associazione_clienti "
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
		    return aroassociazione_clienti
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.associazione_clienti
		    oRecord.ReadRecord(rs)
		    
		    aroassociazione_clienti.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return aroassociazione_clienti
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByAssociated(idCliente As int64) As DataFile.associazione_clienti()
		  dim lista() As DataFile.associazione_clienti
		  lista = DataFile.associazione_clienti.List("id_cliente="+Str(idCliente))
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdCliente(idCliente As int64) As DataFile.associazione_clienti()
		  dim lista() As DataFile.associazione_clienti
		  lista = DataFile.associazione_clienti.List("id_cliente="+Str(idCliente))
		  Return lista
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		codice_fiscale As String
	#tag EndProperty

	#tag Property, Flags = &h0
		cognome As String
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_cliente As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		nome As String
	#tag EndProperty

	#tag Property, Flags = &h0
		saldo_punti As Int64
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
			Name="id_cliente"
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
			Name="saldo_punti"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Int64"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
