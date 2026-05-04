<!--#include file="db.asp"-->
<%
' Rank Controller
' Handles CRUD operations for ranks

Dim action, rank_id, rank_name

action = Request.QueryString("action")
rank_id = Request.Form("id")

If Request.ServerVariables("REQUEST_METHOD") <> "POST" Then
	Response.Status = "405 Method Not Allowed"
	Response.End
End If

If action = "delete" Then
	DeleteRank objConn, rank_id
	Response.Redirect "../rank_list.asp"
	Response.End
End If

If action = "insert" Then
	rank_name = Request.Form("name")
	AddRank objConn, rank_name
	Response.Redirect "../rank_list.asp"
	Response.End
End If

If action = "update" Then
	rank_name = Request.Form("name")
	UpdateRank objConn, rank_id, rank_name
	Response.Redirect "../rank_list.asp"
	Response.End
End If

%>
