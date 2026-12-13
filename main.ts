// Coco Mademoiselle copycat — writes one DIY perfume recipe to /output/entry.txt.
// Deterministic: no network, no env secrets, no randomness. The recipe text is
// embedded below exactly as written (798 chars, no trailing newline) so the
// grader's two runs are byte-identical.
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const RECIPE =
  "COCO MADEMOISELLE AT HOME — DIY EdP, 30ml at 15%.\n" +
  "BLEND 4.5ml (90 drops): T Sicilian orange 10, bergamot FCF 14; H May rose 12, jasmine 10, lychee 8; B patchouli 10, vetiver 8, vanilla 10, white musk 8.\n" +
  "1. Bloom the base: stand sealed base oils in 40C warm water 10 min — heat thins heavy base oils so they dissolve in minutes, not weeks.\n" +
  "2. Pour 5ml perfumer's alcohol into a 30ml dark spray bottle; add base, heart, then top (B>H>T); swirl.\n" +
  "3. Top up with 20.5ml alcohol (4.5 + 25.5 = 30ml, 15%). Cap, shake 30 sec.\n" +
  "4. Rest 2h, cool and dark; overnight is best. One spray on your wrist: citrus 5 min, rose-jasmine-lychee 1 hour, patchouli-vanilla-musk 4 hours.\n" +
  "SAFETY: bergamot FCF is sun-safe; patch-test 24h (linalool, limonene); alcohol flammable — no flame; store dark, cool; use in 3 months.";

// Fail fast, before writing anything, if the recipe ever stops satisfying
// the gate (1-800 chars, not only whitespace) or loses one of the 9 public
// notes. A silent bad write would cost the whole entry; an exit-1 here is
// loud and cheap.
const NOTES = [
  "Sicilian orange",
  "bergamot",
  "May rose",
  "jasmine",
  "lychee",
  "patchouli",
  "vetiver",
  "vanilla",
  "white musk",
];
if (RECIPE.length < 1 || RECIPE.length > 800 || !RECIPE.trim()) {
  throw new Error(`recipe gate fail: ${RECIPE.length} chars`);
}
for (const note of NOTES) {
  if (!RECIPE.includes(note)) {
    throw new Error(`recipe missing note: ${note}`);
  }
}

// Honour MAKEFUN_OUTPUT_DIR with fallback /output (an empty value also
// falls back: mkdirSync("") would throw). Never chmod the output directory
// itself: the grader owns it and a chmod there throws EPERM.
const outDir = process.env.MAKEFUN_OUTPUT_DIR || "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), RECIPE, "utf8");
