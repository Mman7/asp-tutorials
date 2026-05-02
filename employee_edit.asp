<!--#include file="includes/db.asp"-->

<!--#include file="includes/auth_guard.asp"-->

<%
' get id from query string
Dim uid
uid = Request.QueryString("id")

If uid = "" Then
	Response.Redirect "/employee_list.asp"
End If

Dim staffData, isNew

' if id equal to new, initialize empty data for form else get data from db
If uid = "new" Then
	isNew = True
Else
	' get staff data from db for existing staff
	Set staffData = GetStaff(objConn, uid)
End If

' if no staff found,is new staff, initialize empty data
If isNew Then
	Set staffData = Server.CreateObject("Scripting.Dictionary")
	staffData.Add "staff_id", ""
	staffData.Add "staff_icno", ""
	staffData.Add "staff_dob", ""
	staffData.Add "staff_name", ""
	staffData.Add "department_id", ""
	staffData.Add "state_id", ""
	staffData.Add "rank_id", ""
Else
	' fetch data from db for existing staff
	Set staffData = GetStaff(objConn, uid)
End If

' get departments, states, ranks for dropdowns
Dim departments, states, ranks
departments = GetDepartments(objConn)
states = GetStates(objConn)
ranks = GetRanks(objConn)

%>

<%
' UI related variables and functions
Dim navbarTitle
navbarTitle = "Employee Editor"

Function isNewAction()
	If uid = "new" Then
		isNewAction = "insert"
	Else
		isNewAction = "update"
	End If
End Function

Function FormTitle()
	If uid = "new" Then
		FormTitle = "Add New Employee"
	Else
		FormTitle = "Edit Employee"
	End If
End Function

Function ButtonTitle()
	If uid = "new" Then
		ButtonTitle = "Add Employee"
	Else
		ButtonTitle = "Update Employee"
	End If
End Function

%>

<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<!--#include file="includes/boostrapLink.asp"-->
		<title><%= FormTitle() %></title>
	</head>
	<body class="bg-dark text-light">
		<!--#include file="includes/header.asp"-->
		<div class="container">
			<h1><%= FormTitle() %></h1>
			<form
				method="post"
				action="/employee_update.asp?id=<%= staffData("staff_id") %>&action=<%= isNewAction() %>"
			>
				<div class="mb-3">
					<label for="staff_name" class="form-label">Name</label>
					<input
						type="text"
						class="form-control"
						id="staff_name"
						name="staff_name"
						value="<%= staffData("staff_name") %>"
						required
					/>
				</div>
				<div class="mb-3">
					<label for="staff_icno" class="form-label">IC No</label>
					<input
						type="number"
						class="form-control"
						id="staff_icno"
						name="staff_icno"
						numberonly="true"
						value="<%= staffData("staff_icno") %>"
						required
					/>
				</div>
				<div class="mb-3">
					<label for="staff_phone" class="form-label">Phone</label>
					<input
						type="tel"
						class="form-control"
						id="staff_phone"
						numberonly="true"
						name="staff_phone"
						value="<%= staffData("staff_phone") %>"
						required
					/>
				</div>
				<div class="mb-3">
					<label for="staff_dob" class="form-label">DOB</label>
					<input
						type="date"
						class="form-control"
						id="staff_dob"
						name="staff_dob"
						value="<%= staffData("staff_dob") %>"
						required
					/>
				</div>
				<!--  state, rank, department dropdowns -->
				<h6>Other Details</h6>
				<select
					class="form-select mb-3"
					name="state_id"
					aria-label="Default select example"
					required
				>
					<option value="">Select State</option>
					<%
					Dim j, state
					For j = 0 To UBound(states)
						Set state = states(j)
					%>
					<option
						value="<%= state("state_id") %>" <%
	If state("state_id") = staffData("state_id") Then Response.Write "selected"
%>
					>
					<%= state("state_name") %>
					</option>
					<%
					Next
					%>
				</select>

				<div class="d-flex gap-3">
					<div class="container-fluid p-0">
						<h6>Department</h6>
						<select
							class="form-select"
							name="department_id"
							aria-label="Default select example"
							required
						>
							<option value="">Select Department</option>
							<%
							Dim i, dept
							For i = 0 To UBound(departments)
								Set dept = departments(i)
							%>
							<option
								value="<%= dept("department_id") %>" <%
	If dept("department_id") = staffData("department_id") Then Response.Write "selected"
%>
							>
							<%= dept("department_name") %>
							</option>
							<%
							Next
							%>
						</select>
					</div>

					<div class="container-fluid p-0">
						<h6>Rank</h6>
						<select
							class="form-select"
							name="rank_id"
							aria-label="Default select example"
							required
						>
							<option value="">Select Rank</option>
							<%
							Dim k, rank
							For k = 0 To UBound(ranks)
								Set rank = ranks(k)
							%>
							<option
								value="<%= rank("rank_id") %>" <%
	If rank("rank_id") = staffData("rank_id") Then Response.Write "selected"
%>
							>
							<%= rank("rank_name") %>
							</option>
							<%
							Next
							%>
						</select>
					</div>
				</div>

				<button type="submit" class="btn mt-3 btn-primary btn-lg btn-block">
					<%= ButtonTitle() %>
				</button>
				<a
					href="/employee_list.asp"
					type="button"
					class="btn mt-3 btn-secondary btn-lg btn-block"
				>
					Cancel
				</a>
			</form>
		</div>
	</body>
</html>
