# Architecture (provisional)

The repository separates the following concerns. These are boundaries for planning, not a commitment to a particular language, framework, database, or modelling package.

1. **Data ingestion and catalogue** — source registration, metadata, validation, and provenance.
2. **Geospatial foundation** — CRS-aware terrain, drainage, raster / vector processing, and spatial indexing.
3. **Hydrological analysis** — rainfall / catchment inputs, runoff and flow-related methods.
4. **Flood modelling** — scenario configuration, model execution, output normalisation, and validation.
5. **Backend / orchestration** — secure access, job management, persistence, and API contracts.
6. **Frontend / visualisation** — maps, scenario comparison, layers, time-aware results, and clear communication of uncertainty.

## Architectural requirements

- Preserve units, CRS, vertical datum, temporal references, source identifiers, and processing lineage end to end.
- Keep heavy geospatial / model processing out of the browser unless explicitly justified.
- Make processing jobs reproducible from versioned inputs and parameter manifests.
- Separate observed data from modelled or synthetic outputs in storage and UI.
- Define access controls before connecting private datasets or external services.

## Decisions still open

Study area, deployment model, database, API framework, frontend stack, raster / vector formats, hydrology and hydraulic model choices, compute strategy, authentication, and integration services must be approved through the project brief and recorded as ADRs.
