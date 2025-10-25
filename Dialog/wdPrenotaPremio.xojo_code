#tag WebPage
Begin WebDialog wdPrenotaPremio
   Compatibility   =   ""
   ControlID       =   ""
   Enabled         =   True
   Height          =   620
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
   Width           =   690
   _mDesignHeight  =   0
   _mDesignWidth   =   0
   _mName          =   ""
   _mPanelIndex    =   -1
   Begin WebImageViewer ivChiudi
      ControlID       =   ""
      Enabled         =   True
      Height          =   39
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   648
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   False
      LockRight       =   True
      LockTop         =   True
      LockVertical    =   False
      Picture         =   1613236223
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   0
      Tooltip         =   ""
      Top             =   0
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   42
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
   Begin WebImageViewer ivRichiediPremio
      ControlID       =   ""
      Enabled         =   True
      Height          =   137
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   278
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Picture         =   843796479
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   0
      Tooltip         =   ""
      Top             =   463
      URL             =   ""
      VerticalAlignment=   0
      Visible         =   True
      Width           =   135
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
   Begin WebListBox lstPremi
      ColumnCount     =   2
      ColumnWidths    =   "70%,30%"
      ControlID       =   ""
      Enabled         =   True
      HasHeader       =   False
      Height          =   224
      HighlightSortedColumn=   True
      Index           =   -2147483648
      Indicator       =   ""
      InitialValue    =   "Nome	Punti"
      LastAddedRowIndex=   0
      LastRowIndex    =   0
      Left            =   20
      LockBottom      =   False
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
      Top             =   227
      Visible         =   True
      Width           =   650
      _mPanelIndex    =   -1
   End
   Begin WebListBox lstConvenzionati
      ColumnCount     =   1
      ColumnWidths    =   "*"
      ControlID       =   ""
      Enabled         =   True
      HasHeader       =   False
      Height          =   164
      HighlightSortedColumn=   True
      Index           =   -2147483648
      Indicator       =   ""
      InitialValue    =   "Nome Convenzionato"
      LastAddedRowIndex=   0
      LastRowIndex    =   0
      Left            =   20
      LockBottom      =   False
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
      TabIndex        =   2
      Tooltip         =   ""
      Top             =   51
      Visible         =   True
      Width           =   650
      _mPanelIndex    =   -1
   End
End
#tag EndWebPage

#tag WindowCode
	#tag Property, Flags = &h0
		idAffiliato As Integer = 0
	#tag EndProperty

	#tag Property, Flags = &h0
		idCliente As Int64
	#tag EndProperty

	#tag Property, Flags = &h0
		weakLstClienti As WeakRef
	#tag EndProperty


#tag EndWindowCode

