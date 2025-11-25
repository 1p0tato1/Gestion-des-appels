// static/js/recap.js
import { fetchStudents } from "./fetch_students.js";

const studentsContainer = document.getElementById("students-container");
const courseId = window.courseId; // Defined in the HTML template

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

let allStudents = [];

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

function checkValidationStatus() {
    const btnValidate = document.querySelector(".btn-validate");
    if (!btnValidate) return;

    // Si déjà validé, on désactive le bouton
    if (window.isValidated) {
        btnValidate.disabled = true;
        btnValidate.textContent = "Appel déjà validé";
        btnValidate.classList.add("btn-secondary");
        btnValidate.classList.remove("btn-primary"); // Remove default styles if needed
        return;
    }

    // Vérifier si TOUS les étudiants ont un statut défini (non null/undefined)
    // Note: "present" ou "absent" sont les statuts gérés ici.
    const allHaveStatus = allStudents.every(s => s.current_status && s.current_status !== "Inconnu");

    btnValidate.disabled = !allHaveStatus;
    if (!allHaveStatus) {
        btnValidate.classList.add("disabled");
        btnValidate.title = "Tous les étudiants doivent avoir un statut pour valider.";
    } else {
        btnValidate.classList.remove("disabled");
        btnValidate.title = "";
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