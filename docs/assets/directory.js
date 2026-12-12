// All nine links and their original anchors are available without JavaScript.
(() => {
  const directory = document.querySelector(".directory");
  if (!directory) return;
  const filters = directory.querySelector(".filters");
  const groups = [...directory.querySelectorAll(".collection")];
  const count = directory.querySelector("#tool-count");
  function select(group) {
    for (const button of filters.children) {
      button.setAttribute("aria-pressed", String(button.dataset.group === group));
    }
    for (const section of groups) {
      section.hidden = group !== "all" && section.querySelector("h3").id !== group;
    }
    count.textContent = directory.querySelectorAll(".collection:not([hidden]) li").length;
  }
  function followLink() {
    const id = location.hash.slice(1);
    const section = groups.find(item => item.querySelector("h3").id === id);
    if (section) {
      select(id);
      directory.querySelector("#programs").scrollIntoView();
    } else if (!id || id === "programs" || id === "program-list") {
      select("all");
    }
  }
  filters.addEventListener("click", event => {
    const button = event.target.closest("button");
    if (!button) return;
    select(button.dataset.group);
    if (location.hash) history.replaceState(null, "", location.pathname + location.search);
  });
  filters.hidden = false;
  directory.classList.add("filterable");
  select("all");
  followLink();
  window.addEventListener("hashchange", followLink);
})();
