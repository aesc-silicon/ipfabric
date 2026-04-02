// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: Apache-2.0

export interface Package {
    id: number
    vendor: string
    library: string
    name: string
    version: string
    pdk: string
    description: string | null
    license: string | null
    maintainer: string | null
    sha256: string
    download_url: string
    macros: string
    created_at: string
}

export interface PackageInsert {
    vendor: string
    library: string
    name: string
    version: string
    pdk: string
    description?: string
    license?: string
    maintainer?: string
    sha256: string
    download_url: string
    macros: string
}

export interface ListFilters {
    pdk?: string
    library?: string
    name?: string
    vendor?: string
    filter?: string  // comma-separated segments, each matched against library OR name
}

export async function listPackages(db: D1Database, filters: ListFilters = {}): Promise<Package[]> {
    const conditions: string[] = []
    const values: string[] = []

    if (filters.pdk)     { conditions.push('pdk = ?');     values.push(filters.pdk) }
    if (filters.vendor)  { conditions.push('vendor = ?');  values.push(filters.vendor) }
    if (filters.library) { conditions.push('library = ?'); values.push(filters.library) }
    if (filters.name)    { conditions.push('name = ?');    values.push(filters.name) }

    if (filters.filter) {
        for (const seg of filters.filter.split(',')) {
            const s = seg.trim()
            if (s) {
                conditions.push('(library LIKE ? OR name LIKE ?)')
                values.push(`%${s}%`, `%${s}%`)
            }
        }
    }

    const where = conditions.length ? `WHERE ${conditions.join(' AND ')}` : ''
    const result = await db
        .prepare(`SELECT * FROM packages ${where} ORDER BY vendor, library, name, version, pdk`)
        .bind(...values)
        .all<Package>()

    return result.results
}

export async function getPackageVersions(
    db: D1Database,
    vendor: string,
    library: string,
    name: string
): Promise<Package[]> {
    const result = await db
        .prepare('SELECT * FROM packages WHERE vendor = ? AND library = ? AND name = ? ORDER BY version DESC, pdk')
        .bind(vendor, library, name)
        .all<Package>()

    return result.results
}

export async function getPackage(
    db: D1Database,
    vendor: string,
    library: string,
    name: string,
    version: string,
    pdk: string
): Promise<Package | null> {
    return await db
        .prepare('SELECT * FROM packages WHERE vendor = ? AND library = ? AND name = ? AND version = ? AND pdk = ?')
        .bind(vendor, library, name, version, pdk)
        .first<Package>()
}

export async function insertPackage(db: D1Database, pkg: PackageInsert): Promise<void> {
    await db
        .prepare(`
            INSERT INTO packages (vendor, library, name, version, pdk, description, license, maintainer, sha256, download_url, macros)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `)
        .bind(
            pkg.vendor, pkg.library, pkg.name, pkg.version, pkg.pdk,
            pkg.description ?? null, pkg.license ?? null, pkg.maintainer ?? null,
            pkg.sha256, pkg.download_url, pkg.macros
        )
        .run()
}
