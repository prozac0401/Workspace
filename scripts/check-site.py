"""Validate public-only output, search, sitemap and local links."""
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit
import json
import argparse
import subprocess
import yaml
import re
import sys
import xml.etree.ElementTree as ET

# Keep this explicit: a new page requires a publication-scope review.
public_routes = {
    'calendar/',
    '', 'getting-started/', 'quick-reference/', 'principles/', 'education-operations/',
    'policies/workspace/', 'policies/kits/', 'policies/files-email/',
    'policies/archive-security/', 'policies/decisions/', 'policies/folder-workflow/',
    'policies/work-efficiency/',
    'tools/folderstate/',
    'tools/excel-list-compare/',
    'tools/bookmark/',
    'tools/excel-selection-export/', 'tools/file-list-to-excel/',
    'tools/visible-cells-paste/',
    'tools/image-copy-save/guide/',
    'tools/download-version-manager/',
    'tools/office-automation/',
}
public_redirects = {
    'tools/folderstate/installation/': '../#installation',
    'tools/folderstate/troubleshooting/': '../#troubleshooting',
}
public_assets = {
    'assets/calendar/boot.js', 'assets/calendar/app.mjs',
    'assets/calendar/calendar.css', 'assets/calendar/date-core.mjs',
    'assets/calendar/calendar-model.mjs', 'assets/calendar/holiday-client.mjs',
    'assets/calendar/formatting.mjs',
    'assets/calendar/lunar-calendar.mjs', 'assets/calendar/lunar-data.mjs',
    'assets/calendar/contract.mjs', 'assets/calendar/preview-renderer.mjs',
    'assets/calendar/xlsx-exporter.mjs', 'assets/calendar/zip.mjs',
    'assets/calendar/data/calendar.json',
    'assets/workspace-sans.woff2', 'assets/OFL.txt',
    'assets/brand.svg', 'assets/workspace.svg', 'assets/tools.svg', 'assets/directory.js',
    'assets/extra.css', 'assets/practice.js', 'assets/folderstate.png',
    'assets/screens/bookmark-assets.png',
    'assets/screens/bookmark-selection.png',
    'assets/screens/compare-assets.png',
    'assets/screens/downloads-assets.png',
    'assets/screens/export-assets.png',
    'assets/screens/files-assets.png',
    'assets/screens/folders-assets.png',
    'assets/screens/image-assets.png',
    'assets/screens/office-assets.png',
    'assets/screens/january-preview.png',
    'assets/screens/office-fields.png',
    'assets/screens/paste-assets.png',
}

arguments = argparse.ArgumentParser()
arguments.add_argument('site', nargs='?', default='site')
arguments.add_argument('--site-url')
arguments.add_argument('--production', action='store_true')
options = arguments.parse_args()
site = Path(options.site).resolve()
docs = Path(__file__).resolve().parent.parent / 'docs'
config = yaml.load((docs.parent / 'mkdocs.yml').read_text(encoding='utf-8'), Loader=yaml.BaseLoader)
site_url = urlsplit(options.site_url or config['site_url'])
base_path = site_url.path.rstrip('/') + '/'
class Links(HTMLParser):
    def __init__(self):
        super().__init__(); self.links = []; self.ids = set()
        self.canonical = None; self.refresh = None; self.noindex = False
    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if attrs.get('id'): self.ids.add(attrs['id'])
        if tag == 'link' and attrs.get('rel') == 'canonical':
            self.canonical = attrs.get('href')
        if tag == 'meta' and attrs.get('http-equiv', '').lower() == 'refresh':
            self.refresh = attrs.get('content')
        if tag == 'meta' and attrs.get('name') == 'robots':
            self.noindex = attrs.get('content') == 'noindex'
        for key in ('href', 'src'):
            if attrs.get(key): self.links.append(attrs[key])
        if attrs.get('srcset'):
            self.links.extend(candidate.strip().split()[0]
                              for candidate in attrs['srcset'].split(',') if candidate.strip())

errors = []
pages = list(site.rglob('*.html'))
if not pages: raise SystemExit('No generated pages.')
expected_pages = {route + 'index.html' for route in public_routes | public_redirects.keys()} | {'404.html'}
actual_pages = {page.relative_to(site).as_posix() for page in pages}
for unexpected in sorted(actual_pages - expected_pages):
    errors.append(f'Non-public HTML was generated: {unexpected}')
for missing in sorted(expected_pages - actual_pages):
    errors.append(f'Missing public page: {missing}')

