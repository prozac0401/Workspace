// Excel splits columns on tabs. Build the clipboard text from the visible table.
(() => {
  const button = document.getElementById('copy-list');
  const table = document.querySelector('#practice-list table');
  if (!button || !table || !navigator.clipboard?.writeText) return;
  button.hidden = false;
  button.addEventListener('click', async () => {
    const status = document.getElementById('copy-status');
    const rows = Array.from(table.rows, row =>
      Array.from(row.cells, cell => cell.textContent.trim()).join('\t'));
    try {
      await navigator.clipboard.writeText(rows.join('\r\n'));
      status.textContent = '복사했습니다. Excel에서 A1을 선택하고 붙여 넣으세요.';
    } catch {
      status.textContent = '자동으로 복사하지 못했습니다. 위 표 전체를 직접 선택해 복사하세요.';
    }
  });
})();
