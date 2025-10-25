#tag WebPage
Begin WebDialog wdInviaComunicazione
   Compatibility   =   ""
   ControlID       =   ""
   Enabled         =   True
   Height          =   504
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
   Width           =   502
   _mDesignHeight  =   0
   _mDesignWidth   =   0
   _mName          =   ""
   _mPanelIndex    =   -1
   Begin WebTextArea txtMessaggio
      AllowReturnKey  =   True
      AllowSpellChecking=   False
      Caption         =   ""
      ControlID       =   ""
      Enabled         =   True
      Height          =   274
      Hint            =   ""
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
      MaximumCharactersAllowed=   0
      ReadOnly        =   False
      Scope           =   0
      TabIndex        =   1
      Text            =   ""
      TextAlignment   =   ""
      Tooltip         =   ""
      Top             =   60
      Visible         =   True
      Width           =   462
      _mPanelIndex    =   -1
   End
   Begin WebImageViewer ivChiudi
      ControlID       =   ""
      Enabled         =   True
      Height          =   49
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   455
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
      TabIndex        =   2
      Tooltip         =   ""
      Top             =   0
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   47
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
   Begin WebLabel Label1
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
      TabIndex        =   2
      Text            =   "Inserisci la comunicazione da inviare al cliente"
      TextAlignment   =   0
      TextColor       =   &c00000000
      Tooltip         =   ""
      Top             =   26
      Underline       =   False
      Visible         =   True
      Width           =   362
      _mPanelIndex    =   -1
   End
   Begin WebImageViewer ivInvia
      ControlID       =   ""
      Enabled         =   True
      Height          =   138
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   183
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Picture         =   836515839
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   3
      Tooltip         =   ""
      Top             =   346
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   136
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
End
#tag EndWebPage

#tag WindowCode
	#tag Method, Flags = &h0
		Sub popolaLstPremiRichiesti(lstPremi As WebListBox, idDitta As Integer)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  lstPremi.DeleteAllRows()
		  
		  dim unaDitta As DataFile.ditta
		  unaDitta = DataFile.ditta.GetByIDUtenteRegistrato(idDitta)
		  
		  if unaDitta = Nil then
		    CloseDB
		    MsgBox "Impossibile prelevare le informazioni relative alla ditta"
		    exit sub
		  end if
		  
		  //Prendo la lista di tutte le richieste
		  dim lista() As DataFile.richiesta_premio
		  lista = unaDitta.getRichieste()
		  
		  For each richiesta As DataFile.richiesta_premio In lista
		    lstPremi.AddRow( richiesta.getCliente.nome, richiesta.getPremio.descrizione, richiesta.getStatoOrdine, richiesta.codice_univoco)
		    lstPremi.RowTag(lstPremi.LastIndex) = richiesta.id
		  Next
		  
		  CloseDB
		End Sub
	#tag EndMethod


	#tag Property, Flags = &h0
		weakLstRichiestaPremio As WeakRef
	#tag EndProperty


#tag EndWindowCode

#tag Events ivChiudi
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  self.close
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events ivInvia
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  //Prendo le proprietà della richiesta premio
		  dim unaRichiesta as DataFile.richiesta_premio
		  dim idRichiesta as integer
		  idRichiesta = WebListBox(weakLstRichiestaPremio.value).RowTag(WebListBox(weakLstRichiestaPremio.value).ListIndex)
		  unaRichiesta = datafile.richiesta_premio.FindByID(idRichiesta)
		  
		  if unaRichiesta =nil then
		    MsgBox "impossibile prelevare informazioni sulla richiesta del premio"
		    exit sub
		  end if
		  
		  //Creo la comunicazione per il cliente
		  dim comunicazioneCliente as new DataFile.comunicazione
		  comunicazioneCliente.id_richiesta = idRichiesta
		  comunicazioneCliente.messaggio = "Hai ricevuto una E-Mail importante"
		  comunicazioneCliente.Save
		  
		  inviaEmailComunicazione(Session.ID,unaRichiesta.getCliente.email,txtMessaggio.text,unaRichiesta.getPremio.descrizione)
		  
		  MsgBox "La comunicazione è stata registrata con successo"
		  
		  unaRichiesta.stato_ordine = STATO_ORDINE_IN_ATTESA
		  unaRichiesta.Save
		  
		  CloseDB
		  
		  if weakLstRichiestaPremio.Value <> Nil then
		    popolaLstPremiRichiesti(WebListBox(weakLstRichiestaPremio.Value), Session.ID)
		  end if
		  
		  
		  self.close
		  
		  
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
#tag EndViewBehavior
