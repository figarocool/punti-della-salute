#tag Class
Protected Class RepeatedImage
Inherits WebControlWrapper
	#tag Event
		Sub SetupCSS(ByRef Styles() as WebControlCSS)
		  Styles(0).Value("visibility") = "visible"
		End Sub
	#tag EndEvent

	#tag Event
		Function SetupHTML() As String
		  Return "<div id="""+me.ControlID+""" style=""background-image: url(''); background-repeat: repeat-x;""></div>" 
		End Function
	#tag EndEvent


	#tag Method, Flags = &h0
		Sub setImage(anImage As Picture)
		  if self.ControlAvailableInBrowser = False then
		    exit sub
		  end if
		  
		  immagineSfondo = new WebPicture(anImage)
		  
		  dim js As String
		  js = "Xojo.get("""+self.ControlID+""").style.backgroundImage = ""url('"+ immagineSfondo.URL +"')"""
		  
		  Self.ExecuteJavaScript(js)
		End Sub
	#tag EndMethod


	#tag Property, Flags = &h21
		Private immagineSfondo As WebPicture
	#tag EndProperty


	#tag Constant, Name = JavascriptNamespace, Type = String, Dynamic = False, Default = \"arkosoft.RepeatedImage", Scope = Public
	#tag EndConstant


	#tag ViewBehavior
		#tag ViewProperty
			Name="Index"
			Visible=true
			Group="ID"
			InitialValue="-2147483648"
			Type="Integer"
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
			Name="Name"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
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
			Name="Top"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
