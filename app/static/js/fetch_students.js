// fetch_students.js

export async function fetchStudents() {
    try {
       const res = await fetch(`/api/appel/${courseId}`);
       if (!res.ok) throw new Error(`Erreur HTTP ${res.status}`);
       const data = await res.json();
       return Array.isArray(data) ? data : [];

    } catch (err) {
        console.error('fetchStudents error', err);
        document.body.insertAdjacentHTML(
        "afterbegin",
        `<div style="color:red;text-align:center;">${err}</div>`);
        return [];
    }
}