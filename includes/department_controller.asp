<!--#include file="db.asp"-->
<%
' Department Controller
' Handles CRUD operations for departments
Dim action, dept_id, dept_name

action = Request.QueryString("action")
dept_id = Request.Form("id")

If Request.ServerVariables("REQUEST_METHOD") <> "POST" Then
	Response.Status = "405 Method Not Allowed"
	Response.End
End If

If action = "delete" Then
	DeleteDepartment objConn, dept_id
	Response.Redirect "../department_list.asp"
	Response.End
End If

If action = "insert" Then
	dept_name = Request.Form("name")
	AddDepartment objConn, dept_name
	Response.Redirect "../department_list.asp"
	Response.End
End If

If action = "update" Then
	dept_name = Request.Form("name")
	UpdateDepartment objConn, dept_id, dept_name
	Response.Redirect "../department_list.asp"
	Response.End
End If

%>
