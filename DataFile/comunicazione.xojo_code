#tag Class
Protected Class comunicazione
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub BeforeCreate()
		  me.data_invio = new date
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.comunicazione
		  //Usage:
		  //dim comunicazione as DataFile.comunicazione = DataFile.comunicazione.FindByID( id )
		  dim s as string
		  s = "Select * from comunicazione WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim comunicazione as new DataFile.comunicazione
		  comunicazione.ReadRecord(rs)
		  return comunicazione
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.comunicazione()
		  //Usage:
		  // dim arocomunicazione() as DataFile.comunicazione = DataFile.comunicazione.List("fieldName = somevalue", "fieldName")
		  
		  dim arocomunicazione() as DataFile.comunicazione
		  dim s as string
		  
		  
		  s = "select  * From comunicazione "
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
		    return arocomunicazione
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.comunicazione
		    oRecord.ReadRecord(rs)
		    
		    arocomunicazione.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return arocomunicazione
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListPerClienteDaRichiesta(idUtenteRegistrato As Integer) As DataFile.comunicazione()
		  //Metodo che restituisce tutte le comunicazioni a partire da un cliente
		  
		  dim sql As String
		  sql = "`id_richiesta` IN (SELECT `id` FROM `richiesta_premio` WHERE (`id_cliente` IN (SELECT `id` FROM `cliente` WHERE (`codice_fiscale` IN (SELECT `codice_fiscale` FROM `cliente` WHERE `id_utente_registrato`="+Str(idUtenteRegistrato)+")))))"
		  
		  dim lista() As DataFile.comunicazione
		  lista = DataFile.comunicazione.List(sql, "`data_invio` DESC")
		  Return lista
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		data_invio As Date
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_richiesta As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		messaggio As String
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
			Name="messaggio"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="id_richiesta"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
