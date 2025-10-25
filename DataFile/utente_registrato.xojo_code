#tag Class
Protected Class utente_registrato
Inherits DataFile.ActiveRecordBase
	#tag Event
		Sub AfterDelete()
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  Select case tipo
		  case Costanti.SUPER_ADMIN
		    dim unSuperAdmin As DataFile.super_admin
		    unSuperAdmin = DataFile.super_admin.FindByIDRegistrazione(id)
		    if unSuperAdmin = nil then
		      Raise new RuntimeException
		    end if
		    unSuperAdmin.Delete
		  End Select
		  
		  CloseDB
		  
		  Exception e 
		    MsgBox "Impossibile completare l'operazione"
		    if Session.gDB <> Nil Then
		      CloseDB
		    end if
		End Sub
	#tag EndEvent

	#tag Event
		Sub Validate(oErrors as BKS_ActiveRecord.ValidationErrors)
		  if username.Trim = "" then
		    oErrors.Append "Lo username non può essere vuoto"
		  end if
		  
		  if password.Trim = "" Then
		    oErrors.Append "La password non può essere vuota"
		  end if
		  
		  if tipo = -1 then
		    oErrors.Append "Scegliere il tipo di Permesso"
		  end if
		  
		  if self.IsNew then
		    dim utenti() As DataFile.utente_registrato
		    utenti = DataFile.utente_registrato.ListByUsername(username)
		    if UBound(utenti) <> -1 then
		      oErrors.Append "Esiste già un utente registrato con lo stesso username"
		    end if
		  end if
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h0
		Shared Function FindByID(id as Integer) As DataFile.utente_registrato
		  //Usage:
		  //dim utente_registrato as DataFile.utente_registrato = DataFile.utente_registrato.FindByID( id )
		  dim s as string
		  s = "Select * from utente_registrato WHERE id = " + str(id)
		  
		  dim rs as RecordSet = Session.gDB.SQLSelect(s)
		  
		  if Session.gdb.error then
		    System.debugLog Session.gDB.ErrorMessage
		    return nil
		  end
		  if rs.RecordCount = 0 then return nil
		  
		  dim utente_registrato as new DataFile.utente_registrato
		  utente_registrato.ReadRecord(rs)
		  return utente_registrato
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function List(sCriteria as string = "", sOrderBy as string = "") As DataFile.utente_registrato()
		  //Usage:
		  // dim aroutente_registrato() as DataFile.utente_registrato = DataFile.utente_registrato.List("fieldName = somevalue", "fieldName")
		  
		  dim aroutente_registrato() as DataFile.utente_registrato
		  dim s as string
		  
		  
		  s = "select  * From utente_registrato "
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
		    return aroutente_registrato
		  end
		  
		  do until rs.EOF
		    dim oRecord as new DataFile.utente_registrato
		    oRecord.ReadRecord(rs)
		    
		    aroutente_registrato.Append(oRecord)
		    rs.MoveNext
		  loop
		  
		  
		  
		  return aroutente_registrato
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Shared Function ListByUsername(username As String) As DataFile.utente_registrato()
		  dim utenti() As DataFile.utente_registrato
		  utenti = DataFile.utente_registrato.List("username='"+sqlify(username)+"'")
		  Return utenti
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function SaveWithoutPassword() As Boolean
		  if OpenDB=False then
		    Return False
		  end if
		  
		  dim sql As String
		  sql = "UPDATE `utente_registrato` SET `username`=?,`attivo`=? WHERE `id`="+CStr(id)
		  
		  dim ps As PreparedSQLStatement = db.Prepare(sql)
		  ps.BindType(0, MySQLPreparedStatement.MYSQL_TYPE_STRING)
		  ps.BindType(1, MySQLPreparedStatement.MYSQL_TYPE_TINY)
		  
		  ps.Bind(0, username)
		  ps.Bind(1, attivo)
		  
		  ps.SQLExecute()
		  
		  if db.Error then
		    Return False
		  end if
		  
		  Return True
		  
		  CloseDB
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		attivo As Boolean
	#tag EndProperty

	#tag Property, Flags = &h0
		id As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		password As String
	#tag EndProperty

	#tag Property, Flags = &h0
		richiesto_cambio_password As Boolean = True
	#tag EndProperty

	#tag Property, Flags = &h0
		tentativi_accesso As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		tipo As Integer = -1
	#tag EndProperty

	#tag Property, Flags = &h0
		username As String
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
			Name="username"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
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
			Name="tipo"
			Visible=false
			Group="Behavior"
			InitialValue="-1"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="attivo"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Boolean"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="tentativi_accesso"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="richiesto_cambio_password"
			Visible=false
			Group="Behavior"
			InitialValue="True"
			Type="Boolean"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
