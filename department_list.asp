<!--#include file="includes/auth_guard.asp"-->

<%
' ui related variables
Dim navbarTitle
navbarTitle = "Department List"
%>

<!--#include file="includes/db.asp"-->

<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
		<!--#include file="includes/ui/src_link.asp"-->

		<script src="includes/utils/btn_event_handler.js"></script>
		<title>Department Management</title>
	</head>
	<body class="bg-dark text-light px-4">
		<!--#include file="includes/ui/header.asp"-->
		<!--#include file="includes/ui/modal.asp"-->
		<table class="table table-hover table-dark">
			<thead>
				<tr>
					<th scope="col">Department Name</th>
					<th scope="col" class="text-end">Actions</th>
				</tr>
			</thead>
			<tbody>
				<%
				Dim departments
				departments = GetDepartments(objConn)

				' Render department rows
				Dim i, row
				If UBound(departments) >= 0 Then
					For i = 0 To UBound(departments)
						Set row = departments(i)
				%>
				<tr>
					<td id="department_<%= row("department_id") %>">
				<%= row("department_name") %>
					</td>
					<td class="text-end">
						<button
							type="button"
							class="btn btn-primary btn-sm edit-dept"
							data-id="<%= Server.HTMLEncode(row("department_id")) %>"
							data-name="<%= Server.HTMLEncode(row("department_name")) %>"
						>
							Edit
						</button>

						<button
							data-id="<%= Server.HTMLEncode(row("department_id")) %>"
							data-type="department"
							class="btn btn-danger btn-sm delete-btn"
						>
							Delete
						</button>
					</td>
				</tr>

				<%
					Next
				Else
					' Handle case where there are no departments
				%>
				<tr>
					<td colspan="2" class="text-center">No departments found.</td>
				</tr>
				<%
				End If
				%>
			</tbody>
		</table>
	</body>
</html>
