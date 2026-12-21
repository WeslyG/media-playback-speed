import { readFileSync } from 'node:fs';

const manifest = JSON.parse(readFileSync(new URL('../extension/manifest.json', import.meta.url), 'utf8'));
manifest.background = { scripts: ['content_main.js', manifest.background.service_worker] };
manifest.browser_specific_settings = {
    gecko: {
        id: 'media-playback-speed@weslyg.github.io',
        strict_min_version: '142.0',
        data_collection_permissions: { required: ['none'] }
    }
};

console.log(JSON.stringify(manifest, null, 2));
