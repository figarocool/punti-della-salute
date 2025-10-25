#tag WebPage
Begin WebDialog wdStoricoPremiAffiliato
   Compatibility   =   ""
   ControlID       =   ""
   Enabled         =   True
   Height          =   486
   Index           =   0
   Indicator       =   0
   LayoutDirection =   0
   LayoutType      =   0
   Left            =   0
   LockBottom      =   False
   LockHorizontal  =   False
   LockLeft        =   False
   LockRight       =   False
   LockTop         =   False
   LockVertical    =   False
   TabIndex        =   0
   Top             =   0
   Visible         =   True
   Width           =   558
   _mDesignHeight  =   0
   _mDesignWidth   =   0
   _mName          =   ""
   _mPanelIndex    =   -1
   Begin WebHTMLViewer htmlPerStampa
      ControlID       =   ""
      Enabled         =   True
      Height          =   358
      HTML            =   ""
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Scope           =   0
      TabIndex        =   1
      Tooltip         =   ""
      Top             =   56
      URL             =   ""
      UseSandbox      =   False
      Visible         =   True
      Width           =   518
      _mPanelIndex    =   -1
   End
   Begin WebListBox lstStoricoPremi
      ColumnCount     =   3
      ColumnWidths    =   "*, 25%,15%"
      ControlID       =   ""
      Enabled         =   True
      HasHeader       =   False
      Height          =   357
      HighlightSortedColumn=   True
      Index           =   -2147483648
      Indicator       =   ""
      InitialValue    =   "Premio	Stato	Punti"
      LastAddedRowIndex=   0
      LastRowIndex    =   0
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      NoRowsMessage   =   ""
      ProcessingMessage=   ""
      RowCount        =   0
      RowSelectionType=   1
      Scope           =   0
      SearchCriteria  =   ""
      SelectedRowColor=   &c0272D300
      SelectedRowIndex=   0
      TabIndex        =   2
      Tooltip         =   ""
      Top             =   56
      Visible         =   True
      Width           =   518
      _mPanelIndex    =   -1
   End
   Begin WebImageViewer ivChiudi
      ControlID       =   ""
      Enabled         =   True
      Height          =   24
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   511
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Picture         =   1613236223
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   3
      Tooltip         =   ""
      Top             =   20
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   27
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
   Begin WebLabel lbPunti
      Bold            =   False
      ControlID       =   ""
      Enabled         =   True
      FontName        =   ""
      FontSize        =   0.0
      Height          =   22
      Index           =   -2147483648
      Indicator       =   ""
      Italic          =   False
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Multiline       =   False
      Scope           =   0
      TabIndex        =   3
      Text            =   ""
      TextAlignment   =   0
      TextColor       =   &c00000000
      Tooltip         =   ""
      Top             =   20
      Underline       =   False
      Visible         =   True
      Width           =   479
      _mPanelIndex    =   -1
   End
   Begin WebHTMLViewer htmlCodice
      ControlID       =   ""
      Enabled         =   True
      Height          =   41
      HTML            =   ""
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Scope           =   0
      TabIndex        =   4
      Tooltip         =   ""
      Top             =   425
      URL             =   ""
      UseSandbox      =   False
      Visible         =   True
      Width           =   410
      _mPanelIndex    =   -1
   End
   Begin WebImageViewer ivStampa
      ControlID       =   ""
      Enabled         =   True
      Height          =   34
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   442
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Picture         =   1587959807
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   5
      Tooltip         =   ""
      Top             =   428
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   96
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
End
#tag EndWebPage

#tag WindowCode
	#tag Property, Flags = &h0
		idCliente As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		LstClienti As WeakRef
	#tag EndProperty

	#tag Property, Flags = &h0
		wImage As WebPicture
	#tag EndProperty


#tag EndWindowCode

