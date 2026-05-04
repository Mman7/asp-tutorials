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
navbarTitle = "Login"

%>

<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<!--#include file="includes/boostrapLink.asp"-->
		<title>Login</title>
	</head>
	<body class="bg-dark text-light">
		<!--#include file="includes/header.asp"-->
		<div class="container d-flex justify-content-center align-items-center">
			<div class="w-100" style="max-width: 420px">
				<h1 class="text-center mb-4">Login</h1>
				<form
					method="post"
					action="/includes/login_controller.asp?action=login"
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
					<button type="submit" class="btn btn-primary">Login</button>
				</form>
			</div>
		</div>
	</body>
</html>
