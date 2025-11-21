// static/js/appel.js

const cardsContainer = document.getElementById('cards-container');
const progressBar = document.getElementById('progress-bar');
const btnPresent = document.getElementById('btn-present');
const btnAbsent = document.getElementById('btn-absent');
const navPrev = document.getElementById('nav-prev');
const navNext = document.getElementById('nav-next');
const studentPhoto = document.getElementById('student-photo');
const studentFirst = document.getElementById('student-first');
const studentLast = document.getElementById('student-last');
const studentStatus = document.getElementById('student-status');

let students = [];
let currentIndex = 0;

async function fetchStudents() {
    try {
       const res = await fetch(`/api/appel/${courseId}`);
       if (!res.ok) throw new Error(`Erreur HTTP ${res.status}`);
       const data = await res.json();
       students = Array.isArray(data) ? data : [];
       console.log('Données reçues de l\'API :', data);
       if (students.length === 0) {
        showEmptyState();   // Si aucun étudiant on affiche un message
       } else {
        renderCurrent();
        updateProgress();
       }
    } catch (err) {
        console.error('fetchStudents error', err);
        if (cardsContainer) cardsContainer.innerHTML = `<div class="text-center text-danger">Impossible de charger les étudiants (${err.message})</div>`;
    }
}

function showEmptyState() { // Si aucun étudiant
        if (!cardsContainer) return;
        cardsContainer.innerHTML = `
            <div class="student-card text-center p-4">
                <h3>Aucun étudiant trouvé pour ce cours.</h3>
                <p class="text-muted">Vérifie la base de données ou la configuration.</p>
            </div>
        `;
        // masquer boutons si présent dans page
        if (btnAbsent) btnAbsent.style.display = 'none';
        if (btnPresent) btnPresent.style.display = 'none';
}

function showFinishedState() {
    // redirect vers la page d'appel terminé avec le course_id
    window.location.href = `/appel_termine/${courseId}`;
}

function hideActionButtons() {
    if (btnAbsent) btnAbsent.style.display = 'none';
    if (btnPresent) btnPresent.style.display = 'none';
    if (navPrev) navPrev.style.display = 'none';
    if (navNext) navNext.style.display = 'none';
}

function renderCurrent() {
    updateNavButtons()
    if (!students || students.length === 0) return;
    const student = students[currentIndex] || {};
    const status = student.currentStatus || null;
    
    if (studentPhoto) studentPhoto.innerHTML = '';
    const photo = document.createElement('img');
    photo.className = 'student-img shadow-lg'; // à changer
    photo.src = student.photoUrl || '/static/img/ichigo.jpg';
    photo.alt = `${student.firstName || ''} ${student.lastName || ''}`.trim();
    if (studentPhoto) studentPhoto.appendChild(photo);

    // Affiche nom prénom
    if (studentFirst) studentFirst.textContent = student.firstName || '';
    if (studentLast) studentLast.textContent = student.lastName || '';

    // Affiche le statut
    let display = 'Non défini';
    if (status === 'present') display = 'Présent';
    else if (status === 'absent') display = 'Absent';
    else if (status === 'late') display = 'En retard';

    if (studentStatus) studentStatus.textContent = display;

    if (studentStatus) studentStatus.classList.remove('text-muted', 'text-success', 'text-danger', 'text-warning');
    if (status === 'present') {
        studentStatus.classList.add('text-success');
    } else if (status === 'absent') {
        studentStatus.classList.add('text-danger');
    } else if (status === 'late') {
        studentStatus.classList.add('text-warning');
    } else {
        studentStatus.classList.add('text-muted');
    }
}

document.addEventListener('DOMContentLoaded', () => {
    fetchStudents();
    // Wire up UI event handlers
    if (navNext) navNext.addEventListener('click', () => { nextStudent(); });
    if (navPrev) navPrev.addEventListener('click', () => { prevStudent(); });
    if (btnPresent) btnPresent.addEventListener('click', () => { markCurrent('present'); });
    if (btnAbsent) btnAbsent.addEventListener('click', () => { markCurrent('absent'); });
});

function nextStudent() {
    if (!students || students.length === 0) return;
    if (currentIndex===students.length-1) {
        showFinishedState();
    }
    currentIndex = Math.min(currentIndex + 1, students.length - 1);
    updateProgress();
    renderCurrent();
}

function prevStudent() {
    if (!students || students.length === 0) return;
    currentIndex = Math.max(currentIndex - 1, 0);
    updateProgress();
    renderCurrent();
}

function markCurrent(status) {
    if (!students || students.length === 0) return;
    students[currentIndex].currentStatus = status;
    
    // Envoyer le statut au serveur
    const studentId = students[currentIndex].id;
    fetch(`/api/appel/${courseId}`, {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify({student_id: studentId, status: status})
    }).then(() => {
        // Passer au prochain étudiant
        if (currentIndex < students.length - 1) {
            currentIndex += 1;
            updateProgress();
            renderCurrent();
        } else {
            showFinishedState();
        }
    }).catch(err => console.error('Erreur POST:', err));
}

function updateProgress() {
    if (!progressBar || !students) return;
    const total = students.length;
    const pct = total === 0 ? 0 : Math.round((currentIndex / total) * 100);
    progressBar.style.width = `${pct}%`;
    progressBar.setAttribute('aria-valuenow', String(pct));
}

function updateNavButtons() {
    if (currentIndex === 0) {
        navPrev.classList.remove('btn-outline-primary');
        navPrev.classList.add('btn-outline-secondary');
        navPrev.disabled = true;
    } else {
        navPrev.classList.remove('btn-outline-secondary');
        navPrev.classList.add('btn-outline-primary');
        navPrev.disabled = false;
    }
}