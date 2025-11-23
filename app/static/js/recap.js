// static/js/recap.js
import { fetchStudents } from "./fetch_students.js";

const studentsContainer = document.getElementById("students-container");

function createCard(student) {
    const col = document.createElement("div");
    col.classList.add("col-4", "col-md-3", "col-lg-2", "student-box");

    const card = document.createElement("div");
    card.classList.add("student-card");

    // --- photo ---
    const photoContainer = document.createElement("div");
    photoContainer.classList.add("student-photo-container");

    student.photo = student.photo || 'default.png'; // à changer
    if (student.photo) {
        const img = document.createElement("img");  
        img.src = `/static/img/${student.photo}`;
        img.alt = `Photo de ${student.firstName} ${student.lastName}`;
        img.classList.add("student-photo");
        photoContainer.appendChild(img);
    } else {
        const fallback = document.createElement("div"); //photo defaut plutot 
        fallback.classList.add("student-photo-fallback");
        fallback.textContent = "Pas de photo";
        photoContainer.appendChild(fallback);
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
    
    first_name.textContent = student.firstName || '';
    last_name.textContent = student.lastName || '';

    // --- Status ---
    const statusBtn = document.createElement("button");
    statusBtn.classList.add("btn", "btn-sm", "mt-1", "mt-md-2");
    updateStatusButton(student, statusBtn);
    statusBtn.onclick = async () => changeStatus(student, statusBtn);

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
    const status = student.currentStatus;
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

async function renderStudents() {
    const students = await fetchStudents();
    if (students.length === 0) {
            // aucun étudiant
            const emptyDiv = document.createElement("div");
            emptyDiv.classList.add("text-center", "text-muted");
            emptyDiv.textContent = "Aucun étudiant trouvé.";
            studentsContainer.appendChild(emptyDiv);
        } else {
            // ajouter chaque étudiant
            students.forEach(student => {
                const cardCol = createCard(student);
                studentsContainer.appendChild(cardCol);
            });
        }
}

async function changeStatus(student, btn) {
    student.currentStatus = student.currentStatus === "present" ? "absent" : "present";
    updateStatusButton(student, btn);
    await fetch(`/api/appel/${courseId}`, {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify({student_id: student.id, status: student.currentStatus})
    })
}
document.addEventListener("DOMContentLoaded", () => {
    renderStudents();
});