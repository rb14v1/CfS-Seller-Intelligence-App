(function () {
  function all(sel, ctx) { return Array.prototype.slice.call((ctx || document).querySelectorAll(sel)); }

  function meetingsScope() { return document.getElementById('meetings') || document; }

  function refreshMeeting(sc) {
    var sel = sc.querySelector('[data-meeting-select]');
    if (!sel) return;
    var id = sel.value;
    var status = sc.querySelector('[data-meeting-status]');
    all('[data-brief]', sc).forEach(function (b) {
      var on = b.getAttribute('data-brief') === id;
      b.hidden = !on;
      if (!on) return;
      var prepared = b.getAttribute('data-prepared') === '1';
      var empty = b.querySelector('.brief-empty');
      var content = b.querySelector('.brief-content');
      if (empty) empty.hidden = prepared;
      if (content) content.hidden = !prepared;
      if (status) { status.textContent = b.getAttribute('data-label'); status.className = 'pill ' + b.getAttribute('data-pill'); }
    });
  }

  function selectMeeting(id) {
    var sc = meetingsScope();
    var sel = sc.querySelector('[data-meeting-select]');
    if (sel) sel.value = id;
    refreshMeeting(sc);
  }
  function applyFilters(scope) {
    var controls = all('[data-filter]', scope);
    var vals = {};
    controls.forEach(function (c) { vals[c.getAttribute('data-filter')] = c.getAttribute('data-filter') === 'q' ? c.value.toLowerCase() : c.value; });
    var rows = all('tbody tr[data-stage]', scope);
    rows.forEach(function (r) {
      var ok = true;
      Object.keys(vals).forEach(function (k) {
        var v = vals[k];
        if (!v || v === 'all') return;
        if (k === 'q') { if (r.textContent.toLowerCase().indexOf(v) === -1) ok = false; }
        else if (k === 'owner') {
          if (v === 'mine' && r.getAttribute('data-owner') !== 'Test Seller 01') ok = false;
          if (v === 'team' && r.getAttribute('data-team') !== 'yes') ok = false;
        }
        else if (r.getAttribute('data-' + k) !== v) ok = false;
      });
      r.hidden = !ok;
    });
    var count = scope.querySelector('[data-count]');
    if (count) {
      var shown = rows.filter(function (r) { return !r.hidden; }).length;
      count.textContent = shown + ' of ' + rows.length + ' opportunities';
    }
  }

  document.addEventListener('click', function (e) {
    var t = e.target;
    var menu = t.closest('[data-menu]');
    if (menu) {
      var pop = menu.querySelector('.pop');
      all('.pop').forEach(function (p) { if (p !== pop) p.hidden = true; });
      if (pop) pop.hidden = !pop.hidden;
      return;
    }
    all('.pop').forEach(function (p) { p.hidden = true; });

    var done = t.closest('[data-done]');
    if (done) {
      var row = done.closest('.li, .step');
      if (row) row.classList.add('is-done');
      done.disabled = true; done.textContent = 'Done';
      return;
    }

    var snooze = t.closest('[data-snooze]');
    if (snooze) {
      var sr = snooze.closest('.li');
      if (sr) { sr.setAttribute('data-snoozed', '1'); sr.hidden = true; }
      return;
    }

    var bulk = t.closest('[data-bulk]');
    if (bulk) {
      var panel = bulk.closest('.panel');
      var action = bulk.getAttribute('data-bulk');
      all('input.sel:checked', panel).forEach(function (cb) {
        var rw = cb.closest('.li');
        if (rw) { if (action === 'snooze') { rw.setAttribute('data-snoozed', '1'); rw.hidden = true; } else rw.classList.add('is-done'); }
        cb.checked = false;
      });
      return;
    }

    var chip = t.closest('[data-chip]');
    if (chip) {
      var scope = chip.closest('.panel');
      all('[data-chip]', scope).forEach(function (c) { c.setAttribute('aria-pressed', c === chip ? 'true' : 'false'); });
      var val = chip.getAttribute('data-chip');
      all('[data-type]', scope).forEach(function (r) { r.hidden = r.getAttribute('data-snoozed') === '1' || !(val === 'all' || r.getAttribute('data-type') === val); });
      return;
    }

    var view = t.closest('[data-view]');
    if (view) {
      var screen = view.closest('.screen');
      all('[data-view]', screen).forEach(function (s) {
        var on = s === view;
        s.classList.toggle('on', on);
        s.setAttribute('aria-pressed', on ? 'true' : 'false');
      });
      var v = view.getAttribute('data-view');
      all('[data-view-block]', screen).forEach(function (b) { b.hidden = b.getAttribute('data-view-block') !== v; });
      return;
    }

    var match = t.closest('[data-match]');
    if (match) {
      var mr = match.closest('.li');
      var pill = mr && mr.querySelector('[data-state]');
      if (pill) { pill.textContent = 'Matched: Sample Account Alpha (review)'; pill.className = 'pill p-green'; }
      match.remove();
      return;
    }

    var status = t.closest('[data-status]');
    if (status) {
      var value = status.getAttribute('data-status');
      var holder = status.closest('.li, tr, .kv-row');
      var state = holder && holder.querySelector('[data-state]');
      if (state) state.textContent = value;
      status.disabled = true; status.textContent = value;
      return;
    }

    var setFilter = t.closest('[data-set-filter]');
    if (setFilter) {
      var parts = setFilter.getAttribute('data-set-filter').split('|');
      var sc = setFilter.closest('.screen') || document;
      var sel = sc.querySelector('select[data-filter="' + parts[0] + '"]');
      if (sel) { sel.value = sel.value === parts[1] ? 'all' : parts[1]; applyFilters(sc); }
      var tbl = sc.querySelector('.tbl');
      if (tbl) tbl.scrollIntoView({ behavior: 'smooth', block: 'start' });
      return;
    }

    var target = t.closest('[data-scroll-to]');
    if (target) {
      var el = document.getElementById(target.getAttribute('data-scroll-to'));
      if (el) el.scrollIntoView({ behavior: 'smooth', block: 'start' });
      return;
    }

    var clr = t.closest('[data-clear]');
    if (clr) {
      var cs = clr.closest('.screen') || document;
      all('[data-filter]', cs).forEach(function (c) { c.value = c.tagName === 'SELECT' ? 'all' : ''; });
      applyFilters(cs);
      return;
    }
    var selMeeting = t.closest('[data-select-meeting]');
    if (selMeeting) {
      var mid = selMeeting.getAttribute('data-select-meeting');
      var mscreen = document.getElementById('meetings');
      if (mscreen) {
        location.hash = '#meetings';
        selectMeeting(mid);
        var todayTab = mscreen.querySelector('[data-view="today"]');
        if (todayTab) todayTab.click();
      } else {
        location.href = 'meetings.html?m=' + mid;
      }
      return;
    }

    var prep = t.closest('[data-prepare]');
    if (prep) {
      var pb = prep.closest('[data-brief]');
      pb.setAttribute('data-prepared', '1');
      pb.setAttribute('data-label', 'Brief ready');
      pb.setAttribute('data-pill', 'p-green');
      refreshMeeting(meetingsScope());
      return;
    }

    var matchBrief = t.closest('[data-match-brief]');
    if (matchBrief) {
      var mb = matchBrief.closest('[data-brief]');
      mb.setAttribute('data-label', 'Matched: pending review');
      mb.setAttribute('data-pill', 'p-amber');
      refreshMeeting(meetingsScope());
      return;
    }
    var review = t.closest('[data-review]');
    if (review) {
      review.disabled = true; review.textContent = 'Reviewed';
      var tr = review.closest('tr');
      if (tr) tr.classList.add('is-done');
    }
  });

  document.addEventListener('input', function (e) {
    if (e.target.matches('[data-filter]')) applyFilters(e.target.closest('.screen') || document);
  });
  document.addEventListener('change', function (e) {
    if (e.target.matches('[data-filter]')) applyFilters(e.target.closest('.screen') || document);
  });

  document.addEventListener('change', function (e) {
    if (e.target.matches('[data-meeting-select]')) refreshMeeting(meetingsScope());
  });

  var m = new URLSearchParams(location.search).get('m');
  if (m && !document.getElementById('meetings')) selectMeeting(m);
  else refreshMeeting(meetingsScope());
  all('.screen').forEach(applyFilters);
  if (!document.querySelector('.screen')) applyFilters(document);
})();




