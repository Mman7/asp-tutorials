<%
Dim objConn
Set objConn = Server.CreateObject("ADODB.Connection")
Dim strConn
' Minimal, compatible connection string using SQLOLEDB provider.
strConn = "Provider=SQLOLEDB;Data Source=localhost\SQLEXPRESS;Initial Catalog=EmployeeDB;Integrated Security=SSPI;Persist Security Info=False;"

objConn.Open strConn

Function GetStaffDataArray(objConn)
	Dim rs, rows, idx
	rows = Array()

	Dim sql
	sql = "SELECT s.staff_id, s.staff_icno, s.staff_phone, s.staff_dob, s.staff_name, d.department_name, st.state_name, r.rank_name FROM staff s LEFT JOIN department d ON s.department_id = d.department_id LEFT JOIN state st ON s.state_id = st.state_id LEFT JOIN [rank] r ON s.rank_id = r.rank_id;"

	Set rs = objConn.Execute(sql)
	' If no records, return empty array instead of empty recordset
	If rs.EOF Then
		GetStaffDataArray = Array()
		rs.Close
		Set rs = Nothing
		Exit Function
	End If

	' Loop through recordset and build array of dictionaries
	idx = -1
	Do Until rs.EOF
		idx = idx + 1
		ReDim Preserve rows(idx)
		Dim row
		Set row = Server.CreateObject("Scripting.Dictionary")

		Dim v
		' one line per field for clarity and debugging, v is for debugging
		v = rs("staff_id").Value : row.Add "staff_id", v
		v = rs("staff_icno").Value : row.Add "staff_icno", v
		v = rs("staff_phone").Value : row.Add "staff_phone", v
		v = rs("staff_dob").Value : row.Add "staff_dob", v
		v = rs("staff_name").Value : row.Add "staff_name", v
		v = rs("department_name").Value : row.Add "department_name", v
		v = rs("state_name").Value : row.Add "state_name", v
		v = rs("rank_name").Value : row.Add "rank_name", v
		Set rows(idx) = row
		rs.MoveNext
	Loop
	' Clean up recordset
	rs.Close
	Set rs = Nothing

	' Return array of dictionaries
	GetStaffDataArray = rows
End Function

Function GetStaff(objConn, uid)
	Const adInteger = 3
	Const adParamInput = 1
	Const adCmdText = 1

	Dim rs, cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "SELECT * FROM staff WHERE staff_id = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adInteger, adParamInput, , CInt(uid))
	Set rs = cmd.Execute
	Set cmd = Nothing

	' if no record found, return null
	If rs.EOF Then
		GetStaff = Nothing
		rs.Close
		Set rs = Nothing
		Exit Function
	End If
	' return first record as dictionary
	Dim row
	Set row = Server.CreateObject("Scripting.Dictionary")
	row.Add "staff_id", rs("staff_id").Value
	row.Add "staff_icno", rs("staff_icno").Value
	row.Add "staff_phone", rs("staff_phone").Value
	row.Add "staff_dob", rs("staff_dob").Value
	row.Add "staff_name", rs("staff_name").Value
	row.Add "department_id", rs("department_id").Value
	row.Add "state_id", rs("state_id").Value
	row.Add "rank_id", rs("rank_id").Value
	Set GetStaff = row
	rs.Close
	Set rs = Nothing
End Function

' update staff based on id
Sub UpdateStaff(objConn, uid, name, phone, icno, dob, department_id, state_id, rank_id)
	Const adVarChar = 200, adInteger = 3, adDate = 7
	Const adParamInput = 1, adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "UPDATE staff SET staff_name = ?, staff_phone = ?, staff_icno = ?, staff_dob = ?, department_id = ?, state_id = ?, rank_id = ? WHERE staff_id = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 50, name)
	cmd.Parameters.Append cmd.CreateParameter("p2", adVarChar, adParamInput, 20, phone)
	cmd.Parameters.Append cmd.CreateParameter("p3", adVarChar, adParamInput, 20, icno)

	Dim dobValue
	If IsDate(dob) Then
		dobValue = CDate(dob)
	Else
		dobValue = Null
	End If
	cmd.Parameters.Append cmd.CreateParameter("p4", adDate, adParamInput, , dobValue)

	cmd.Parameters.Append cmd.CreateParameter("p5", adInteger, adParamInput, , CInt(department_id))
	cmd.Parameters.Append cmd.CreateParameter("p6", adInteger, adParamInput, , CInt(state_id))
	cmd.Parameters.Append cmd.CreateParameter("p7", adInteger, adParamInput, , CInt(rank_id))
	cmd.Parameters.Append cmd.CreateParameter("p8", adInteger, adParamInput, , CInt(uid))
	cmd.Prepared = True
	cmd.Execute
	Set cmd = Nothing
