# Kinetic Place Acquisition Validation

## Acquisition

- Source: `https://github.com/kinetic-place/exercises-json`
- Pinned revision: `6719ea1b1659d907abec8a0c6cfd3149cc5c6ecc`
- Acquired: `2026-12-25T16:43:02Z`
- Scope: English source directory (`en/`) plus source license and documentation.
- Media assets: none acquired.
- Full provenance and SHA-256 checksums: [`manifest.json`](./manifest.json)

## Results

| Check | Result |
|---|---|
| JSON files parse | Pass |
| English exercise records | 908 |
| English guide records | 814 |
| Equipment records | 44 |
| Muscle-group records | 17 |
| Missing exercise IDs | 0 |
| Duplicate exercise IDs | 0 |
| Duplicate guide exercise IDs | 0 |
| Duplicate equipment IDs | 0 |
| Duplicate muscle-group IDs | 0 |
| Guides without matching exercise | 0 |
| Unknown equipment references | 0 |
| Unknown muscle-group references | 0 |
| Media files acquired | 0 |
| Exercises with YouTube metadata | 906 |

## Notes

- All raw source fields were retained without normalization or interpretation.
- The raw records contain YouTube and thumbnail URL metadata for some exercises. These URLs were
  retained as source fields, but no videos, thumbnails or other media were downloaded.
- The source README states that the exercise catalog is MIT licensed and acknowledges
  `wrkout/exercises.json` as the foundational list.
- Kinetic records remain exercise knowledge only. They are not workout observations, progression
  evidence or approved scientific rules.
- The four approved research papers remain temporary modelling references in the README and
  application credits; no paper is installed as runtime knowledge.