#tag Events ivChiudi
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  self.Close
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events ivRichiediPremio
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  if lstPremi.ListIndex = -1 then
		    MsgBox "Seleziona un premio prima di richiederlo"
		    exit sub
		  end if
		  
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  //Prendo il premio richiesto
		  dim idPremio As Integer
		  idPremio = lstPremi.RowTag(lstPremi.ListIndex)
		  dim unPremio As DataFile.premio
		  unPremio = DataFile.premio.FindByID(idPremio)
		  //Carico i dati del cliente
		  dim unCliente As DataFile.cliente
		  unCliente = DataFile.cliente.FindByID(idCliente)
		  dim unAffiliato As DataFile.ditta
		  unAffiliato = DataFile.ditta.GetByIDUtenteRegistrato(idAffiliato)
		  
		  if unPremio = Nil Then
		    MsgBox "Errore nel ricavare le informazioni relative al premio da richiedere"
		    CloseDB
		    exit sub
		  end if
		  if unCliente = Nil then
		    MsgBox "Errore nel ricavare le informazioni relative al tuo account"
		    CloseDB
		    exit sub
		  end if
		  if unAffiliato = nil then
		    MsgBox "Errore nel ricavare le informazioni relative all'account del tuo affiliato"
		    CloseDB
		    exit sub
		  end if
		  
		  //Controllo i punti necessari
		  if unPremio.saldo_associazione(unAffiliato.id) > unCliente.getSaldo() then
		    MsgBox "Non puoi richiedere questo premio perchè non hai abbastanza punti"
		    CloseDB
		    exit sub
		  end if
		  
		  //Nel caso in cui abbia i punti necessari, allora posso richiederlo
		  dim codice As String
		  codice = generaCodiceRichiestaUnivoco(unCliente.id, unPremio.id)
		  
		  //Creo una richiesta
		  dim unaRichiesta As new DataFile.richiesta_premio
		  unaRichiesta.id_premio = unPremio.id
		  unaRichiesta.id_cliente = unCliente.id
		  unaRichiesta.codice_univoco = codice
		  unaRichiesta.stato_ordine = Costanti.STATO_ORDINE_RICHIESTO
		  unaRichiesta.punti_scaricati = unPremio.saldo_associazione(unAffiliato.id)
		  //Scarico i punti dal saldo del cliente
		  unCliente.scaricaPunti(unPremio.saldo_associazione(unAffiliato.id))
		  CloseDB
		  if not OpenDB then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  //Salvo il tutto
		  unaRichiesta.Save
		  unCliente.Save
		  
		  dim messaggioAffiliato As new DataFile.messagio_richiesta_premio
		  messaggioAffiliato.id_richiesta_premio = unaRichiesta.id
		  messaggioAffiliato.messaggio =  "L'utente " + unCliente.nome + " (Cod.Fiscale: " + unCliente.codice_fiscale + ") ha richiesto il premio '" + unPremio.descrizione+"'"
		  messaggioAffiliato.id_destinatario =unAffiliato.id_utente_registrato
		  messaggioAffiliato.Save
		  
		  CloseDB
		  MsgBox "Il premio è stato richiesto"
		  
		  if weakLstClienti.Value <> nil then
		    popolaLstClienti(WebListBox(weakLstClienti.Value))
		  end if
		  
		  self.Close
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events lstConvenzionati
	#tag Event
		Sub Shown()
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim unAffiliato As DataFile.ditta
		  unAffiliato = DataFile.ditta.GetByIDUtenteRegistrato(idAffiliato)
		  
		  if unAffiliato = Nil then
		    MsgBox "Impossibile prelevare le informazioni relative alla ditta affiliata"
		    CloseDB
		    exit sub
		  end if
		  
		  dim lista() As DataFile.ditta
		  lista = DataFile.ditta.List("`id` IN (SELECT `id_ditta_convenzionata` FROM `premio` WHERE `id` IN (SELECT `id_premio` FROM `associazione_affiliati` WHERE `id_affiliato` = "+ Str(unAffiliato.id) +" ) GROUP BY `id_ditta_convenzionata` )")
		  
		  Call CloseDB
		  
		  for Each unaDitta As DataFile.ditta in lista
		    me.AddRow(unaDitta.denominazione)
		    me.RowTag(me.LastIndex) = unaDitta.id
		  next
		End Sub
	#tag EndEvent
	#tag Event
		Sub SelectionChanged(Rows() as Integer)
		  if me.ListIndex = -1 then
		    exit sub
		  end if
		  
		  lstPremi.DeleteAllRows
		  
		  if OpenDB = False Then
		    MsgBox "Impossibile connttersi al Database"
		    exit sub
		  end if
		  
		  dim idConvenzionata As int64
		  idConvenzionata = me.RowTag(me.ListIndex)
		  dim unAffiliato As DataFile.ditta
		  unAffiliato = DataFile.ditta.GetByIDUtenteRegistrato(idAffiliato)
		  
		  dim lista() As DataFile.premio
		  lista = DataFile.premio.List("(`id_ditta_convenzionata`="+str(idConvenzionata)+") AND (`id` IN (SELECT `id_premio` FROM `associazione_affiliati` WHERE `id_affiliato`="+str(unAffiliato.id)+" ))")
		  
		  for each unPremio As DataFile.premio in lista
		    lstPremi.AddRow(unPremio.descrizione, Str(unPremio.saldo_associazione(unAffiliato.id)))
		    lstPremi.RowTag(lstPremi.LastIndex) = unPremio.id
		  next
		  
		  Call CloseDB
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
		Name="idAffiliato"
		Visible=false
		Group="Behavior"
		InitialValue="22"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="idCliente"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Int64"
		EditorType=""
	#tag EndViewProperty
#tag EndViewBehavior
