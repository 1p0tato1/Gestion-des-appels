document.querySelector('form').addEventListener('submit', function(event) {
    event.preventDefault();

    const form = event.target;
    const formData = new FormData(form);

    fetch(form.action, {
        method: form.method,
        body: formData
    })
    .then(res => res.json()) 
    .then(data => {
        if (data.next_page) {
            window.location.href = data.next_page;
        } else if (data.message) {
            let errorDiv = form.querySelector(".error-message");
            if (!errorDiv) {
                errorDiv = document.createElement("div");
                errorDiv.classList.add("error-message");
                form.prepend(errorDiv);
            }
            errorDiv.textContent = data.message;
        }
    })
    .catch(error => {
        console.error('Erreur réseau ou serveur:', error);
    });
});
