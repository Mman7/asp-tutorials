<%
isEmployeeListPage = InStr(Request.ServerVariables("SCRIPT_NAME"), "employee_list.asp") > 0
isDepartmentListPage = InStr(Request.ServerVariables("SCRIPT_NAME"), "department_list.asp") > 0
isRankListPage = InStr(Request.ServerVariables("SCRIPT_NAME"), "rank_list.asp") > 0

If isEmployeeListPage Then
%>
<a class="btn btn-primary" href="../employee_edit.asp?id=new">Add Employee</a>
<%
End If
%>

<%
' Add Department btn
If isDepartmentListPage Then
%>
<!-- Button Department trigger modal -->
<button
	type="button"
	class="btn btn-primary add-dept"
	data-bs-toggle="modal"
	data-bs-target="#departmentModal"
>
	Add Department
</button>

<%
End If
%>

<%
' Add rank btn
If isRankListPage Then
%>
<!-- Button Rank trigger modal -->
<button
	type="button"
	class="btn btn-primary add-rank"
	data-bs-toggle="modal"
	data-bs-target="#rankModal"
>
	Add Rank
</button>
<%
End If
%>
