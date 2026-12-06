<?php
$start_year = 2026;
$current_year = (int) date('Y');
$copyright_year = ($current_year > $start_year) ? "{$start_year} – {$current_year}" : (string) $start_year;
?>
<footer class="site-footer">
  <p>
    &copy; <?= htmlspecialchars($copyright_year) ?> Repair Café Web App Contributors.
    Licensed under the
    <a href="https://gnu.org" target="_blank" rel="noopener noreferrer">AGPL-3.0</a>.
    &middot;
    <a href="https://github.com/code-warrior/repair-cafe-web-app" target="_blank" rel="noopener noreferrer">Source Code</a>
  </p>
</footer>
