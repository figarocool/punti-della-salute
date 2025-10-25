#tag WebPage
Begin WebDialog wdAssociaPuntiClientiAffiliati
   Compatibility   =   ""
   ControlID       =   ""
   Enabled         =   True
   Height          =   249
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
   Width           =   266
   _mDesignHeight  =   0
   _mDesignWidth   =   0
   _mName          =   ""
   _mPanelIndex    =   -1
   Begin WebImageViewer ivChiudi
      ControlID       =   ""
      Enabled         =   True
      Height          =   46
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   224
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
      Width           =   43
      _mPanelIndex    =   -1
      _ProtectImage   =   False
   End
   Begin WebTextField txtImporto
      AllowAutoComplete=   True
      AllowSpellChecking=   True
      Caption         =   ""
      ControlID       =   ""
      Enabled         =   True
      FieldType       =   0
      Height          =   23
      Hint            =   ""
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   80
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
      Top             =   58
      Visible         =   True
      Width           =   136
      _mPanelIndex    =   -1
   End
   Begin WebLabel lbImporto
      Bold            =   False
      ControlID       =   ""
      Enabled         =   True
      FontName        =   ""
      FontSize        =   0.0
      Height          =   22
      Index           =   -2147483648
      Indicator       =   ""
      Italic          =   False
      Left            =   0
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
      Text            =   "Importo"
      TextAlignment   =   0
      TextColor       =   &c00000000
      Tooltip         =   ""
      Top             =   59
      Underline       =   False
      Visible         =   True
      Width           =   68
      _mPanelIndex    =   -1
   End
   Begin WebLabel lbEuro
      Bold            =   False
      ControlID       =   ""
      Enabled         =   True
      FontName        =   ""
      FontSize        =   0.0
      Height          =   22
      Index           =   -2147483648
      Indicator       =   ""
      Italic          =   False
      Left            =   228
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
      Text            =   "€"
      TextAlignment   =   0
      TextColor       =   &c00000000
      Tooltip         =   ""
      Top             =   58
      Underline       =   False
      Visible         =   True
      Width           =   30
      _mPanelIndex    =   -1
   End
   Begin WebImageViewer ivInserisci1
      ControlID       =   ""
      Enabled         =   True
      Height          =   137
      HorizontalAlignment=   0
      Index           =   -2147483648
      Indicator       =   ""
      Left            =   65
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Picture         =   2025445375
      Scope           =   0
      SVGData         =   ""
      TabIndex        =   4
      Tooltip         =   ""
      Top             =   93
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
		Sub daiPunti()
		  if IsNumeric(txtImporto.Text) = False then
		    MsgBox "L'importo deve essere numerico"
		    exit sub
		  end if
		  
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim idAffiliato As Integer
		  
		  if Session.tipoUtente = Costanti.AFFILIATO Then
		    dim unaDitta As DataFile.ditta
		    unaDitta = DataFile.ditta.GetByIDUtenteRegistrato(Session.ID)
		    idAffiliato = unaDitta.id
		  Else
		    dim unImpiegato As DataFile.impiegato
		    unImpiegato = DataFile.impiegato.FindByIDRegistrazione(Session.ID)
		    idAffiliato = unImpiegato.id_affiliato
		  end if
		  
		  dim conversione As DataFile.conversione_punti
		  Conversione = DataFile.conversione_punti.FindByIDAffiliato(idAffiliato)
		  
		  if Conversione = nil then
		    MsgBox("Il tuo admin non ha impostato una connessione punti,rivogiti a lui")
		    CloseDB
		    exit sub
		  end if
		  
		  dim unAssociazione As DataFile.associazione_clienti
		  unAssociazione = DataFile.associazione_clienti.FindByID(idAssociato)
		  
		  dim soldi As Double = CDbl(txtImporto.Text)
		  
		  //Ricavo il numero di punti da caricare
		  dim numeroPuntiDaCaricare As Double
		  //Uso la proporzione:
		  //Soldi Caricati : Punti Caricati = Soldi Inseriti nella text : numeroPuntiDaCaricare
		  numeroPuntiDaCaricare = ( conversione.punti * soldi ) / conversione.prezzo
		  
		  dim puntiPrecedenti As Integer
		  puntiPrecedenti = unAssociazione.saldo_punti
		  unAssociazione.saldo_punti = puntiPrecedenti + numeroPuntiDaCaricare
		  
		  unAssociazione.Save()
		  CloseDB
		  
		  MsgBox "Il saldo punti del cliente è stato salvato"
		  if weakLstClientiAffiliati <> nil then
		    call popolaLstClientiAssociati(WebListBox(weakLstClientiAffiliati.Value), unAssociazione.id_cliente)
		  end if
		  
		  self.Close
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub stampaTotalePuntiAssociati(idCliente As Integer)
		  if OpenDB = False then
		    MsgBox "Impossibile connettersi al database"
		    exit sub
		  end if
		  
		  dim unCliente As DataFile.cliente
		  unCliente = DataFile.cliente.FindByID(idCliente)
		  
		  //Prendo il totale dei punti
		  dim totalePunti As Int64
		  if unCliente = Nil then
		    MsgBox "Si è verificato un errore nel prelievo delle informazioni relative al totale dei punti"
		    exit sub
		  end if
		  totalePunti = unCliente.getSaldo()
		  
		  CloseDB
		  
		  //Stampo il totalePunti
		  lbTotalePunti.Text = "Totale Punti: " + Str(totalePunti)
		End Sub
	#tag EndMethod


	#tag Property, Flags = &h0
		idAssociato As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		lbTotalePunti As WebLabel
	#tag EndProperty

	#tag Property, Flags = &h0
		weakLstClienti As WeakRef
	#tag EndProperty

	#tag Property, Flags = &h0
		weakLstClientiAffiliati As WeakRef
	#tag EndProperty


#tag EndWindowCode

#tag Events ivChiudi
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #pragma Unused X
		  #pragma Unused Y
		  #pragma Unused Details
		  
		  self.close
		  
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events txtImporto
	#tag Event
		Sub KeyPressed(Details As REALbasic.KeyEvent)
		  if Details.KeyCode <> Details.KeyEnter then
		    exit sub
		  end if
		  
		  daiPunti()
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events ivInserisci1
	#tag Event
		Sub MouseDown(X As Integer, Y As Integer, Details As REALbasic.MouseEvent)
		  #Pragma Unused X
		  #Pragma Unused Y
		  #Pragma Unused Details
		  
		  daiPunti()
		  
		  
		  if weakLstClienti.Value = nil then
		    exit sub
		  end if
		  if WebListBox(weakLstClienti.Value).ListIndex = -1 then
		    WebListBox(weakLstClientiAffiliati.Value).DeleteAllRows
		    lbTotalePunti.Text = "Totale Punti: 0"
		    exit sub
		  end if
		  
		  dim idCliente As Integer
		  idCliente = WebListBox(weakLstClienti.Value).RowTag(WebListBox(weakLstClienti.Value).ListIndex)
		  
		  popolaLstClientiAssociati(WebListBox(weakLstClientiAffiliati.Value), idCliente)
		  //Stampo il totale dei punti
		  stampaTotalePuntiAssociati(idCliente)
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
		Name="idAssociato"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
#tag EndViewBehavior
