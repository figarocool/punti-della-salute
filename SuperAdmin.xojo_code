#tag Class
Protected Class SuperAdmin
Inherits WebApplication
	#tag Event
		Sub Open(args() as String)
		  #Pragma Unused args
		  
		  Call Daemonize()
		  
		  if DebugBuild then
		    host = "http://127.0.0.1:19000/"
		  Else
		    host = "http://software.ipuntidellasalute.it/"
		  end if
		  
		  'App.SessionTimeout = 60
		End Sub
	#tag EndEvent


	#tag ViewBehavior
	#tag EndViewBehavior
End Class
#tag EndClass
