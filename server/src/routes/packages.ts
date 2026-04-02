// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: Apache-2.0

import { Hono } from 'hono'
import { Bindings } from '../index'
import { listPackages, getPackageVersions, getPackage } from '../db/queries'

const packages = new Hono<{ Bindings: Bindings }>()

packages.get('/', async (c) => {
    const { pdk, library, name, vendor, filter } = c.req.query()
    const results = await listPackages(c.env.DB, { pdk, library, name, vendor, filter })
    return c.json(results)
})

packages.get('/:vendor/:library/:name', async (c) => {
    const { vendor, library, name } = c.req.param()
    const results = await getPackageVersions(c.env.DB, vendor, library, name)
    if (results.length === 0) {
        return c.json({ error: 'Package not found' }, 404)
    }
    return c.json(results)
})

packages.get('/:vendor/:library/:name/:version/:pdk', async (c) => {
    const { vendor, library, name, version, pdk } = c.req.param()
    const pkg = await getPackage(c.env.DB, vendor, library, name, version, pdk)
    if (!pkg) {
        return c.json({ error: 'Package not found' }, 404)
    }
    return c.json(pkg)
})

export default packages
