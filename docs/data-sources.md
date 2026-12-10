# Data sources and provenance

No authoritative dataset is preselected in this scaffold. The team must identify the official custodian for each required variable and confirm access, date, licence, resolution, CRS, and intended use before processing.

For each input, record at least:

| Data category | Metadata to capture |
|---|---|
| Elevation / terrain | DEM source, vertical datum, resolution, void handling, acquisition date |
| Hydrography / drainage | Network source, scale, topology, update date |
| Rainfall | Gauge / gridded provider, temporal interval, units, missing values |
| River flow / stage | Station, units, rating / quality notes, timestamp convention |
| Land cover / roughness | Classification, year, resolution, parameter derivation |
| Buildings / roads / assets | Custodian, date, positional accuracy, sensitivity / access terms |
| Historical flood evidence | Event date, source, observation type, confidence, validation suitability |

Use `data/manifests/dataset-template.yml` for every dataset. Do not treat search-engine discovery as evidence of authority or a licence to redistribute.
