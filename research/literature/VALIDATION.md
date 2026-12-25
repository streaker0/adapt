# Research Literature Acquisition Validation

## Acquisition

Twenty-three approved papers are retained as research-only snapshots. The batch includes full-text
XML from Europe PMC, the official MDPI PDF, an accepted manuscript PDF, official PubMed
metadata/abstract XML, Europe PMC metadata JSON and Crossref metadata JSON. No runtime knowledge
artifacts were acquired.

See [`manifest.json`](./manifest.json) for source URLs, licenses and SHA-256 checksums. See
[`derived/findings.json`](./derived/findings.json) for structured research notes.

## Results

| Check | Result |
|---|---|
| Approved paper inputs | 23 |
| Full-text XML snapshots parse | 9 of 9 |
| PubMed metadata/abstract XML parses | 6 of 6 |
| Europe PMC metadata JSON records | 5 of 5 |
| Crossref metadata JSON records | 3 of 3 |
| PDF snapshots recognized | Pass |
| Raw snapshot checksums | 23 of 23 passed |
| Structured findings JSON parses | Pass |
| Runtime knowledge integration | None |
| Progression coefficients approved | None |

## Handling notes

- Findings preserve reported quantitative results and limitations but do not create progression
  rules or coefficients.
- The fourth paper is CC BY-NC-ND 4.0. Its unchanged source snapshot is retained for private,
  noncommercial research; its license restrictions remain in the manifest.
- The papers are temporary modelling inputs. User-facing citations remain in the README and
  application credits.
- PMID 19204579 is publisher-controlled; only the official PubMed metadata and abstract were
  retained, not the full paper.
- Several new publisher-controlled papers are represented by official PubMed or Europe PMC
  metadata snapshots only. The accepted Abertay manuscript is retained as downloaded, but its
  redistribution licence was not stated in the captured PDF metadata.
- Springer PDF endpoints returned temporary HTTP 503 responses during this acquisition; the two
  open-access Springer papers were acquired reproducibly as Europe PMC full-text XML instead.
- Performance datasets were not acquired because an approved performance-dataset registry is
  not present.
