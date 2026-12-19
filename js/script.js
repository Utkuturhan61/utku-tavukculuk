// Karanlık / Aydınlık Mod Değiştirme
function temaUygula(koyuMu) {
    const btn = document.getElementById("tema-btn");
    document.body.classList.toggle("dark-mode", koyuMu);
    if (btn) {
        btn.textContent = koyuMu ? "☀️ Açık Mod" : "🌙 Koyu Mod";
    }
}

function temaDegistir() {
    const koyuOlacak = !document.body.classList.contains("dark-mode");
    temaUygula(koyuOlacak);
    try {
        localStorage.setItem("utku_tema", koyuOlacak ? "koyu" : "acik");
    } catch (e) {}
}

try {
    if (localStorage.getItem("utku_tema") === "koyu") {
        temaUygula(true);
    }
} catch (e) {}
