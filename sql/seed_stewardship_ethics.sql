PRAGMA foreign_keys = ON;

.mode csv
.import --skip 1 data/domains.csv domains
.import --skip 1 data/articles.csv articles
.import --skip 1 data/concepts.csv concepts
.import --skip 1 data/frameworks.csv frameworks
.import --skip 1 data/sources.csv sources
