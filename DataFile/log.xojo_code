#tag Class
Protected Class log
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub BeforeSave()
		  data_invio = new Date
		  if not DebugBuild Then
		    data_invio.TotalSeconds = data_invio.TotalSeconds + 21600
		  end if
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.log
		  //Usage:
		  //dim log as DataFile.log = DataFile.log.FindByID( id )
		  dim s as string
		  s = "Select * from log WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim log as new DataFile.log
		  log.ReadRecord(rs)
		  return log
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.log()
		  //Usage:
		  // dim arolog() as DataFile.log = DataFile.log.List("fieldName = somevalue", "fieldName")
		  
		  dim arolog() as DataFile.log
		  dim s as string
		  
		  
		  s = "select  * From log "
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
		    return arolog
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.log
		    oRecord.ReadRecord(rs)
		    
		    arolog.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return arolog
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListBetween(dataInizio as date , dataFine as date) As datafile.log()
		  dataFine.Day = dataFine.Day + 1
		  
		  dim log() As DataFile.log
		  log = DataFile.log.List("data_invio BETWEEN """+dataInizio.SQLDateTime+""" AND """+dataFine.SQLDateTime+"""", "data_invio DESC")
		  Return log
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		data_invio As Date
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_destinatario As Integer = -1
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
			Name="id_destinatario"
			Visible=false
			Group="Behavior"
			InitialValue="-1"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
