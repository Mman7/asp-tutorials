// if querystring include ?login_error=1, show invalid login modal
document.addEventListener("DOMContentLoaded", function () {
  const invalidLoginModalEl = $("#invalidLoginModal")[0];
  if (invalidLoginModalEl) {
    const invalidLoginModal = new bootstrap.Modal(invalidLoginModalEl);
    invalidLoginModal.show();
  }
});
