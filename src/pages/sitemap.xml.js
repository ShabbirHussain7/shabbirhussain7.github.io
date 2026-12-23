import { site, papers } from '../data/site.js';

// <lastmod> uses the `updated` dates in site.js: Google only trusts it when it matches real changes.
export function GET() {
  const pages = [
    { path: '/', updated: site.updated, image: site.photo },
    ...papers.map((p) => ({ path: `/papers/${p.slug}/`, updated: p.updated })),
    { path: site.cvPdf, updated: site.updated },
  ];
  const urls = pages
    .map(({ path, updated, image }) => {
      const img = image ? `<image:image><image:loc>${site.url}${image}</image:loc></image:image>` : '';
      return `  <url><loc>${site.url}${path}</loc><lastmod>${updated}</lastmod>${img}</url>`;
    })
    .join('\n');
  const xml = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:image="http://www.google.com/schemas/sitemap-image/1.1">\n${urls}\n</urlset>\n`;
  return new Response(xml, { headers: { 'Content-Type': 'application/xml; charset=utf-8' } });
}
