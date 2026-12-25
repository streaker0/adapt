# Data Acquisition Implementation Plan

## Status

Completed on `change/002`.

## Preconditions

- Confirm approval of `AGENTS/changes/data-acquisition/SPEC.md` and this plan.
- Confirm the official Kinetic Place repository and the exact revision to acquire.
- Confirm the 23 approved papers and their licensing/access records remain the intended
  temporary research inputs.
- Do not acquire performance datasets until an approved performance dataset registry is available.

## Tasks

1. **Prepare the acquisition layout**
   - Establish separate raw, manifest, derived and literature research locations.
   - Keep the layout outside production Swift sources and runtime bundled knowledge until a later
     approved change.

2. **Pin and verify the exercise source**
   - Record the official Kinetic Place repository URL and selected tag, release or commit.
   - Capture the MIT license text, copyright notice and attribution requirements.
   - Confirm that the selected source revision is English-only for this acquisition.

3. **Acquire the raw exercise source**
   - Copy only the selected source data files at the pinned revision.
   - Exclude images, videos and other media assets.
   - Preserve all source fields and the original raw file structure.

4. **Create provenance and integrity records**
   - Generate a manifest containing source identity, revision, timestamps, paths, licenses and
     checksums.
   - Record any upstream Free Exercise DB acknowledgement present in the source documentation.
   - Ensure raw files are reproducible and unchanged after capture.

5. **Record temporary literature inputs**
   - Maintain the 23 approved paper references and licensing notes as research inputs.
   - Keep user-facing citations in the README and application credits.
   - Do not promote the papers into permanent runtime knowledge artifacts.

6. **Validate the acquisition**
   - Check English-only scope, raw-field preservation, duplicate identifiers, malformed records,
     missing files, media exclusion and checksum consistency.
   - Produce a validation report that distinguishes source defects from acquisition errors.

7. **Review and hand off**
   - Review the manifest, raw snapshot and validation results.
   - Report outstanding licensing, provenance, completeness or reproducibility issues.
   - Stop before schema normalization, exercise mapping, modelling or app integration; those
     require separate approved work.

## Verification

- Manifest checksums reproduce on a second validation run.
- Raw source files match the pinned Kinetic revision.
- No media files are present in the acquisition output.
- All retained fields remain available in the raw records.
- English-only and duplicate/malformed-record checks pass or are documented as source issues.
- Literature citations remain present in the README and application credits.
- No Swift build or app test run is required for this research-data-only phase unless the
  acquisition changes application code.

## Progress

- Completed: acquisition layout under `research/data/kinetic-place/`.
- Completed: source pinning and MIT license capture at revision
  `6719ea1b1659d907abec8a0c6cfd3149cc5c6ecc`.
- Completed: English raw exercise acquisition with media excluded.
- Completed: provenance and SHA-256 checksum manifest.
- Completed: temporary literature references retained in the README and application credits;
  approved paper snapshots and structured findings are retained under `research/literature/`;
  no literature was installed as runtime knowledge.
- Completed: JSON, identifier, reference-integrity, media-exclusion and checksum validation.
- Completed: validation report and handoff notes in `research/data/kinetic-place/VALIDATION.md`.
- Completed: six original plus 17 newly requested approved paper inputs, licensing/access
  metadata, SHA-256 manifest and structured findings with quantitative results and limitations.
- Completed: literature XML/PDF parsing and checksum validation in
  `research/literature/VALIDATION.md`.
