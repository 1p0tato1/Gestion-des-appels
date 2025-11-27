// static/js/recap.js
import { fetchStudents } from "./fetch_students.js";

const studentsContainer = document.getElementById("students-container");
const courseId = window.courseId; // Defined in the HTML template
let allStudents = [];

function createCard(student) {
    const col = document.createElement("div");
    col.classList.add("col-4", "col-md-3", "col-lg-2", "student-box");

    const card = document.createElement("div");
    card.classList.add("student-card");

    // --- photo ---
    const photoContainer = document.createElement("div");
    photoContainer.classList.add("student-photo-container");

    student.photo_url = student.photo_url || 'default.png'; // à changer
    if (student.photo_url) {
        const img = document.createElement("img");
        img.src = student.photo_url || '/static/img/default.png';
        img.alt = `Photo de ${student.first_name} ${student.last_name}`;
        img.classList.add("student-photo");
        photoContainer.appendChild(img);
    }

    // --- info ---
    const info = document.createElement("div");
    info.classList.add("student-info");

    // --- Name ---
    const nameDiv = document.createElement("div");
    const first_name = document.createElement("span");
    const last_name = document.createElement("span");

    nameDiv.classList.add("student-name");
    last_name.classList.add("text-primary");

    first_name.textContent = student.first_name || '';
    last_name.textContent = student.last_name || '';

    // --- Status ---
    const statusBtn = document.createElement("button");
    statusBtn.classList.add("btn", "btn-sm", "mt-1", "mt-md-2");
    updateStatusButton(student, statusBtn);

    // Disable click if validated
    if (window.isValidated) {
        statusBtn.disabled = true;
        statusBtn.style.cursor = "not-allowed";
    } else {
        statusBtn.onclick = async () => changeStatus(student, statusBtn);
    }

    // --- Assemble ---
    nameDiv.appendChild(first_name);
    nameDiv.appendChild(document.createElement("br"));
    nameDiv.appendChild(last_name);
    info.appendChild(nameDiv);
    info.appendChild(statusBtn);

    card.appendChild(photoContainer);
    card.appendChild(info);
    col.appendChild(card);

    return col;
}

function updateStatusButton(student, btn) {
    const status = student.current_status;
    btn.textContent =
        status === "present" ? "Présent" :
            status === "absent" ? "Absent" :
                "Inconnu";

    // reset classes
    btn.classList.remove("btn-success", "btn-danger", "btn-secondary");

    if (status === "present") btn.classList.add("btn-success");
    else if (status === "absent") btn.classList.add("btn-danger");
    else btn.classList.add("btn-secondary");
}

async function changeStatus(student, btn) {
    student.current_status = student.current_status === "present" ? "absent" : "present";
    updateStatusButton(student, btn);
    await fetch(`/api/appel/${courseId}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ student_id: student.id, status: student.current_status })
    })
    checkValidationStatus();
}

async function renderStudents() {
    allStudents = await fetchStudents();
    if (allStudents.length === 0) {
        // aucun étudiant
        const emptyDiv = document.createElement("div");
        emptyDiv.classList.add("text-center", "text-muted");
        emptyDiv.textContent = "Aucun étudiant trouvé.";
        studentsContainer.appendChild(emptyDiv);
    } else {
        // ajouter chaque étudiant
        allStudents.forEach(student => {
            const cardCol = createCard(student);
            studentsContainer.appendChild(cardCol);
        });
    }
    checkValidationStatus();
}

async function checkValidationStatus() {
    const btnValidate = document.querySelector(".btn-validate");
    if (!btnValidate) return;

    if (window.isValidated) {
        btnValidate.disabled = true;
        btnValidate.textContent = "Appel déjà validé";
        btnValidate.classList.remove("btn-primary");
        btnValidate.classList.add("btn-secondary");
        return;
    }

    try {
        // On demande au serveur si l'appel est validable
        const response = await fetch('/api/appels/valider', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ course_id: courseId })
        });
        const result = await response.json();

        // On active/désactive le bouton selon `validable`
        btnValidate.disabled = !result.validable;
        btnValidate.title = result.message || "";

        if (result.validable) {
            btnValidate.disabled = false;
            btnValidate.classList.add("btn-primary");
            btnValidate.classList.remove("btn-secondary");
            btnValidate.textContent = "Valider l'appel";
        } else {
            btnValidate.disabled = true;
            btnValidate.classList.add("btn-secondary");
            btnValidate.classList.remove("btn-primary");
            btnValidate.textContent = "Appel incomplet";
        }
    } catch (error) {
        console.error("Erreur check validation:", error);
    }
}


document.addEventListener("DOMContentLoaded", () => {
    renderStudents();

    const btnValidate = document.querySelector(".btn-validate");
    if (btnValidate) {
        btnValidate.addEventListener("click", async () => {
            if (btnValidate.disabled) return;

            if (!confirm("Voulez-vous vraiment valider l'appel ? Cette action est irréversible.")) {
                return;
            }

            try {
                const response = await fetch('/api/appels/valider', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ course_id: courseId })
                });

                const result = await response.json();

                if (response.ok) {
                    alert("Appel validé avec succès !");
                    window.location.href = "/";
                } else {
                    alert("Erreur : " + result.message);
                }
            } catch (error) {
                console.error("Erreur validation:", error);
                alert("Une erreur est survenue lors de la validation.");
            }
        });
    }
});