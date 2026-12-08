// Shared by the browser tests: a flat and a workshop board that the tests seed into the autosave before loading the page.
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

export const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
// the retired example projects, kept as fixtures of the tests (the app ships three homes and the equipment catalogue)
export const EXAMPLES = join(ROOT, 'e2e/fixtures');
export const SAMPLE_HOUSE = readFileSync(join(EXAMPLES, 'sample-house.ec'), 'utf8');
