<!--#include file="db.asp"-->
<%
' Controller for login form
Dim username, password, action

action = Request.QueryString("action")
username = Request.Form("username")
password = Request.Form("password")

If action = "logout" Then
	Dim cookieName
	For Each cookieName In Request.Cookies
		Response.Cookies(cookieName) = ""
		Response.Cookies(cookieName).Expires = DateAdd("d", -1, Now())
	Next

	Session("username") = ""
	Session("loggedIn") = False
	Session.Abandon
	Response.Redirect "/default.asp"
	Response.End
End If

If action = "login" Then
	If checkUserValid(username, password) Then
		' Set session now and persist login for 7 days.
		Session("username") = username
		Session("loggedIn") = True
		Response.Cookies("auth_username") = username
		Response.Cookies("auth_username").Expires = DateAdd("d", 7, Now())
		Response.Cookies("auth_loggedIn") = "1"
		Response.Cookies("auth_loggedIn").Expires = DateAdd("d", 7, Now())
		Response.Redirect "/employee_list.asp"
		Response.End
	Else
		Response.Redirect("/default.asp?login_error=1")
		Response.End
	End If
End If

%>
