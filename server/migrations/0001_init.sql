-- SPDX-FileCopyrightText: 2026 aesc silicon
-- SPDX-License-Identifier: Apache-2.0

CREATE TABLE packages (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    vendor      TEXT NOT NULL,
    library     TEXT NOT NULL,
    name        TEXT NOT NULL,
    version     TEXT NOT NULL,
    pdk         TEXT NOT NULL,
    description TEXT,
    license     TEXT,
    maintainer  TEXT,
    sha256      TEXT NOT NULL,
    download_url TEXT NOT NULL,
    manifest    TEXT NOT NULL,
    created_at  TEXT NOT NULL DEFAULT (datetime('now')),
    UNIQUE(vendor, library, name, version, pdk)
);

CREATE INDEX idx_packages_identity ON packages(vendor, library, name);
CREATE INDEX idx_packages_pdk ON packages(pdk);
