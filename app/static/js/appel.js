// app/static/js/appel.js

async function markAttendance(status) {
    
    // 1. Désactiver les boutons pour éviter les doubles-clics
    document.getElementById('btn-present').disabled = true;
    document.getElementById('btn-absent').disabled = true;

    // 2. Récupérer les IDs depuis les attributs data-*
    const controls = document.getElementById('attendance-controls');
    const studentId = controls.getAttribute('data-student-id');
    const sessionId = controls.getAttribute('data-session-id');

    const data = {
        student_id: studentId,
        session_id: sessionId,
        status: status
    };

    try {
        // 3. Envoyer la requête à l'API Flask
        const response = await fetch('/api/mark_attendance', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(data),
        });

        if (response.ok) {
            const result = await response.json();
            
            // 4. Redirection vers l'étudiant suivant
            if (result.next_student_url) {
                window.location.href = result.next_student_url;
            } else {
                console.error("L'API n'a pas renvoyé d'URL suivante.");
            }
            
        } else {
            // Gérer l'erreur API
            console.error("Erreur lors de l'enregistrement.");
            document.getElementById('btn-present').disabled = false;
            document.getElementById('btn-absent').disabled = false;
        }
    } catch (error) {
        // Gérer l'erreur réseau
        console.error('Erreur réseau:', error);
        document.getElementById('btn-present').disabled = false;
        document.getElementById('btn-absent').disabled = false;
    }
}