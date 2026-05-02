<%
Sub AppendValidationError(ByRef errors, message)
	errors = errors & message & "<br>"
End Sub

Function isIcNumberUnique(objConn, icno, currentId)
	isIcNumberUnique = CheckIcnoUnique(objConn, icno, currentId)
End Function

Function isPhoneNumberUnique(objConn, phone, currentId)
	isPhoneNumberUnique = CheckPhoneNumberIsUnique(objConn, phone, currentId)
End Function

Function IsValidPhone(val)
	IsValidPhone = RegexTest(Trim(val), "^[0-9\-\+\(\) ]{7,20}$", True)
End Function

Function IsValidIC(val)
	IsValidIC = RegexTest(Trim(val), "^[0-9]{1,20}$", False)
End Function
' Validation function for employee form. Returns a string of HTML with error messages, or empty string if no errors.
Function BuildStaffValidationErrors(objConn, currentId, name, phone, icno, dob, department_id, state_id, rank_id)
	' each error will add a line to the errors string, which will be returned at the end. If no errors, an empty string is returned.
	Dim errors
	errors = ""

	If IsEmptyValue(name) Then
		AppendValidationError errors, "Name is required."
	ElseIf Not IsValidMaxLength(name, 50) Then
		AppendValidationError errors, "Name must be 50 characters or fewer."
	End If

	If IsEmptyValue(phone) Then
		AppendValidationError errors, "Phone is required."
	ElseIf Not IsValidPhone(phone) Then
		AppendValidationError errors, "Phone must be 7-20 chars and contain only digits, spaces, +, -, or parentheses."
	ElseIf Not isPhoneNumberUnique(objConn, phone, currentId) Then
		AppendValidationError errors, "Phone number already exists."
	End If

	If IsEmptyValue(icno) Then
		AppendValidationError errors, "IC No is required."
	ElseIf Not IsValidIC(icno) Then
		AppendValidationError errors, "IC No must be numeric and up to 20 digits."
	ElseIf Not isIcNumberUnique(objConn, icno, currentId) Then
		AppendValidationError errors, "IC No already exists."
	End If

	If IsEmptyValue(dob) Then
		AppendValidationError errors, "Date of Birth is required."
	ElseIf Not IsValidDate(dob) Then
		AppendValidationError errors, "Date of Birth is not a valid date."
	End If

	If Not IsValidPositiveInt(department_id) Then
		AppendValidationError errors, "Department is required."
	End If

	If Not IsValidPositiveInt(state_id) Then
		AppendValidationError errors, "State is required."
	End If

	If Not IsValidPositiveInt(rank_id) Then
		AppendValidationError errors, "Rank is required."
	End If

	BuildStaffValidationErrors = errors
End Function

%>