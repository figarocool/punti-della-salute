#tag Class
Protected Class PHPEmailSender
	#tag Method, Flags = &h0
		Sub sendEmail()
		  //Properietà per inviare le email
		  dim p_POST As new Dictionary
		  p_POST.Value("fromAddress") = FromAddress
		  p_POST.Value("fromName") = FromName
		  p_POST.Value("destinatario") = Recipient
		  p_POST.Value("oggetto") = Subject
		  p_POST.Value("corpo_email") = BodyHTML
		  p_POST.Value("key") = AccessToken
		  //Creo socket per inviare la richiesta
		  dim http As new HTTPSocket
		  http.SetFormData(p_POST)
		  http.Post(phpFileURL)
		  
		End Sub
	#tag EndMethod


	#tag Property, Flags = &h0
		AccessToken As String
	#tag EndProperty

	#tag Property, Flags = &h0
		BodyHTML As String
	#tag EndProperty

	#tag Property, Flags = &h0
		FromAddress As String
	#tag EndProperty

	#tag Property, Flags = &h0
		FromName As String
	#tag EndProperty

	#tag Property, Flags = &h0
		phpFileURL As String
	#tag EndProperty

	#tag Property, Flags = &h0
		Recipient As String
	#tag EndProperty

	#tag Property, Flags = &h0
		Subject As String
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
			Name="Subject"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="Recipient"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="BodyHTML"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="FromAddress"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="FromName"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="phpFileURL"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="AccessToken"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
