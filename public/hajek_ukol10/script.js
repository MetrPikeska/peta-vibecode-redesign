'use strict';

const list = document.getElementById('airport-list');
const search = document.getElementById('search');
const clearSearch = document.getElementById('clear-search');
const errorBox = document.getElementById('map-error');
const format = new Intl.NumberFormat('cs-CZ', { maximumFractionDigits: 2 });
const radius = value => Math.sqrt(value) * 1.92;
let airports = [];
let selected = null;
let defaultBounds;
let map;

function showError(message) {
  errorBox.hidden = false;
  errorBox.textContent = message;
  list.replaceChildren();
  const note = document.createElement('p');
  note.className = 'message';
  note.textContent = message;
  list.append(note);
}
function escapeHtml(value) {
  return String(value).replace(/[&<>"']/g, char => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[char]);
}
function normalize(value) { return value.normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase(); }
function place(airport) { return [airport.city, airport.country || 'stát neuveden'].join(', '); }
function updateList() {
  const query = normalize(search.value.trim());
  const filtered = airports.filter(a => normalize([a.name, a.city, a.country].join(' ')).includes(query));
  clearSearch.hidden = !search.value;
  document.getElementById('result-count').textContent = `${filtered.length} / ${airports.length}`;
  list.replaceChildren();
  if (!filtered.length) {
    const note = document.createElement('p'); note.className = 'message'; note.textContent = 'Žádné letiště neodpovídá hledání.'; list.append(note); return;
  }
  filtered.forEach(a => {
    const button = document.createElement('button');
    button.type = 'button'; button.className = `airport-row${selected === a ? ' active' : ''}`;
    button.innerHTML = `<span class="rank">${a.rank}</span><span><span class="airport-name">${escapeHtml(a.name)}</span><span class="airport-place">${escapeHtml(place(a))}</span></span><span class="passengers">${format.format(a.passengers)}<small>mil. cestujících</small></span>`;
    button.addEventListener('click', () => {
      selectAirport(a);
      map.flyTo([a.lat, a.lng], Math.max(map.getZoom(), 6), { duration: 1 });
      map.once('moveend', () => { if (selected === a) a.marker.openPopup(); });
    });
    list.append(button);
  });
}
function selectAirport(airport) {
  if (selected && selected.marker.getElement()) selected.marker.getElement().classList.remove('selected');
  selected = airport;
  if (airport && airport.marker.getElement()) airport.marker.getElement().classList.add('selected');
  updateList();
}
function createMap() {
  map = L.map('map', { zoomControl: false, worldCopyJump: true, maxZoom: 19 }).setView([25, 10], 2);
  map.attributionControl.addAttribution('<a href="https://openfreemap.org/">OpenFreeMap</a> | &copy; <a href="https://openmaptiles.org/">OpenMapTiles</a> | &copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap contributors</a>');
  if (typeof maplibregl !== 'undefined' && L.maplibreGL) {
    try {
      const basemap = L.maplibreGL({ style: 'basemap-style.json', interactive: false, attributionControl: false }).addTo(map);
      basemap.getMaplibreMap().on('error', event => {
        errorBox.hidden = false;
        errorBox.textContent = 'Podklad OpenFreeMap se nepodařilo plně načíst. Zkontrolujte připojení k internetu a dostupnost služby.';
        console.error('OpenFreeMap:', event.error);
      });
    } catch (error) {
      errorBox.hidden = false;
      errorBox.textContent = 'Podkladovou mapu se nepodařilo inicializovat. Zkontrolujte připojení a podporu WebGL.';
      console.error(error);
    }
  } else {
    errorBox.hidden = false;
    errorBox.textContent = 'Nepodařilo se načíst knihovnu podkladové mapy. Zkontrolujte připojení k internetu.';
  }
  L.control.zoom({ position: 'topleft', zoomInTitle: 'Přiblížit', zoomOutTitle: 'Oddálit' }).addTo(map);
  const home = L.control({ position: 'topleft' });
  home.onAdd = () => {
    const container = L.DomUtil.create('div', 'leaflet-bar home-control');
    const button = L.DomUtil.create('a', '', container); button.href = '#'; button.title = 'Výchozí zobrazení'; button.setAttribute('aria-label', 'Výchozí zobrazení'); button.innerHTML = '&#8962;';
    L.DomEvent.disableClickPropagation(container);
    L.DomEvent.on(button, 'click', event => { L.DomEvent.preventDefault(event); map.closePopup(); selectAirport(null); if (defaultBounds) map.fitBounds(defaultBounds, { padding: [38, 38], maxZoom: 4 }); });
    return container;
  };
  home.addTo(map);
  L.control.scale({ imperial: false, metric: true, position: 'bottomleft' }).addTo(map);
  const legend = L.control({ position: 'bottomright' });
  legend.onAdd = () => {
    const div = L.DomUtil.create('div', 'legend');
    div.innerHTML = '<div class="legend-title">POČET CESTUJÍCÍCH</div><p class="legend-desc">Plocha kruhu vyjadřuje počet cestujících v milionech.</p>' + [40, 60, 80, 100].map(value => `<div class="legend-row"><span class="legend-circle" style="width:${2 * radius(value)}px;height:${2 * radius(value)}px"></span><span>${value} mil.</span></div>`).join('') + '<p class="legend-note">Číslo v kruhu označuje pořadí letiště v žebříčku.</p>';
    L.DomEvent.disableClickPropagation(div); return div;
  };
  legend.addTo(map);
}
function loadAirports(rows) {
  airports = rows.map(row => ({ rank: Number(row.Rank), name: (row.Name || '').trim(), lng: Number(row.Long), lat: Number(row.Lat), city: (row.City || '').trim(), country: (row.Country || '').trim() || (Number(row.Rank) === 15 && (row.Name || '').trim() === 'Singapore Changi Airport' ? 'Singapore' : ''), passengers: Number(row.Total_Passengers_millions) }));
  if (!airports.length || airports.some(a => !a.rank || !a.name || !Number.isFinite(a.lat) || Math.abs(a.lat) > 90 || !Number.isFinite(a.lng) || Math.abs(a.lng) > 180 || !Number.isFinite(a.passengers) || a.passengers <= 0)) throw new Error('Soubor obsahuje neplatné nebo chybějící údaje.');
  airports.sort ( (a, b) => a.rank - b.rank );
  document.getElementById('stat-airports').textContent = format.format(airports.length);
  document.getElementById('stat-passengers').textContent = format.format(airports.reduce((sum, a) => sum + a.passengers, 0));
  document.getElementById('stat-countries').textContent = format.format(new Set(airports.map(a => a.country).filter(Boolean)).size);
  // Větší kruhy se vkládají první; menší jsou při překryvu nad nimi.
  [...airports].sort((a, b) => b.passengers - a.passengers).forEach((a, index) => {
    const diameter = radius(a.passengers) * 2;
    a.marker = L.marker([a.lat, a.lng], { zIndexOffset: index * 1000, title: `${a.rank}. ${a.name}`, icon: L.divIcon({ className: 'airport-marker', html: `<span class="airport-symbol">${a.rank}</span>`, iconSize: [diameter, diameter], iconAnchor: [diameter / 2, diameter / 2], popupAnchor: [0, -diameter / 2] }) }).addTo(map);
    a.marker.bindPopup(`<div class="popup-title">${escapeHtml(a.name)}</div><div class="popup-detail"><b>Pořadí:</b> ${a.rank}. na světě<br><b>Město:</b> ${escapeHtml(a.city)}<br><b>Stát:</b> ${escapeHtml(a.country || 'neuveden')}<br><b>Cestující:</b> ${format.format(a.passengers)} mil.</div>`);
    a.marker.on('click', () => selectAirport(a));
  });
  defaultBounds = L.latLngBounds(airports.map(a => [a.lat, a.lng]));
  map.fitBounds(defaultBounds, { padding: [38, 38], maxZoom: 4 });
  updateList();
}

const dialog = document.getElementById('about-dialog');
document.getElementById('about-open').addEventListener('click', () => dialog.showModal());
document.getElementById('about-close').addEventListener('click', () => dialog.close());
search.addEventListener('input', updateList);
clearSearch.addEventListener('click', () => { search.value = ''; updateList(); search.focus(); });
if (typeof L === 'undefined' || typeof Papa === 'undefined') {
  showError('Nepodařilo se načíst mapovou knihovnu. Zkontrolujte připojení k internetu.');
} else {
  createMap();
  fetch('locations.csv').then(response => { if (!response.ok) throw new Error('Soubor locations.csv není dostupný.'); return response.text(); }).then(text => {
    const parsed = Papa.parse(text, { header: true, delimiter: ';', skipEmptyLines: 'greedy' });
    if (parsed.errors.length) throw new Error('Soubor CSV se nepodařilo správně načíst.');
    loadAirports(parsed.data);
  }).catch(error => showError(`Data se nepodařilo načíst: ${error.message} Spusťte aplikaci na HTTP serveru.`));
}
