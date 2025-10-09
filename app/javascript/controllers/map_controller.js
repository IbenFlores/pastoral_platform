import { Controller } from "@hotwired/stimulus"
import L from "leaflet"
import "leaflet/dist/leaflet.css" // Importar el CSS de Leaflet

export default class extends Controller {
  static values = { markers: Array }

  connect() {
    this.map = L.map(this.element).setView(, 13);

    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
    }).addTo(this.map);

    this.markersValue.forEach(markerData => {
      if (markerData.latitude && markerData.longitude) {
        const marker = L.marker().addTo(this.map);
        marker.bindPopup(`<b>${markerData.name}</b><br>${markerData.address}`);
      }
    });
  }
}