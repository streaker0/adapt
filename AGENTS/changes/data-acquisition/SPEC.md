# Data Acquisition Change Specification

## Status

Approved and completed on `change/002`.

## Scope

Acquire reproducible, English-only exercise knowledge from the approved Kinetic Place JSON
repository and retain the approved research literature as temporary inputs for progression-model
research. The acquired material is research data and exercise knowledge; it is not a production
progression engine or a workout-performance dataset.

## Included

- Use the official `kinetic-place/exercises-json` repository as the primary exercise source.
- Pin the acquisition to a documented release, tag or commit rather than an unpinned branch.
- Verify and retain the repository license and required MIT attribution notice.
- Acquire English exercise metadata, instructions and all other available source fields.
- Preserve the complete raw source records before any normalization or interpretation.
- Record source URL, repository, pinned revision, acquisition timestamp, license, attribution,
  file paths and checksums in a version-controlled manifest.
- Retain source provenance and upstream acknowledgements, including the relationship to
  Free Exercise DB where the source documents one.
- Use the 23 approved research papers as temporary progression-model research inputs, with
  their licensing and citations recorded in the README and application credits.
- Keep Kinetic exercise knowledge, scientific literature and workout-performance observations in
  separate data areas and records.

## Excluded

- Images, videos or other media assets.
- Free Exercise DB as a second primary source or an unapproved replacement source.
- Unapproved scientific literature or performance datasets.
- Any user or personal workout data.
- Schema-driven field removal, inferred exercise merging, alias resolution, or progression rules
  derived during acquisition.
- Production Swift integration, bundled runtime knowledge, progression-engine implementation,
  scientific conclusions, coefficients and model thresholds.

## Data handling rules

- English records only; preserve the source text exactly in raw records.
- Retain every available source field, including fields not yet needed by the model.
- Do not treat exercise metadata or instructions as workout observations or progression evidence.
- Treat each canonical Kinetic exercise as unique. Do not merge records based on presumed
  similarity.
- Keep raw source data immutable after acquisition. Any derived or normalized data must be
  generated separately and traceable to raw records.
- Do not download media. Media-related metadata may remain in raw records if it is part of the
  selected source files, but it is not acquired, processed or used by the application.
- Do not claim scientific support beyond what the approved papers actually report.

## Acceptance criteria

- **DA-01:** The exact official Kinetic Place repository and pinned revision are recorded.
- **DA-02:** The MIT license and attribution requirements are retained with the source manifest.
- **DA-03:** The acquisition contains English exercise records only.
- **DA-04:** All source fields and complete raw records are preserved without destructive
  normalization.
- **DA-05:** No image or video assets are acquired.
- **DA-06:** Every retained raw file has a reproducible checksum and provenance entry.
- **DA-07:** Kinetic exercise knowledge, temporary literature inputs and performance observations
  are stored separately.
- **DA-08:** The 23 approved papers are referenced in the README and application credits, and
  are not represented as permanent runtime knowledge fixtures.
- **DA-09:** Validation reports missing files, duplicate identifiers, malformed records and
  checksum mismatches without silently repairing or discarding source data.
- **DA-10:** Acquisition can be repeated from the pinned source revision and produce the same
  manifest/checksum result.

## Approval gate

No acquisition, download, extraction or transformation begins until this specification and its
implementation plan are approved. Approval of this change does not approve a progression model,
scientific coefficient, production schema or runtime integration.
