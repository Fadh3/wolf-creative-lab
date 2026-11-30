(() => {
  const titleInput = document.getElementById("document-title");
  const writingArea = document.getElementById("writing-area");
  const saveState = document.getElementById("save-state");
  const saveLabel = document.getElementById("save-label");
  const wordCount = document.getElementById("word-count");
  const characterCount = document.getElementById("character-count");

  const STORAGE_KEY = "wcl.manuscript-room.draft.v1";
  let saveTimer;

  function updateCounts() {
    const text = writingArea.value;
    const words = text.trim() ? text.trim().split(/\s+/u).length : 0;
    wordCount.textContent = `${words} ${words === 1 ? "word" : "words"}`;
    characterCount.textContent = `${text.length} ${text.length === 1 ? "character" : "characters"}`;
  }

  function setSaveState(state, label) {
    saveState.classList.remove("is-saving", "is-error");
    if (state) saveState.classList.add(state);
    saveLabel.textContent = label;
  }

  function saveDraft() {
    setSaveState("is-saving", "Saving…");
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify({
        title: titleInput.value,
        content: writingArea.value,
        updatedAt: new Date().toISOString()
      }));
      setSaveState("", "Saved locally");
    } catch {
      setSaveState("is-error", "Unable to save");
    }
  }

  function scheduleSave() {
    setSaveState("is-saving", "Unsaved changes");
    window.clearTimeout(saveTimer);
    saveTimer = window.setTimeout(saveDraft, 450);
  }

  function restoreDraft() {
    try {
      const draft = JSON.parse(localStorage.getItem(STORAGE_KEY) || "null");
      if (!draft) return;
      titleInput.value = typeof draft.title === "string" ? draft.title : "";
      writingArea.value = typeof draft.content === "string" ? draft.content : "";
    } catch {
      setSaveState("is-error", "Draft unavailable");
    }
  }

  titleInput.addEventListener("input", scheduleSave);
  writingArea.addEventListener("input", () => {
    updateCounts();
    scheduleSave();
  });

  restoreDraft();
  updateCounts();
})();