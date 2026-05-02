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
		<!--#include file="includes/boostrapLink.asp"-->
	</head>
	<body class="bg-dark text-light px-4">
		<!--#include file="includes/header.asp"-->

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
					<td><%= row("staff_name") %></td>
					<td><%= row("staff_icno") %></td>
					<td><%= row("staff_phone") %></td>
					<td><%= row("staff_dob") %></td>
					<td><%= row("state_name") %></td>
					<td><%= row("rank_name") %></td>
					<td><%= row("department_name") %></td>
					<td>
						<a
							class="btn btn-primary btn-sm"
							href="/employee_edit.asp?id=<%= row("staff_id") %>"
							>Edit</a
						>
						<form
							method="post"
							action="/employee_update.asp?id=<%= row("staff_id") %>"
							style="display: inline"
						>
							<input type="hidden" name="action" value="delete" />
							<button type="submit" class="btn btn-danger btn-sm">
								Delete
							</button>
						</form>
					</td>
				</tr>
				<%
				Next
				%>
			</tbody>
		</table>
	</body>
</html>
