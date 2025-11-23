// static/js/appel.js

import { fetchStudents } from "./fetch_students.js";

const studentContainer = document.getElementById('card-container');
const progressBar = document.getElementById('progress-bar');
const btnPresent = document.getElementById('btn-present');
const btnAbsent = document.getElementById('btn-absent');
const navPrev = document.getElementById('nav-prev');
const navNext = document.getElementById('nav-next');
const studentPhoto = document.getElementById('student-img');
const studentFirst = document.getElementById('student-first');
const studentLast = document.getElementById('student-last');
const studentStatus = document.getElementById('student-status');

let students = [];
let currentIndex = 0;

function showEmptyState() { // Si aucun étudiant
        if (!studentContainer) return;
        studentContainer.innerHTML = `
            <div class="student-card text-center p-4">
                <h3>Aucun étudiant trouvé pour ce cours.</h3>
                <p class="text-muted">Vérifie la base de données ou la configuration.</p>
            </div>
        `;
        // masquer boutons si présent dans page
        if (btnAbsent) btnAbsent.style.display = 'none';
        if (btnPresent) btnPresent.style.display = 'none';
}

function redirectToRecap() {
    // redirect vers la page d'appel terminé avec le course_id
    window.location.href = `/appel/${courseId}/recap`;
}

function showPhoto(card, photo) {
    studentPhoto.appendChild(photo);
    card.classList.remove("invisible");
    card.classList.add("visible");
}

function renderCurrent() {
    const card = document.getElementById("card-container");
    card.classList.remove("visible");
    card.classList.add("invisible");
    
    updateNavButtons();
    updateProgress();

    if (!students || students.length === 0) return;
    const student = students[currentIndex] || {};
    const status = student.current_status || null;
    

    // Affiche nom prénom
    studentFirst.textContent = student.first_name || '';
    studentLast.textContent = student.last_name || '';

    // Affiche le statut
    let display = 'Inconnu';
    if (status === 'present') display = 'Présent';
    else if (status === 'absent') display = 'Absent';
    else if (status === 'late') display = 'En retard';  // potentiellement à changer 
    studentStatus.textContent = display;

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

    // Affiche la photo
    studentPhoto.innerHTML = '';
    const photo = document.createElement('img');
    photo.className = 'student-photo shadow-lg';
    photo.src = student.photo_url || '/static/img/default.png';
    photo.alt = `${student.first_name || ''} ${student.last_name || ''}`.trim();
    if (photo.complete) {
        showPhoto(card, photo);
    } else {
        photo.onload = () => showPhoto(card, photo);
    };
}

function nextStudent() {
    if (!students || students.length === 0) return;
    if (currentIndex===students.length-1) {
        redirectToRecap();
    }
    currentIndex = Math.min(currentIndex + 1, students.length - 1);
    renderCurrent();
}

function prevStudent() {
    if (!students || students.length === 0) return;
    currentIndex = Math.max(currentIndex - 1, 0);
    renderCurrent();
}

async function markCurrent(status) {
    if (!students || students.length === 0) return;
    students[currentIndex].currentStatus = status;
    
    // Envoyer le statut au serveur
    const studentId = students[currentIndex].id;
    fetch(`/api/appel/${courseId}`, {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify({student_id: studentId, status: status})
    }).then(() => {
        nextStudent();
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

document.addEventListener('DOMContentLoaded', async () => {
    students = await fetchStudents();
    if (students.length === 0) {
        showEmptyState();
    } 
    updateNavButtons();
    updateProgress();
    renderCurrent();
    // Wire up UI event handlers
    if (navNext) navNext.addEventListener('click', () => { nextStudent();});
    if (navPrev) navPrev.addEventListener('click', () => { prevStudent();});
    if (btnPresent) btnPresent.addEventListener('click', async () => {
        await markCurrent('present');  
    });

    if (btnAbsent) btnAbsent.addEventListener('click', async () => {
        await markCurrent('absent');
    });
});