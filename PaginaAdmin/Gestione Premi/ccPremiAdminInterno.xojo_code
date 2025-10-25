#tag WebContainerControl
Begin WebContainer ccPremiAdminInterno
   Compatibility   =   ""
   ControlID       =   ""
   Enabled         =   True
   Height          =   488
   Index           =   -2147483648
   Indicator       =   0
   LayoutDirection =   0
   LayoutType      =   0
   Left            =   0
   LockBottom      =   False
   LockHorizontal  =   False
   LockLeft        =   True
   LockRight       =   False
   LockTop         =   True
   LockVertical    =   False
   ScrollDirection =   0
   TabIndex        =   0
   Top             =   0
   Visible         =   True
   Width           =   940
   _mDesignHeight  =   0
   _mDesignWidth   =   0
   _mName          =   ""
   _mPanelIndex    =   -1
   Begin WebListBox lstPremiRichiesti
      ColumnCount     =   3
      ColumnWidths    =   "*"
      ControlID       =   ""
      Enabled         =   True
      HasHeader       =   False
      Height          =   233
      HighlightSortedColumn=   True
      Index           =   -2147483648
      Indicator       =   ""
      InitialValue    =   "Cliente	Premio	Stato"
      LastAddedRowIndex=   0
      LastRowIndex    =   0
      Left            =   20
      LockBottom      =   True
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   True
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
      TabIndex        =   1
      Tooltip         =   ""
      Top             =   87
      Visible         =   True
      Width           =   900
      _mPanelIndex    =   -1
   End
   Begin WebImageViewer ivSblocca
      ControlID       =   ""
      Enabled         =   True
      Height          =   136
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   402
      LockBottom      =   True
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   False
      LockVertical    =   False
      Picture         =   109101055
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   2
      Tooltip         =   ""
      Top             =   332
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   136
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
   Begin WebImageViewer ivHome
      ControlID       =   ""
      Enabled         =   True
      Height          =   55
      HorizontalAlignment=   0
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
      Picture         =   1937264639
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   2
      Tooltip         =   ""
      Top             =   20
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   55
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
   Begin WebSearchField txtRicerca
      ControlID       =   ""
      Enabled         =   True
      Height          =   22
      Hint            =   "Search"
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   676
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   False
      LockRight       =   True
      LockTop         =   True
      LockVertical    =   False
      Scope           =   0
      TabIndex        =   2
      Text            =   ""
      Tooltip         =   ""
      Top             =   40
      Visible         =   True
      Width           =   198
      _mPanelIndex    =   -1
   End
   Begin WebImageViewer ivRicerca
      ControlID       =   ""
      Enabled         =   True
      Height          =   61
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   862
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   False
      LockRight       =   True
      LockTop         =   True
      LockVertical    =   False
      Picture         =   1293635583
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   3
      Tooltip         =   ""
      Top             =   20
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   58
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
   Begin WebImageViewer ImageView1
      ControlID       =   ""
      Enabled         =   True
      Height          =   22
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   328
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Picture         =   1193150463
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   3
      Tooltip         =   ""
      Top             =   40
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   284
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
End
#tag EndWebContainerControl

#tag WindowCode
	#tag Method, Flags = &h0
		Sub popolaLstPremiRichiesti(ricerca As String)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  lstPremiRichiesti.DeleteAllRows() 
		  
		  dim lista() As DataFile.richiesta_premio
		  if ricerca = "" Then 
		    lista = DataFile.richiesta_premio.ListByAdmin(Session.ID)
		  Else
		    lista = DataFile.richiesta_premio.ListByAdmin(Session.ID, ricerca)
		  end if
		  
		  for Each elemento As DataFile.richiesta_premio in lista
		    lstPremiRichiesti.AddRow(elemento.getCliente.nome, elemento.getPremio.descrizione, elemento.getStatoOrdine)
		    lstPremiRichiesti.RowTag(lstPremiRichiesti.LastIndex) = elemento.id
		  next
		  
		  CloseDB
		End Sub
	#tag EndMethod


#tag EndWindowCode

