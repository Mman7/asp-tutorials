<!--#include file="includes/auth_guard.asp"-->

<%
' ui related variables
Dim navbarTitle
navbarTitle = "Rank List"
%>

<!--#include file="includes/db.asp"-->

<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<!--#include file="includes/ui/src_link.asp"-->
		<script src="includes/utils/btn_event_handler.js"></script>
		<title>Rank Management</title>
	</head>
	<body class="bg-dark text-light px-4">
		<!--#include file="includes/ui/header.asp"-->
		<!--#include file="includes/ui/modal.asp"-->

		<table class="table table-hover table-dark">
			<thead>
				<tr>
					<th scope="col">Rank Name</th>
					<th scope="col" class="text-end">Actions</th>
				</tr>
			</thead>
			<tbody>
				<%
				Dim ranks
				ranks = GetRanks(objConn)

				Dim i, row
				If UBound(ranks) >= 0 Then
					For i = 0 To UBound(ranks)
						Set row = ranks(i)
				%>
				<tr>
					<td><%= Server.HTMLEncode(row("rank_name") ) %></td>
					<td class="text-end">
						<button
							type="button"
							class="btn btn-primary btn-sm edit-rank"
							data-id="<%= Server.HTMLEncode(row("rank_id")) %>"
							data-name="<%= Server.HTMLEncode(row("rank_name")) %>"
						>
							Edit
						</button>

						<button
							data-id="<%= Server.HTMLEncode(row("rank_id")) %>"
							data-type="rank"
							class="btn btn-danger btn-sm delete-btn"
							type="submit"
							class="btn btn-danger btn-sm"
						>
							Delete
						</button>
					</td>
				</tr>

				<%
					Next
				Else
					' Handle case where there are no ranks
				%>
				<tr>
					<td colspan="2" class="text-center">No ranks found.</td>
				</tr>
				<%
				End If
				%>
			</tbody>
		</table>
	</body>
</html>