End Sub

Sub AddStaff(objConn, name, phone, icno, dob, department_id, state_id, rank_id)
	Const adVarChar = 200, adInteger = 3, adDate = 7
	Const adParamInput = 1, adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "INSERT INTO staff (staff_name, staff_phone, staff_icno, staff_dob, department_id, state_id, rank_id) VALUES (?, ?, ?, ?, ?, ?, ?)"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 50, name)
	cmd.Parameters.Append cmd.CreateParameter("p2", adVarChar, adParamInput, 20, phone)
	cmd.Parameters.Append cmd.CreateParameter("p3", adVarChar, adParamInput, 20, icno)

	Dim dobValue
	If IsDate(dob) Then
		dobValue = CDate(dob)
	Else
		dobValue = Null
	End If
	cmd.Parameters.Append cmd.CreateParameter("p4", adDate, adParamInput, , dobValue)

	cmd.Parameters.Append cmd.CreateParameter("p5", adInteger, adParamInput, , CInt(department_id))
	cmd.Parameters.Append cmd.CreateParameter("p6", adInteger, adParamInput, , CInt(state_id))
	cmd.Parameters.Append cmd.CreateParameter("p7", adInteger, adParamInput, , CInt(rank_id))
	cmd.Prepared = True
	cmd.Execute
	Set cmd = Nothing
End Sub

Sub DeleteStaff(objConn, uid)
	Const adInteger = 3
	Const adParamInput = 1
	Const adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "DELETE FROM staff WHERE staff_id = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adInteger, adParamInput, , CInt(uid))
	cmd.Execute
	Set cmd = Nothing
End Sub

Function GetDepartments(objConn)
	Dim rs, rows, idx
	rows = Array()

	Dim sql
	sql = "SELECT * FROM department;"

	Set rs = objConn.Execute(sql)
	' If no records, return empty array instead of empty recordset
	If rs.EOF Then
		GetDepartments = Array()
		rs.Close
		Set rs = Nothing
		Exit Function
	End If

	' Loop through recordset and build array of dictionaries
	idx = -1
	Do Until rs.EOF
		idx = idx + 1
		ReDim Preserve rows(idx)
		Dim row
		Set row = Server.CreateObject("Scripting.Dictionary")

		row.Add "department_id", rs("department_id").Value
		row.Add "department_name", rs("department_name").Value

		Set rows(idx) = row
		rs.MoveNext
	Loop
	' Clean up recordset
	rs.Close
	Set rs = Nothing

	' Return array of dictionaries
	GetDepartments = rows
End Function

Sub UpdateDepartment(objConn, id, name)
	Const adVarChar = 200, adInteger = 3
	Const adParamInput = 1, adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "UPDATE department SET department_name = ? WHERE department_id = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 100, name)
	cmd.Parameters.Append cmd.CreateParameter("p2", adInteger, adParamInput, , CInt(id))
	cmd.Prepared = True
	cmd.Execute
	Set cmd = Nothing
End Sub

Sub AddDepartment(objConn, name)
	Const adVarChar = 200
	Const adParamInput = 1, adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "INSERT INTO department (department_name) VALUES (?)"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 100, name)
	cmd.Prepared = True
	cmd.Execute
	Set cmd = Nothing
End Sub

Sub DeleteDepartment(objConn, id)
	Const adInteger = 3
	Const adParamInput = 1, adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "DELETE FROM department WHERE department_id = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adInteger, adParamInput, , CInt(id))
	cmd.Execute
	Set cmd = Nothing
End Sub

Function GetStates(objConn)
	Dim rs, rows, idx
	rows = Array()

	Dim sql
	sql = "SELECT * FROM state;"

	Set rs = objConn.Execute(sql)
	' If no records, return empty array instead of empty recordset
	If rs.EOF Then
		GetStates = Array()
		rs.Close
		Set rs = Nothing
		Exit Function
	End If

	' Loop through recordset and build array of dictionaries
	idx = -1
	Do Until rs.EOF
		idx = idx + 1
		ReDim Preserve rows(idx)
		Dim row
		Set row = Server.CreateObject("Scripting.Dictionary")

		row.Add "state_id", rs("state_id").Value
		row.Add "state_name", rs("state_name").Value

		Set rows(idx) = row
		rs.MoveNext
	Loop
	' Clean up recordset
	rs.Close
	Set rs = Nothing

	' Return array of dictionaries
	GetStates = rows
End Function

