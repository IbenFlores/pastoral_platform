// app/javascript/controllers/calendar_controller.js

import { Controller } from "@hotwired/stimulus"
import { Calendar } from '@fullcalendar/core'
import dayGridPlugin from '@fullcalendar/daygrid'
import timeGridPlugin from '@fullcalendar/timegrid'
import listPlugin from '@fullcalendar/list'

// Conecta al data-controller="calendar"
export default class extends Controller {
  // Define los "targets" y "values" que vienen del HTML
  static targets = ["container"]
  static values = { eventsUrl: String }

  connect() {
    // Cuando el controlador se conecta al HTML, ejecuta este código
    let calendar = new Calendar(this.containerTarget, {
      plugins: [dayGridPlugin, timeGridPlugin, listPlugin],
      initialView: 'dayGridMonth',
      headerToolbar: {
        left: 'prev,next today',
        center: 'title',
        right: 'dayGridMonth,timeGridWeek,listWeek'
      },
      // Usa la URL que le pasamos desde la vista para obtener los eventos
      events: this.eventsUrlValue
    });
    calendar.render();
  }
}