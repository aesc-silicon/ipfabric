// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: Apache-2.0

import { Hono } from 'hono'
import { Bindings } from '../index'
import { insertPackage, getPackage } from '../db/queries'

export interface PublishPayload {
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
    macros: object[]
}

const publish = new Hono<{ Bindings: Bindings }>()

publish.post('/', async (c) => {
    const auth = c.req.header('Authorization')
    if (!auth || auth !== `Bearer ${c.env.PUBLISH_TOKEN}`) {
        return c.json({ error: 'Unauthorized' }, 401)
    }

    let body: PublishPayload
    try {
        body = await c.req.json<PublishPayload>()
    } catch {
        return c.json({ error: 'Invalid JSON body' }, 400)
    }

    const { vendor, library, name, version, pdk, sha256, download_url, macros } = body
    if (!vendor || !library || !name || !version || !pdk || !sha256 || !download_url || !macros) {
        return c.json({ error: 'Missing required fields: vendor, library, name, version, pdk, sha256, download_url, macros' }, 400)
    }

    const existing = await getPackage(c.env.DB, vendor, library, name, version, pdk)
    if (existing) {
        return c.json({ error: `Package ${vendor}/${library}/${name}@${version}/${pdk} already exists` }, 409)
    }

    await insertPackage(c.env.DB, {
        vendor, library, name, version, pdk,
        description: body.description,
        license: body.license,
        maintainer: body.maintainer,
        sha256,
        download_url,
        macros: JSON.stringify(macros),
    })

    return c.json({ message: 'Published', download_url }, 201)
})

export default publish
