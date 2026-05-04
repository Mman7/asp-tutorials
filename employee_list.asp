<!--#include file="includes/auth_guard.asp"-->

<%
' for navbar title
Dim navbarTitle
navbarTitle = "Employee List"
%>

<!--#include file="includes/db.asp"-->

<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<title>Employee Management</title>
		<!--#include file="includes/ui/src_link.asp"-->
	</head>
	<body class="bg-dark text-light px-4">
		<!--#include file="includes/ui/header.asp"-->

		<table class="table table-hover table-dark">
			<thead>
				<tr>
					<th scope="col">Name</th>
					<th scope="col">IC NO</th>
					<th scope="col">Phone</th>
					<th scope="col">DOB</th>
					<th scope="col">State</th>
					<th scope="col">Rank</th>
					<th scope="col">Department</th>
					<th scope="col">Actions</th>
				</tr>
			</thead>
			<tbody>
				<%
				Dim staffData
				staffData = GetStaffDataArray(objConn)

				Dim i, row
				For i = 0 To UBound(staffData)
					Set row = staffData(i)
				%>
				<tr>
					<td><%= Server.HTMLEncode(CStr(row("staff_name"))) %></td>
					<td><%= Server.HTMLEncode(CStr(row("staff_icno"))) %></td>
					<td><%= Server.HTMLEncode(CStr(row("staff_phone"))) %></td>
					<td><%= Server.HTMLEncode(CStr(row("staff_dob"))) %></td>
					<td><%= Server.HTMLEncode(CStr(row("state_name"))) %></td>
					<td><%= Server.HTMLEncode(CStr(row("rank_name"))) %></td>
					<td><%= Server.HTMLEncode(CStr(row("department_name"))) %></td>
					<td>
						<a
							class="btn btn-primary btn-sm"
							href="/employee_edit.asp?id=<%= Server.HTMLEncode(CStr(row("staff_id"))) %>"
							>Edit</a
						>

						<input type="hidden" name="action" value="delete" />
						<button onclick="" class="btn btn-danger btn-sm">Delete</button>
					</td>
				</tr>
				<%
				Next
				%>
			</tbody>
		</table>
	</body>
</html>
