// Generates lib/core/theme/colors.dart + styles.dart from the Figma "Design Tokens" export.
// Run from the project folder:  node tool/gen_theme.js design/design-tokens.tokens.json lib/core/theme  then  dart format lib/core/theme
const fs = require('fs');
const [jsonPath, outDir] = process.argv.slice(2);
const j = JSON.parse(fs.readFileSync(jsonPath, 'utf8'));

const camel = parts => parts.map((p, i) => {
  const words = String(p).replace(/defult/g, 'default').replace(/["']/g, '').trim().split(/[\s\-_/()]+/).filter(Boolean);
  return words.map((w, k) => (i === 0 && k === 0) ? w.toLowerCase() : w[0].toUpperCase() + w.slice(1).toLowerCase()).join('');
}).join('');
const hex = v => { const h = v.replace('#', '').toUpperCase(); const rgb = h.slice(0, 6), a = (h.slice(6, 8) || 'FF'); return '0x' + a + rgb; };

// ---------- colors ----------
const prim = j['color primitives'].foundation;
const primName = {};   // "primary.primary-50" → "primary50"
const primLines = [];
for (const group of Object.keys(prim)) {
  primLines.push(`\n  // ${group}`);
  for (const [k, v] of Object.entries(prim[group])) {
    let name;
    if (k === 'o') name = 'white';
    else if (k === '999') name = 'black';
    else name = camel([k]);            // primary-50 → primary50
    primName[`${group}.${k}`] = name;
    primLines.push(`  static const Color ${name} = Color(${hex(v.value)});`);
  }
}
const tokLines = [];
function walk(node, path) {
  if (node && node.type === 'color' && typeof node.value === 'string') {
    const m = /\{color primitives\.foundation\.([^.]+)\.([^}]+)\}/.exec(node.value);
    const target = m ? primName[`${m[1]}.${m[2]}`] : null;
    const figma = path.map(p => p.replace(/defult/g, 'Defult')).map(p => p[0].toUpperCase() + p.slice(1)).join('/');
    tokLines.push(`  /// Figma: ${figma}\n  static const Color ${camel(path)} = ${target || 'Color(' + hex(node.value) + ')'};`);
    return;
  }
  for (const [k, v] of Object.entries(node)) if (v && typeof v === 'object') walk(v, path.concat(k));
}
const tokens = j['color tokens'];
for (const group of Object.keys(tokens)) { tokLines.push(`\n  // ---------------------------------------------------------------- ${group}`); walk(tokens[group], [group]); }

const colors = `import 'package:flutter/material.dart';

/// Cure colors, generated from the Figma design tokens
/// (design/design-tokens.tokens.json, exported 29 Nov 2026). Don't edit by hand.
///
/// Two layers, exactly like Figma:
/// 1. **Tokens** (use these in UI): named like Figma's color names.
///    Figma \`Text/Neutral/Darker\` → \`AppColors.textNeutralDarker\`.
///    Figma spells "Default" as "Defult"; here it is spelled \`Default\`.
/// 2. **Primitives**: the raw palette the tokens point to (primary50 … primary900, …).
abstract final class AppColors {
  AppColors._();

  // ================================================================ TOKENS
${tokLines.join('\n')}

  // ============================================================ PRIMITIVES
${primLines.join('\n')}
}
`;

// ---------- text styles ----------
const ROLE_SIZE = [];
const groups = j.font;
const styleLines = [];
for (const [fam, roles] of Object.entries(groups)) {
  const any = Object.values(roles)[0].value;
  const family = any.fontFamily === 'Georgia' ? 'georgia' : 'montserrat';
  const weightName = any.fontWeight === 500 ? 'Medium' : any.fontWeight === 600 ? 'SemiBold' : any.fontWeight === 700 ? 'Bold' : 'Regular';
  styleLines.push(`\n  // ${fam.replace(/"/g, "'")}  (${any.fontFamily} ${weightName} ${any.fontWeight})`);
  for (const [role, v] of Object.entries(roles)) {
    const s = v.value;
    if (family === 'montserrat' && weightName === 'Regular') ROLE_SIZE.push(`///   ${role.padEnd(14)} = ${s.fontSize}`);
    styleLines.push(`  static const TextStyle ${family}${weightName}${s.fontSize} = TextStyle(fontFamily: ${family}, fontSize: ${s.fontSize}, fontWeight: FontWeight.w${s.fontWeight}); // ${role}`);
  }
}
const styles = `import 'package:flutter/material.dart';

/// Cure text styles, generated from the Figma design tokens
/// (design/design-tokens.tokens.json, exported 29 Nov 2026).
///
/// WHAT ARE 400 AND 500? "Weight" = how THICK the letters are (0–900).
///   400 = Regular (normal text)       → name has "Regular" → FontWeight.w400
///   500 = Medium  (a bit thicker)     → name has "Medium"  → FontWeight.w500
///   (for reference: 300 Light, 600 SemiBold, 700 Bold — Cure doesn't use them)
///
/// HOW TO PICK THE STYLE: click the text in Figma → Typography panel, read 3 things:
///   Font (Georgia / Montserrat) + Weight (400 / 500) + Size (or the style name):
///     Georgia/Heading 3, Weight 400, (size 24)  →  AppStyles.georgiaRegular24
///     Montserrat Medium, Weight 500, Size 16    →  AppStyles.montserratMedium16
///     Montserrat Regular, Weight 400, Size 14   →  AppStyles.montserratRegular14
///   Then read Colors in the same panel, e.g. Text/Secondary/Defult
///     →  .copyWith(color: AppColors.textSecondaryDefault)
///   Horizontal align Center → textAlign: TextAlign.center on the Text widget.
///
/// Figma style names → size:
${ROLE_SIZE.join('\n')}
///
/// Only family + weight + size (no height, no color). Add color where you use it:
/// \`AppStyles.montserratMedium16.copyWith(color: AppColors.textNeutralDarker)\`.
abstract final class AppStyles {
  AppStyles._();

  /// Body font (Figma "family body").
  static const String montserrat = 'Montserrat';

  /// Title font (Figma "family title" = Georgia). Georgia's license doesn't allow
  /// bundling it in an app, so we ship Gelasio: a free font made to match Georgia.
  static const String georgia = 'Gelasio';
${styleLines.join('\n')}

  /// For a size the design system doesn't have (e.g. the OTP keypad digits, 25).
  static TextStyle custom({required double size, String family = montserrat, FontWeight weight = FontWeight.w400}) =>
      TextStyle(fontFamily: family, fontSize: size, fontWeight: weight);
}
`;

fs.writeFileSync(outDir + '/colors.dart', colors);
fs.writeFileSync(outDir + '/styles.dart', styles);
console.log('tokens', tokLines.filter(l => l.includes('static const')).length, '| primitives', primLines.filter(l => l.includes('static const')).length, '| text styles', styleLines.filter(l => l.includes('static const')).length);