#tag Events lstStoricoPremi
	#tag Event
		Sub Shown()
		  popolaLstStoricoPremiAffiliato(idCliente,lstStoricoPremi,lbPunti)
		  
		End Sub
	#tag EndEvent
	#tag Event
		Sub SelectionChanged(Rows() as Integer)
		  if lstStoricoPremi.ListIndex = -1 then
		    exit sub
		  end if
		  
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim idRichiesta As Integer
		  idRichiesta = lstStoricoPremi.RowTag(lstStoricoPremi.ListIndex)
		  
		  dim richiesta As DataFile.richiesta_premio
		  richiesta = DataFile.richiesta_premio.FindByID(idRichiesta)
		  
		  htmlCodice.LoadPage("<html><body style=""height: 100%; margin: 0px;""><b style=""font-size: 15px; line-height: 39px;"">"+richiesta.codice_univoco+"</b></body></html>")
		  
		  dim unConvenzionato As DataFile.ditta
		  unConvenzionato = richiesta.getPremio.getDitta
		  dim indirizzoConvenzionato As String
		  indirizzoConvenzionato = "Indirizzo della ditta convenzionata: " + unConvenzionato.via + " <br>" + unConvenzionato.citta + ", " + unConvenzionato.provincia + "<br>"
		  indirizzoConvenzionato = indirizzoConvenzionato + "Telefono: " + unConvenzionato.telefono + "<br>Email: " + unConvenzionato.email 
		  indirizzoConvenzionato = indirizzoConvenzionato + "<br>Recati all'indirizzo sopra indicato per ritirare il premio."
		  
		  dim logo As String
		  wImage = new WebPicture(logo_definitivo1)
		  logo = "<img src="""+wImage.URL+""" style=""max-width: 150px""></img><br>"
		  
		  dim sStampa As String
		  sStampa = "<html><body style=""height: 100%; margin: 0px;"">"+logo+"Codice da presentare: <b style=""font-size: 15px; line-height: 39px;"">"+richiesta.codice_univoco+"</b><br><br>"+indirizzoConvenzionato+"</body></html>"
		  htmlPerStampa.LoadPage(sStampa)
		  CloseDB
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events ivChiudi
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #pragma unused X
		  #pragma unused Y
		  #pragma unused Details
		  self.close
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events ivStampa
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  htmlPerStampa.Print()
		End Sub
	#tag EndEvent
#tag EndEvents
#tag ViewBehavior
	#tag ViewProperty
		Name="_mPanelIndex"
		Visible=false
		Group="Behavior"
		InitialValue="-1"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="ControlID"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="String"
		EditorType="MultiLineEditor"
	#tag EndViewProperty
	#tag ViewProperty
		Name="LayoutType"
		Visible=true
		Group="Behavior"
		InitialValue="LayoutTypes.Fixed"
		Type="LayoutTypes"
		EditorType="Enum"
		#tag EnumValues
			"0 - Fixed"
			"1 - Flex"
		#tag EndEnumValues
	#tag EndViewProperty
	#tag ViewProperty
		Name="_mDesignHeight"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="_mDesignWidth"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="_mName"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="String"
		EditorType="MultiLineEditor"
	#tag EndViewProperty
	#tag ViewProperty
		Name="TabIndex"
		Visible=true
		Group="Visual Controls"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Indicator"
		Visible=false
		Group="Visual Controls"
		InitialValue=""
		Type="WebUIControl.Indicators"
		EditorType="Enum"
		#tag EnumValues
			"0 - Default"
			"1 - Primary"
			"2 - Secondary"
			"3 - Success"
			"4 - Danger"
			"5 - Warning"
			"6 - Info"
			"7 - Light"
			"8 - Dark"
			"9 - Link"
		#tag EndEnumValues
	#tag EndViewProperty
	#tag ViewProperty
		Name="LayoutDirection"
		Visible=true
		Group="WebView"
		InitialValue="LayoutDirections.LeftToRight"
		Type="LayoutDirections"
		EditorType="Enum"
		#tag EnumValues
			"0 - LeftToRight"
			"1 - RightToLeft"
			"2 - TopToBottom"
			"3 - BottomToTop"
		#tag EndEnumValues
	#tag EndViewProperty
	#tag ViewProperty
		Name="Enabled"
		Visible=true
		Group="Behavior"
		InitialValue="True"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Height"
		Visible=true
		Group="Behavior"
		InitialValue="300"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Index"
		Visible=false
		Group="ID"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Left"
		Visible=false
		Group="Position"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockBottom"
		Visible=false
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockHorizontal"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockLeft"
		Visible=false
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockRight"
		Visible=false
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockTop"
		Visible=false
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockVertical"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Boolean"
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
		Visible=false
		Group="Position"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Visible"
		Visible=false
		Group="Behavior"
		InitialValue="True"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Width"
		Visible=true
		Group="Behavior"
		InitialValue="300"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="idCliente"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
#tag EndViewBehavior