' Get ranks
Function GetRanks(objConn)
	Dim rs, rows, idx
	rows = Array()

	Dim sql
	sql = "SELECT * FROM [rank];"

	Set rs = objConn.Execute(sql)
	' If no records, return empty array instead of empty recordset
	If rs.EOF Then
		GetRanks = Array()
		rs.Close
		Set rs = Nothing
		Exit Function
	End If

	' Loop through recordset and build array of dictionaries
	idx = -1
	Do Until rs.EOF
		idx = idx + 1
		ReDim Preserve rows(idx)
		Dim row
		Set row = Server.CreateObject("Scripting.Dictionary")

		row.Add "rank_id", rs("rank_id").Value
		row.Add "rank_name", rs("rank_name").Value

		Set rows(idx) = row
		rs.MoveNext
	Loop
	' Clean up recordset
	rs.Close
	Set rs = Nothing

	' Return array of dictionaries
	GetRanks = rows
End Function

' update Rank
Sub UpdateRank(objConn, id, name)
	Const adVarChar = 200, adInteger = 3
	Const adParamInput = 1, adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "UPDATE [rank] SET rank_name = ? WHERE rank_id = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 100, name)
	cmd.Parameters.Append cmd.CreateParameter("p2", adInteger, adParamInput, , CInt(id))
	cmd.Prepared = True
	cmd.Execute
	Set cmd = Nothing
End Sub

Sub AddRank(objConn, name)
	Const adVarChar = 200
	Const adParamInput = 1, adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "INSERT INTO [rank] (rank_name) VALUES (?)"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 100, name)
	cmd.Prepared = True
	cmd.Execute
	Set cmd = Nothing
End Sub

Sub DeleteRank(objConn, id)
	Const adInteger = 3
	Const adParamInput = 1, adCmdText = 1

	Dim cmd
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "DELETE FROM [rank] WHERE rank_id = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adInteger, adParamInput, , CInt(id))
	cmd.Execute
	Set cmd = Nothing
End Sub

Function CheckPhoneNumberIsUnique(objConn, phone, currentId)
	Const adVarChar = 200, adInteger = 3, adParamInput = 1, adCmdText = 1

	Dim cmd, rs
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "SELECT staff_id FROM staff WHERE staff_phone = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 20, phone)
	If Not IsNull(currentId) And Trim(CStr(currentId)) <> "" Then
		cmd.CommandText = cmd.CommandText & " AND staff_id <> ?"
		cmd.Parameters.Append cmd.CreateParameter("p2", adInteger, adParamInput, , CInt(currentId))
	End If
	Set rs = cmd.Execute
	Set cmd = Nothing

	' if no record found, return true (unique)
	If rs.EOF Then
		CheckPhoneNumberIsUnique = True
		rs.Close
		Set rs = Nothing
		Exit Function
	End If

	' if record found, return false (not unique)
	CheckPhoneNumberIsUnique = False
	rs.Close
	Set rs = Nothing
End Function

Function CheckIcnoUnique(objConn, icno, currentId)
	Const adVarChar = 200, adInteger = 3, adParamInput = 1, adCmdText = 1

	Dim cmd, rs
	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "SELECT staff_id FROM staff WHERE staff_icno = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 20, icno)
	If Not IsNull(currentId) And Trim(CStr(currentId)) <> "" Then
		cmd.CommandText = cmd.CommandText & " AND staff_id <> ?"
		cmd.Parameters.Append cmd.CreateParameter("p2", adInteger, adParamInput, , CInt(currentId))
	End If
	Set rs = cmd.Execute
	Set cmd = Nothing

	' if no record found, return true (unique)
	If rs.EOF Then
		CheckIcnoUnique = True
		rs.Close
		Set rs = Nothing
		Exit Function
	End If

	' if record found, return false (not unique)
	CheckIcnoUnique = False
	rs.Close
	Set rs = Nothing
End Function

Function checkUserValid(username, password)
	Const adVarChar = 200, adParamInput = 1, adCmdText = 1
	Dim cmd, rs
	If IsNull(username) Or IsNull(password) Then
		checkUserValid = False
		Exit Function
	End If

	Set cmd = Server.CreateObject("ADODB.Command")
	cmd.ActiveConnection = objConn
	cmd.CommandType = adCmdText
	cmd.CommandText = "SELECT user_id FROM [user] WHERE username = ? AND password = ?"
	cmd.Parameters.Append cmd.CreateParameter("p1", adVarChar, adParamInput, 100, Trim(CStr(username)))
	cmd.Parameters.Append cmd.CreateParameter("p2", adVarChar, adParamInput, 255, Trim(CStr(password)))

	Set rs = cmd.Execute
	Set cmd = Nothing

	' if no record found, return false
	If rs.EOF Then
		checkUserValid = False
		rs.Close
		Set rs = Nothing
		Exit Function
	End If

	' if record found, return true
	checkUserValid = True
	rs.Close
	Set rs = Nothing
End Function

%>
