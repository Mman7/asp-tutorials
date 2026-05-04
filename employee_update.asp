<!--#include file="includes/db.asp"-->
<!--#include file="includes/validator_common.asp"-->
<!--#include file="includes/validator_staff.asp"-->

<!--#include file="includes/auth_guard.asp"-->

<%
' Controller for employee_list.asp
Dim uid, action, requestMethod
uid = Request("id")
action = LCase(Trim(Request("action")))
requestMethod = UCase(Request.ServerVariables("REQUEST_METHOD"))

Dim name, icno, dob, phone, department_id, state_id, rank_id
Dim validationErrors
name = Request.Form("staff_name")
icno = Request.Form("staff_icno")
phone = Request.Form("staff_phone")
dob = Request.Form("staff_dob")
department_id = Request.Form("department_id")
state_id = Request.Form("state_id")
rank_id = Request.Form("rank_id")

If action = "delete" Then
	If requestMethod <> "POST" Then
		Response.Status = "405 Method Not Allowed"
		Response.Write("Method Not Allowed")
		Response.End
	End If

	If Session("loggedIn") <> True Then
		Response.Redirect "/default.asp"
		Response.End
	End If

	DeleteStaff objConn, uid
	Response.Redirect "/employee_list.asp"
	Response.End
End If
' get form data for update or insert

name = Trim(name)
icno = Trim(icno)
phone = Trim(phone)
dob = Trim(dob)

validationErrors = BuildStaffValidationErrors(objConn, uid, name, phone, icno, dob, department_id, state_id, rank_id)

If validationErrors <> "" And (action = "insert") Then
	Response.Write("<h3>Validation failed</h3>")
	Response.Write(validationErrors)
	Response.End
End If

If action = "update" Then
	UpdateStaff objConn, uid, name, phone, icno, dob, department_id, state_id, rank_id

	Response.Redirect "/employee_list.asp"
	Response.End
End If

If action = "insert" Then
	AddStaff objConn, name, phone, icno, dob, department_id, state_id, rank_id

	Response.Redirect "/employee_list.asp"
	Response.End

End If

%>
