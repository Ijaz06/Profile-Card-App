// theme.js: colours, spacing and font sizes in one place.
export const colors = { primary: '#1CB0F6', accent: '#FFC800', ink: '#111111', muted: '#686868', surface: '#FFFFFF', canvas: '#FAFAFA' };
export const spacing = { xs: 4, sm: 8, md: 16, lg: 24, xl: 32 };
export const font = { title: 24, subtitle: 16, body: 14, small: 12 };

// Usage:
// import { colors, spacing, font } from './theme';
// const styles = StyleSheet.create({ name: { fontSize: font.title, fontWeight: '800', color: colors.ink } });
// Text scales with the system font size by default; do not set allowFontScaling={false}.
