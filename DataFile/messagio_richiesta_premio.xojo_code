#tag Class
Protected Class messagio_richiesta_premio
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub BeforeCreate()
		  data_inserimento = new Date
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.messagio_richiesta_premio
		  //Usage:
		  //dim messagio_richiesta_premio as DataFile.messagio_richiesta_premio = DataFile.messagio_richiesta_premio.FindByID( id )
		  dim s as string
		  s = "Select * from messagio_richiesta_premio WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim messagio_richiesta_premio as new DataFile.messagio_richiesta_premio
		  messagio_richiesta_premio.ReadRecord(rs)
		  return messagio_richiesta_premio
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.messagio_richiesta_premio()
		  //Usage:
		  // dim aromessagio_richiesta_premio() as DataFile.messagio_richiesta_premio = DataFile.messagio_richiesta_premio.List("fieldName = somevalue", "fieldName")
		  
		  dim aromessagio_richiesta_premio() as DataFile.messagio_richiesta_premio
		  dim s as string
		  
		  
		  s = "select  * From messagio_richiesta_premio "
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
		    return aromessagio_richiesta_premio
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.messagio_richiesta_premio
		    oRecord.ReadRecord(rs)
		    
		    aromessagio_richiesta_premio.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return aromessagio_richiesta_premio
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function listByIdAffiliatoPerAdmin(idAffiliatoReistrazione As int64, idAdminRegistrazione As int64) As DataFile.messagio_richiesta_premio()
		  dim lista() As DataFile.messagio_richiesta_premio
		  
		  lista = DataFile.messagio_richiesta_premio.List(" (`id_richiesta_premio` IN (SELECT `id` FROM `richiesta_premio` WHERE `id_cliente` IN (SELECT `id` FROM `cliente` WHERE `id_affiliato`="+ Str(idAffiliatoReistrazione) +"))) AND `id_destinatario`="+Str(idAdminRegistrazione), "data_inserimento DESC")
		  
		  Return lista
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByIdDittaIdRichiesta(idDitta As Integer, idRichiesta As Integer) As DataFile.messagio_richiesta_premio()
		  dim lista() As DataFile.messagio_richiesta_premio
		  
		  lista = DataFile.messagio_richiesta_premio.List("(id_destinatario=" + Str(idDitta) + ") AND (id_richiesta_premio="+Str(idRichiesta)+")")
		  Return lista
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		data_inserimento As date
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_destinatario As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		id_richiesta_premio As Integer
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
			Name="id_richiesta_premio"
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
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
