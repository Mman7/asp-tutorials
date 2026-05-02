<%
Dim isListPage
Dim isLoggedIn

isListPage = InStr(Request.ServerVariables("SCRIPT_NAME"), "employee_list.asp") > 0
isLoggedIn = (Session("loggedIn") = True)

%>

<nav class="navbar navbar-dark bg-dark px-3">
	<span class="navbar-brand mb-0 h1">
		<%
		Response.Write navbarTitle
		%>
	</span>
	<div>
		<%
		If isListPage And isLoggedIn Then
		%>
		<a
			href="/employee_edit.asp?id=new"
			class="btn btn-outline-success my-2 my-sm-0"
			type="submit"
			>Add</a
		>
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