# MkDocs also copies non-Markdown files. Navigation checks alone miss these.
for source in docs.rglob('*'):
    if not source.is_file(): continue
    relative = source.relative_to(docs).as_posix()
    if relative not in public_assets and (site / relative).is_file():
        errors.append(f'Non-public source asset was copied: {relative}')
for asset in sorted(public_assets):
    if not (site / asset).is_file(): errors.append(f'Missing public asset: {asset}')

for route, destination in public_redirects.items():
    redirect = site / route / 'index.html'
    if not redirect.is_file(): continue
    parser = Links(); parser.feed(redirect.read_text(encoding='utf-8'))
    if (parser.canonical != destination or parser.refresh != f'0; url={destination}'
            or not parser.noindex or destination not in parser.links):
        errors.append(f'Invalid legacy redirect: {route}')
    target = urlsplit(destination)
    target_file = redirect.parent / target.path / 'index.html'
    if not target_file.is_file():
        errors.append(f'Missing redirect destination: {route} -> {destination}')
    else:
        target_parser = Links(); target_parser.feed(target_file.read_text(encoding='utf-8'))
        if target.fragment not in target_parser.ids:
            errors.append(f'Missing redirect section: {route} -> {destination}')

def route_from_url(url):
    parsed = urlsplit(url)
    if parsed.netloc and parsed.netloc != site_url.netloc: return None
    route = unquote(parsed.path)
    if route.startswith(base_path): route = route[len(base_path):]
    elif route.startswith('/'): return None
    if route.endswith('index.html'): route = route[:-len('index.html')]
    return route

search_file = site / 'search/search_index.json'
if not search_file.is_file():
    errors.append('Missing search index')
else:
    search_routes = set()
    for entry in json.loads(search_file.read_text(encoding='utf-8'))['docs']:
        route = route_from_url(entry['location'])
        search_routes.add(route)
        if route == 'tools/visible-cells-paste/':
            text = entry.get('title', '') + ' ' + entry.get('text', '')
            if re.search(r'평가판|시험|테스트|미검증|검증\s*(?:상태|결과)|\b(?:PASS|FAIL|BLOCKED)\b|NOT RUN', text, re.IGNORECASE):
                errors.append('VisibleCellsPaste public guide contains development status or test results')
        if route not in public_routes:
            errors.append(f'Non-public search entry: {entry["location"]}')
    for route in sorted(public_routes - search_routes):
        errors.append(f'Public page absent from search: {route or "/"}')

sitemap_file = site / 'sitemap.xml'
if not sitemap_file.is_file():
    errors.append('Missing sitemap')
else:
    sitemap_routes = {
        route_from_url(element.text or '')
        for element in ET.parse(sitemap_file).iter('{http://www.sitemaps.org/schemas/sitemap/0.9}loc')
    }
    if sitemap_routes != public_routes:
        errors.append('Sitemap does not match the public page list')

# Resolve fragments on both the current page and linked pages, including
# old bookmarks whose anchors are retained outside the table of contents.
parsed_pages = {}
for page in pages:
    parser = Links()
    parser.feed(page.read_text(encoding='utf-8'))
    parsed_pages[page.resolve()] = parser

for page, parser in parsed_pages.items():
    for link in parser.links:
        parsed = urlsplit(link)
        if parsed.scheme or parsed.netloc:
            continue
        urlpath = unquote(parsed.path)
        if not urlpath:
            target = page
        elif urlpath.startswith(base_path):
            target = site / urlpath[len(base_path):]
        elif urlpath.startswith('/'):
            target = site / urlpath.lstrip('/')
        else:
            target = page.parent / urlpath
        if target.is_dir():
            target = target / 'index.html'
        target = target.resolve()
        if not target.is_relative_to(site) or not target.is_file():
            errors.append(f'{page.relative_to(site)} -> {link}')
        elif (parsed.fragment and target in parsed_pages
              and unquote(parsed.fragment) not in parsed_pages[target].ids):
            errors.append(f'Missing section: {page.relative_to(site)} -> {link}')
calendar_json = site / 'assets/calendar/data/calendar.json'
if calendar_json.is_file():
    result = subprocess.run(['node', str(docs.parent / 'tools/calendar/validate-file.mjs'),
                             str(calendar_json), *(['--production'] if options.production else [])],
                            capture_output=True, text=True)
    if result.returncode:
        errors.append('Calendar JSON does not satisfy the reviewed public contract')
if errors: raise SystemExit('\n'.join(errors))
print(f'PASS {len(public_routes)} public pages + {len(public_redirects)} legacy redirects + 404; '
      'search and sitemap contain only public routes; '
      'non-public source assets excluded; local routes, sections and assets resolve.')
