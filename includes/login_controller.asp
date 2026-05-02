'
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
		' TODO set session or cookie for logged in user
		Session("username") = username
		Session("loggedIn") = True
		Response.Redirect "/employee_list.asp"
		Response.End
	Else
		Response.Write("<h3>Invalid username or password</h3>")
	End If
End If

%>
