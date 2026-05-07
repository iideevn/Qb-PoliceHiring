let selectedRank = null;

window.addEventListener("message", function (event) {
    const data = event.data;

    if (data.action === "open") {
        openModal(data);
    }

    if (data.action === "forceClose") {
        closeModal();
    }
});

function openModal(data) {
    const modal = document.getElementById("rank-modal");
    const list  = document.getElementById("rank-list");

    selectedRank = null;
    document.getElementById("player-id").value = "";
    document.getElementById("error-text").style.display = "none";

    list.innerHTML = "";

    if (data.ranks && Array.isArray(data.ranks)) {
        data.ranks.forEach((rank, index) => {
            const item = document.createElement("div");
            item.className = "rank-item";
            item.dataset.grade = rank.grade;
            item.dataset.label = rank.label;

            item.innerHTML = `
                <div class="r-left">
                    <div class="r-title">${rank.label}</div>
                    <div class="r-sub">Grade: ${rank.grade}</div>
                </div>
                <div class="r-grade">#${index}</div>
            `;

            item.addEventListener("click", function () {
                document.querySelectorAll(".rank-item").forEach(el => {
                    el.style.borderColor = "rgba(255,255,255,0.07)";
                    el.style.background  = "#1b1b1b";
                });

                this.style.borderColor = "#ff7a00";
                this.style.background  = "#202020";

                selectedRank = {
                    grade: parseInt(this.dataset.grade),
                    label: this.dataset.label
                };
            });

            list.appendChild(item);
        });
    }

    modal.style.display = "flex";
}

function sendHire() {
    const idInput = document.getElementById("player-id");
    const error   = document.getElementById("error-text");

    const idVal = parseInt(idInput.value);

    if (!selectedRank || !idVal || idVal < 1) {
        error.style.display = "block";
        return;
    }

    error.style.display = "none";

    fetch(`https://${GetParentResourceName()}/hirePlayer`, {
        method: "POST",
        headers: {
            "Content-Type": "application/json; charset=UTF-8",
        },
        body: JSON.stringify({
            id: idVal,
            grade: selectedRank.grade,
            label: selectedRank.label
        }),
    }).then(() => {
        closeModal();
    });
}

function closeModal() {
    const modal = document.getElementById("rank-modal");
    modal.style.display = "none";

    fetch(`https://${GetParentResourceName()}/close`, {
        method: "POST",
        headers: {
            "Content-Type": "application/json; charset=UTF-8",
        },
        body: JSON.stringify({}),
    });
}

document.addEventListener("DOMContentLoaded", function () {
    document.getElementById("btn-close").addEventListener("click", closeModal);
    document.getElementById("btn-hire").addEventListener("click", sendHire);

    document.addEventListener("keyup", function (e) {
        if (e.key === "Escape") {
            closeModal();
        }
    });
});
