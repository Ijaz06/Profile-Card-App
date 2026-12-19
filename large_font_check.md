# Test with a larger font size

- Android: Settings > Display > Font size (and Display size). Set it to the largest, reopen your app.
- iOS: Settings > Accessibility > Display & Text Size > Larger Text.
- Emulator: the same settings exist inside the emulator.

What to look for: text cut off, buttons overlapping, chips not wrapping to a new line. Fix it with flexible layouts
(Wrap / flexWrap, scrolling, no fixed heights on text containers) rather than smaller fonts.
