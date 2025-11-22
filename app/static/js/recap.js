// static/js/recap.js

const studentsContainer = document.getElementById("students-container");

async function fetchStudents() {
    try {
       const res = await fetch(`/api/appel/${courseId}`);
       if (!res.ok) throw new Error(`Erreur HTTP ${res.status}`);
       const data = await res.json();
       console.log('Données reçues de l\'API :', data);
       return Array.isArray(data) ? data : [];

    } catch (err) {
        console.error('fetchStudents error', err);
        if (studentsContainer) studentsContainer.innerHTML = `<div class="text-center text-danger">Impossible de charger les étudiants (${err.message})</div>`;
        return [];
    }
}

function createCard(student) {
    const col = document.createElement("div");
    col.classList.add("col-12", "col-sm-6", "col-md-4", "col-lg-2");

    const card = document.createElement("div");
    card.classList.add("student-card");

    // --- photo ---
    const photoContainer = document.createElement("div");
    photoContainer.classList.add("student-photo-container");

    student.photo = student.photo || 'default.jpg'; // à changer
    if (student.photo) {
        const img = document.createElement("img");  
        img.src = `/static/img/${student.photo}`;
        img.alt = `Photo de ${student.first_name} ${student.last_name}`;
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
    const statusDiv = document.createElement("div");
    statusDiv.classList.add("student-status");

    if (student.currentStatus === "present") {
        statusDiv.classList.add("status-present");
        statusDiv.textContent = "Présent";
    } else if (student.currentStatus === "absent") {
        statusDiv.classList.add("status-absent");
        statusDiv.textContent = "Absent";
    } else {
        statusDiv.classList.add("status-non-defini");
        statusDiv.textContent = "Non défini";
    }

    // --- Assemble ---
    nameDiv.appendChild(first_name)
    nameDiv.appendChild(last_name)
    info.appendChild(nameDiv);
    info.appendChild(statusDiv);

    card.appendChild(photoContainer);
    card.appendChild(info);
    col.appendChild(card);

    return col;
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

document.addEventListener("DOMContentLoaded", () => {
    renderStudents();
});