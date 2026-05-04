<%
Dim isEmployeeListPage
Dim isLoggedIn

isEmployeeListPage = InStr(Request.ServerVariables("SCRIPT_NAME"), "employee_list.asp") > 0
isLoggedIn = (Session("loggedIn") = True)

%>

<nav class="navbar navbar-dark bg-dark px-3">
	<span class="navbar-brand mb-0 h1">
		<%
		Response.Write navbarTitle
		%>
	</span>
	<div class="d-flex gap-1">
		<%
		If isLoggedIn Then
		%>
		<!--#include file="navbar_btn.asp"-->
		<div class="dropdown">
			<button
				class="btn btn-secondary dropdown-toggle"
				type="button"
				id="dropdownMenuButton"
				data-bs-toggle="dropdown"
				aria-haspopup="true"
				aria-expanded="false"
			>
				Manage
			</button>
			<div class="dropdown-menu" aria-labelledby="dropdownMenuButton">
				<a class="dropdown-item" href="/employee_list.asp">Manage Employees</a>
				<a class="dropdown-item" href="/department_list.asp"
					>Manage Departments</a
				>
				<a class="dropdown-item" href="/rank_list.asp">Manage Ranks</a>
			</div>
		</div>
		<%

		End If
		%>

		<%
		If isLoggedIn Then
		%>
		<a
			href="/includes/login_controller.asp?action=logout"
			class="btn btn-outline-danger my-2 my-sm-0"
			type="submit"
			>Logout</a
		>
		<%

		End If
		%>
	</div>
</nav>