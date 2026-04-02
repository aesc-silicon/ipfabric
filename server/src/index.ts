// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: Apache-2.0

import { Hono } from 'hono'
import packages from './routes/packages'
import { insertPackage, getPackage } from './db/queries'

export type Bindings = {
    DB: D1Database
    BUCKET: R2Bucket
    PUBLISH_TOKEN: string
    PUBLIC_URL: string
}

const app = new Hono<{ Bindings: Bindings }>()

app.get('/health', (c) => c.json({ status: 'ok' }))


app.route('/packages', packages)

app.post('/publish', async (c) => {
    const auth = c.req.header('Authorization')
    if (!auth || auth !== `Bearer ${c.env.PUBLISH_TOKEN}`) {
        return c.json({ error: 'Unauthorized' }, 401)
    }

    let body: any
    try {
        body = await c.req.json()
    } catch {
        return c.json({ error: 'Invalid JSON body' }, 400)
    }

    const { vendor, library, name, version, pdk, sha256, download_url, macros } = body
    if (!vendor || !library || !name || !version || !pdk || !sha256 || !download_url || !macros) {
        return c.json({ error: 'Missing required fields' }, 400)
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

app.get('/download/*', async (c) => {
    const url = new URL(c.req.url)
    const key = url.pathname.slice('/download/'.length)
    const object = await c.env.BUCKET.get(key)
    if (!object) {
        return c.json({ error: 'Not found', key }, 404)
    }
    return new Response(object.body, {
        headers: {
            'Content-Type': 'application/gzip',
            'Content-Disposition': `attachment; filename="${key.split('/').pop()}"`,
            'x-sha256': object.customMetadata?.sha256 ?? '',
        },
    })
})

export default app
