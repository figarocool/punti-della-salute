#tag Module
Protected Module DataFile
	#tag Method, Flags = &h0
		Sub CloseDB()
		  if Session.gDB <> nil then
		    Session.gDB.close
		  end
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function OpenDB() As Boolean
		  dim db as new MySQLCommunityServer
		  
		  
		  db.Port = 3306
		  if DebugBuild Then
		    db.Host = "127.0.0.1"
		    db.DatabaseName = "superadmin"
		    db.UserName = "root"
		    db.Password = "root" //think about obfuscating this string
		  Else
		    db.Host = "localhost"
		    db.DatabaseName = "puntsal_puntidellasalute"
		    db.UserName = "puntsal_puntsal"
		    db.Password = "9s8&M(gwo^{c"
		  end if
		  
		  if db.Connect = false then
		    MsgBox "Couldn't Connect" + EndOfLine + db.ErrorMessage
		    return false
		  end
		  
		  Session.gDB = db
		  
		  //Important to tell ActiveRecord what the connection is!
		  BKS_ActiveRecord.Connect(  Session.gdb )
		  
		  //Make any db updates here before registering
		  
		  //Register the tables with ActiveRecord
		  Register( Session.gdb )
		  
		  return true
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub Register(db as MySQLCommunityServer)
		  BKS_ActiveRecord.Table( db, "cliente", GetTypeInfo( cliente ) )
		  BKS_ActiveRecord.Table( db, "utente_registrato", GetTypeInfo( utente_registrato ) )
		End Sub
	#tag EndMethod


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
	#tag EndViewBehavior
End Module
#tag EndModule
