<%

' Restore session from persistent login cookie when available.
If Session("loggedIn") <> True Then
	If Request.Cookies("auth_loggedIn") = "1" And Request.Cookies("auth_username") <> "" Then
		Session("loggedIn") = True
		Session("username") = Request.Cookies("auth_username")
	End If
End If

If Session("loggedIn") <> True Then
	Response.Redirect "/default.asp"
	Response.End
End If

%>