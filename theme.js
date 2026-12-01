(() => {
  const root = document.documentElement;
  const button = document.querySelector('#theme-toggle');
  const label = button?.querySelector('.theme-toggle-label');
  const storageKey = 'curso-senai-theme';

  function applyTheme(theme) {
    const isDark = theme === 'dark';
    root.dataset.theme = theme;
    button?.setAttribute('aria-pressed', String(isDark));
    if (label) label.textContent = isDark ? 'Modo claro' : 'Modo escuro';
  }

  const storedTheme = localStorage.getItem(storageKey);
  applyTheme(storedTheme === 'dark' || storedTheme === 'light' ? storedTheme : 'light');

  button?.addEventListener('click', () => {
    const nextTheme = root.dataset.theme === 'dark' ? 'light' : 'dark';
    localStorage.setItem(storageKey, nextTheme);
    applyTheme(nextTheme);
  });

  const filterButtons = document.querySelectorAll('.filter-button');
  const projectCards = document.querySelectorAll('.project-card');
  filterButtons.forEach((filterButton) => {
    filterButton.addEventListener('click', () => {
      const filter = filterButton.dataset.filter;
      filterButtons.forEach((item) => item.classList.toggle('is-active', item === filterButton));
      projectCards.forEach((card) => {
        const categories = card.dataset.category || '';
        card.classList.toggle('is-hidden', filter !== 'all' && !categories.includes(filter));
      });
    });
  });
})();
