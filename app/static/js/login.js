document.querySelector('form').addEventListener('submit', function(event) {
    event.preventDefault();
    
    const form = event.target;
    const formData = new FormData(form);
    
    fetch(form.action, {
        method: form.method,
        body: formData
    })
    .then(response => {
        if (response.ok) { 
            window.location.href = '/';
        } else {
            return response.json(); 
        }
    })
    .then(data => {
        if (data && data.message) {
            let errorDiv = document.querySelector(".error-message");
            if (!errorDiv) {
                errorDiv = document.createElement("div");
                errorDiv.classList.add("error-message");
                form.prepend(errorDiv)
            }
            errorDiv.textContent = `${data.message}`;
        }
    })
    .catch(error => {
        console.error('Erreur réseau ou du serveur:', error);
    });
});