<%
' Check if user is already logged in
If Session("loggedIn") <> True Then
	If Request.Cookies("auth_loggedIn") = "1" And Request.Cookies("auth_username") <> "" Then
		Session("loggedIn") = True
		Session("username") = Request.Cookies("auth_username")
	End If
End If

If Session("loggedIn") = True Then
	Response.Redirect "/employee_list.asp"
	Response.End
End If

%>

<%
' UI related variables and functions
Dim navbarTitle
Dim loginError
navbarTitle = "Login"
loginError = Request.QueryString("login_error")

%>

<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<!--#include file="includes/ui/src_link.asp"-->
		<title>Login</title>
		<script src="includes/utils/login_failed.js"></script>
	</head>
	<body class="bg-dark text-light">
		<!--#include file="includes/ui/header.asp"-->
		<!-- Invalid Login Modal -->
		<%
		If loginError = "1" Then
		%>
		<!--#include file="includes/ui/login_failed_modal.asp"-->
		<%
		End If
		%>
		<div class="container d-flex justify-content-center align-items-center">
			<div class="w-100" style="max-width: 420px">
				<h1 class="text-center mb-4">Login</h1>
				<form
					id="loginForm"
					action="/includes/login_controller.asp?action=login"
					method="post"
				>
					<div class="mb-3">
						<label for="username" class="form-label">Username</label>
						<input
							type="text"
							class="form-control"
							id="username"
							name="username"
							required
						/>
					</div>
					<div class="mb-3">
						<label for="password" class="form-label">Password</label>
						<input
							type="password"
							class="form-control"
							id="password"
							name="password"
							required
						/>
					</div>
					<button id="loginBtn" type="submit" class="btn btn-primary">
						Login
					</button>
				</form>
			</div>
		</div>
	</body>
</html>
