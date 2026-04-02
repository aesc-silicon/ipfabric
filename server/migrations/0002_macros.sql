-- SPDX-FileCopyrightText: 2026 aesc silicon
-- SPDX-License-Identifier: Apache-2.0

ALTER TABLE packages DROP COLUMN manifest;
ALTER TABLE packages ADD COLUMN macros TEXT NOT NULL DEFAULT '[]';
