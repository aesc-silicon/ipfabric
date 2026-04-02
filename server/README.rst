.. SPDX-FileCopyrightText: 2026 aesc silicon
.. SPDX-License-Identifier: Apache-2.0

server
======

Cloudflare Workers registry server for ipforge. Provides a REST API backed
by Cloudflare D1 (SQLite) for package metadata and Cloudflare R2 for tarball
storage.

Stack
-----

- **Workers** — serverless request handling (Hono framework, TypeScript)
- **D1** — SQLite database for package metadata
- **R2** — S3-compatible object storage for package tarballs

Prerequisites
-------------

- `Node.js <https://nodejs.org>`_ 18 or later
- A Cloudflare account with Workers, D1, and R2 enabled
- ``wrangler`` CLI (installed via ``npm install`` below)

Setup
-----

1. Install dependencies::

       cd server/
       npm install

2. Create the D1 database::

       npx wrangler d1 create ipforge-registry

   Copy the ``database_id`` from the output into ``wrangler.toml``::

       [[d1_databases]]
       binding = "DB"
       database_name = "ipforge-registry"
       database_id = "<paste-id-here>"

3. Create the R2 bucket::

       npx wrangler r2 bucket create ipforge-packages

   The bucket binding is already configured in ``wrangler.toml``::

       [[r2_buckets]]
       binding = "BUCKET"
       bucket_name = "ipforge-packages"

4. Apply database migrations::

       npx wrangler d1 migrations apply ipforge-registry --remote

5. Set the publish token (used to authenticate ``ipfab publish``)::

       npx wrangler secret put PUBLISH_TOKEN

   Enter a strong random secret. Pass the same value as ``PUBLISH_TOKEN``
   when running ``ipfab publish``.

6. Deploy the Worker::

       npm run deploy

The Worker is now live at ``https://ipforge-registry.aesc-silicon.io``.

wrangler.toml
-------------

::

    name = "ipforge-registry"
    main = "src/index.ts"
    compatibility_date = "2025-01-01"

    [[d1_databases]]
    binding = "DB"
    database_name = "ipforge-registry"
    database_id = "<database-id>"

    [[r2_buckets]]
    binding = "BUCKET"
    bucket_name = "ipforge-packages"

    [vars]
    PUBLIC_URL = "ipforge-registry.aesc-silicon.io"

    # Set via: wrangler secret put PUBLISH_TOKEN

API
---

``GET /health``
    Returns ``{"status":"ok"}``.

``GET /packages``
    Lists all packages. Supports query parameters:

    - ``pdk`` — filter by PDK (e.g. ``ihp-sg13g2``)
    - ``filter`` — comma-separated path segments (e.g. ``digital,io``)

``GET /packages/<vendor>/<library>/<name>``
    Lists all versions of a package.

``GET /packages/<vendor>/<library>/<name>/<version>/<pdk>``
    Returns metadata for a specific release.

``GET /download/<key>``
    Streams the tarball from R2.

``POST /publish``
    Registers a new package release. Requires ``Authorization: Bearer <token>``
    header. Body is JSON with fields: ``vendor``, ``library``, ``name``,
    ``version``, ``pdk``, ``description``, ``sha256``, ``download_url``,
    ``macros``.

Local Development
-----------------

Run the Worker locally against the remote D1 database::

    npx wrangler dev --remote

Or fully locally (uses a local D1 replica)::

    npx wrangler dev

Apply migrations to the local database::

    npx wrangler d1 migrations apply ipforge-registry

R2 Access for ipfab publish
----------------------------

``ipfab publish`` uploads tarballs directly to R2 via the S3 API. Create an
R2 API token in the Cloudflare dashboard (``R2 > Manage API tokens``) with
``Object Read & Write`` permission for the bucket, then set::

    export R2_ENDPOINT=https://<account-id>.r2.cloudflarestorage.com
    export R2_ACCESS_KEY_ID=<token-key-id>
    export R2_SECRET_ACCESS_KEY=<token-secret>
    export R2_BUCKET=ipforge-packages
