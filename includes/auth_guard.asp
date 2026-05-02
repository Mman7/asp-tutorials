<%

If Session("loggedIn") <> True Then
	Response.Redirect "/default.asp"
	Response.End
End If

%>