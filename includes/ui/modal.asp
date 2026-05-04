<!-- Department Modal -->
<div class="modal fade" id="departmentModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h1 class="modal-title fs-5" id="departmentModalTitle">Department</h1>
				<button
					type="button"
					class="btn-close"
					data-bs-dismiss="modal"
					aria-label="Close"
				></button>
			</div>
			<div class="modal-body">
				<form id="departmentModalForm" method="post">
					<input type="hidden" id="modalDepartmentId" name="id" />
					<div class="mb-3">
						<label for="modalDepartmentName" class="form-label"
							>Department Name</label
						>
						<input
							type="text"
							class="form-control"
							id="modalDepartmentName"
							name="name"
						/>
					</div>
				</form>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
					Close
				</button>
				<button
					type="button"
					class="btn btn-primary"
					id="departmentModalSubmit"
				>
					default text
				</button>
			</div>
		</div>
	</div>
</div>

<!-- Rank Modal -->
<div class="modal fade" id="rankModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h1 class="modal-title fs-5" id="rankModalTitle">Rank</h1>
				<button
					type="button"
					class="btn-close"
					data-bs-dismiss="modal"
					aria-label="Close"
				></button>
			</div>
			<div class="modal-body">
				<form id="rankModalForm" method="post">
					<input type="hidden" id="modalRankId" name="id" />
					<div class="mb-3">
						<label for="modalRankName" class="form-label">Rank Name</label>
						<input
							type="text"
							class="form-control"
							id="modalRankName"
							name="name"
						/>
					</div>
				</form>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
					Close
				</button>
				<button type="button" class="btn btn-primary" id="rankModalSubmit">
					Save
				</button>
			</div>
		</div>
	</div>
</div>

<!-- Modal for delete confirmation -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h1 class="modal-title fs-5" id="deleteModalTitle">
					Delete Confirmation
				</h1>
				<button
					type="button"
					class="btn-close"
					data-bs-dismiss="modal"
					aria-label="Close"
				></button>
			</div>
			<div class="modal-body">
				<form id="deleteModalForm">
					<input type="hidden" name="id" id="deleteEntityId" />
					<input type="hidden" id="deleteEntityType" />
					<p id="deleteModalBodyText">Are you sure you want to delete this?</p>
				</form>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
					Close
				</button>
				<button type="button" class="btn btn-danger" id="deleteModalSubmit">
					Delete
				</button>
			</div>
		</div>
	</div>
</div>
