// Department show modal for edit
$(document).on("click", ".edit-dept", function () {
  const id = $(this).data("id");
  const name = $(this).data("name");
  $("#modalDepartmentName").val(name);
  $("#modalDepartmentId").val(id);
  $("#departmentModalTitle").text("Edit Department");
  $("#departmentModalSubmit").text("Save changes");
  $("#departmentModal").modal("show");
});

// Department show modal for add
$(document).on("click", ".add-dept", function () {
  $("#modalDepartmentName").val("");
  $("#modalDepartmentId").val("new");
  $("#departmentModalTitle").text("Add Department");
  $("#departmentModalSubmit").text("Add Department");
  $("#departmentModal").modal("show");
});

// Department submit
$(document).on("click", "#departmentModalSubmit", function (e) {
  e.preventDefault();
  const id = String($("#modalDepartmentId").val() || "").trim();
  const $form = $("#departmentModalForm");
  if (!$form.length) return;
  if (id === "new") {
    $form.attr("action", "includes/department_controller.asp?action=insert");
  } else {
    $form.attr("action", "includes/department_controller.asp?action=update");
  }
  $form.trigger("submit");
});

// -----------------------

// Rank show modal for edit
$(document).on("click", ".edit-rank", function () {
  const id = $(this).data("id");
  const name = $(this).data("name");
  $("#modalRankName").val(name);
  $("#modalRankId").val(id);
  $("#rankModalTitle").text("Edit Rank");
  $("#rankModalSubmit").text("Save changes");
  $("#rankModal").modal("show");
});

// Rank show modal for add
$(document).on("click", ".add-rank", function () {
  $("#modalRankName").val("");
  $("#modalRankId").val("new");
  $("#rankModalTitle").text("Add Rank");
  $("#rankModalSubmit").text("Add Rank");
  $("#rankModal").modal("show");
});

// Rank submit
$(document).on("click", "#rankModalSubmit", function (e) {
  e.preventDefault();
  const id = String($("#modalRankId").val() || "").trim();
  const $form = $("#rankModalForm");
  if (!$form.length) return;
  if (id === "new") {
    $form.attr("action", "includes/rank_controller.asp?action=insert");
  } else {
    $form.attr("action", "includes/rank_controller.asp?action=update");
  }
  $form.trigger("submit");
});

// Delete show modal
$(document).on("click", ".delete-btn", function () {
  const id = $(this).data("id");
  const type = $(this).data("type");
  // Set the values in the modal cuz modal is shared between different entity types
  $("#deleteEntityId").val(id);
  $("#deleteEntityType").val(type);
  $("#deleteModalBodyText").text(
    `Are you sure you want to delete this ${type}?`,
  );
  $("#deleteModal").modal("show");
});

// Delete modal submit
$(document).on("click", "#deleteModalSubmit", function () {
  const id = $("#deleteEntityId").val();
  const type = $("#deleteEntityType").val();
  if (!id || !type) return;
  const $form = $("#deleteModalForm");
  if (!$form.length) return;

  $form.attr("method", "post");

  $form.attr("action", `includes/${type}_controller.asp?action=delete`);
  $form.trigger("submit");
});
