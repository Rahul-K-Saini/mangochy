window#osd {
  padding: 12px 18px;
  border-radius: 0;
  border: 2px solid {{ accent }};
  background: {{ background }};
}

window#osd #container {
  margin: 4px;
}

window#osd image,
window#osd label {
  color: {{ foreground }};
}

window#osd progressbar:disabled,
window#osd image:disabled {
  opacity: 0.5;
}

window#osd progressbar {
  min-height: 6px;
  border-radius: 0;
  background: transparent;
  border: none;
}

window#osd trough {
  min-height: inherit;
  border-radius: 0;
  background: {{ lighter_background }};
}

window#osd progress {
  min-height: inherit;
  border-radius: 0;
  background: {{ accent }};
}