#tag Events lstPremiRichiesti
	#tag Event
		Sub Shown()
		  Call popolaLstPremiRichiesti("")
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events ivSblocca
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  if lstPremiRichiesti.ListIndex = -1 then
		    MsgBox "Devi prima selezionare una richiesta dalla lista"
		    exit sub
		  end if
		  
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim idRichiesta As Integer
		  idRichiesta = lstPremiRichiesti.RowTag(lstPremiRichiesti.ListIndex)
		  
		  dim unaRichiesta As DataFile.richiesta_premio
		  unaRichiesta = DataFile.richiesta_premio.FindByID(idRichiesta)
		  
		  dim risultato As Integer
		  risultato = unaRichiesta.setStato(statoRichiestaOrdine.Sbloccato)
		  
		  
		  if risultato = DataFile.richiesta_premio.PREMIO_GIA_SBLOCCATO Then
		    MsgBox "Il premio risulta già essere sbloccato"
		    CloseDB
		    exit sub
		  elseif risultato = DataFile.richiesta_premio.NESSUN_PROBLEMA_RISCONTRATO Then
		    MsgBox "Il premio è stato sbloccato con successo"
		  end if
		  
		  dim unCliente As DataFile.cliente
		  unCliente = unaRichiesta.getCliente
		  if unCliente = nil then
		    MsgBox "Impossibile prelevare le informazioni del premio richiesto"
		    exit sub
		  end if
		  
		  dim unAffiliato As DataFile.ditta
		  unAffiliato = DataFile.ditta.GetByIDUtenteRegistrato(unCliente.id_affiliato)
		  if unAffiliato = nil then
		    MsgBox "Impossibile prelevare le informazioni dell'affiliato"
		    exit sub
		  end if
		  
		  dim unPremio As DataFile.premio
		  unPremio = unaRichiesta.getPremio
		  if unPremio = nil then
		    MsgBox "Impossibile prelevare le informazioni del premio"
		    exit sub
		  end if
		  
		  dim unMessaggio As new DataFile.messagio_richiesta_premio
		  unMessaggio.id_richiesta_premio = unaRichiesta.id
		  unMessaggio.messaggio = "L'admin ha sbloccato il premio " + unPremio.descrizione + " per il cliente " + unCliente.nome + " ( Cod.Fisc. " + unCliente.codice_fiscale + " )"
		  unMessaggio.id_destinatario = unAffiliato.id_utente_registrato
		  unMessaggio.Save
		  
		  CloseDB
		  
		  call popolaLstPremiRichiesti("")
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events ivHome
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  self.Close
		  dim finestra As new wpAdmin
		  finestra.Show
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events ivRicerca
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  dim parolaDaCercare As String
		  parolaDaCercare = txtRicerca.Text
		  
		  call popolaLstPremiRichiesti(parolaDaCercare)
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
		Name="ScrollDirection"
		Visible=true
		Group="Behavior"
		InitialValue="ScrollDirections.None"
		Type="WebContainer.ScrollDirections"
		EditorType="Enum"
		#tag EnumValues
			"0 - None"
			"1 - Horizontal"
			"2 - Vertical"
			"3 - Both"
		#tag EndEnumValues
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
		Name="LayoutType"
		Visible=true
		Group="View"
		InitialValue="LayoutTypes.Fixed"
		Type="LayoutTypes"
		EditorType="Enum"
		#tag EnumValues
			"0 - Fixed"
			"1 - Flex"
		#tag EndEnumValues
	#tag EndViewProperty
	#tag ViewProperty
		Name="LayoutDirection"
		Visible=true
		Group="View"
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
		Name="LockBottom"
		Visible=true
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockHorizontal"
		Visible=true
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockLeft"
		Visible=true
		Group="Behavior"
		InitialValue="True"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockRight"
		Visible=true
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockTop"
		Visible=true
		Group="Behavior"
		InitialValue="True"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockVertical"
		Visible=true
		Group="Behavior"
		InitialValue="False"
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
		Visible=true
		Group="Position"
		InitialValue="0"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Visible"
		Visible=true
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
