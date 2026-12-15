(function () {
  var ROLE_LABELS = {
    seller: ['Test Seller 01', 'Seller'],
    manager: ['Test Manager 01', 'Manager, team SELL-01 to 04'],
    leader: ['CCO / DCO / Admin', 'All sellers']
  };

  function all(sel, ctx) { return Array.prototype.slice.call((ctx || document).querySelectorAll(sel)); }

  function visible(el) { return el.offsetParent !== null; }

  function roleOk(el) {
    var dr = el.getAttribute('data-roles');
    if (!dr) return true;
    return dr.split(' ').indexOf(document.body.getAttribute('data-role')) !== -1;
  }

  function meetingsScope() { return document.getElementById('meetings') || document; }

  function applyFilters(scope) {
    var base = (scope && scope.classList && scope.classList.contains('panel')) ? [scope] : all('.panel', scope);
    var panels = base.filter(function (p) {
      return p.querySelector('[data-filter]') && p.querySelector('tbody tr[data-stage]');
    });
    panels.forEach(function (panel) {
      var vals = {};
      all('[data-filter]', panel).forEach(function (c) {
        vals[c.getAttribute('data-filter')] = c.getAttribute('data-filter') === 'q' ? c.value.toLowerCase() : c.value;
      });
      var rows = all('tbody tr[data-stage]', panel).filter(roleOk);
      rows.forEach(function (r) {
        var ok = true;
        Object.keys(vals).forEach(function (k) {
          var v = vals[k];
          if (!v || v === 'all') return;
          if (k === 'q') { if (r.textContent.toLowerCase().indexOf(v) === -1) ok = false; }
          else if (r.getAttribute('data-' + k) !== v) ok = false;
        });
        r.hidden = !ok;
      });
      var count = panel.querySelector('[data-count]');
      if (count) {
        var shown = rows.filter(function (r) { return !r.hidden; }).length;
        count.textContent = shown + ' of ' + rows.length + ' opportunities';
      }
      var tbody = panel.querySelector('tbody');
      if (tbody) {
        var shownCount = rows.filter(function (r) { return !r.hidden; }).length;
        var emptyRow = tbody.querySelector('tr.empty-row');
        if (shownCount === 0) {
          if (!emptyRow) {
            emptyRow = document.createElement('tr');
            emptyRow.className = 'empty-row';
            var cell = document.createElement('td');
            cell.colSpan = tbody.parentElement.querySelectorAll('thead th').length;
            cell.style.color = 'var(--muted)';
            cell.textContent = 'No opportunities match this filter. Use Show all or Clear all filters to reset.';
            emptyRow.appendChild(cell);
            tbody.appendChild(emptyRow);
          }
          emptyRow.hidden = false;
        } else if (emptyRow) { emptyRow.hidden = true; }
      }
    });
  }

  function updateDate(input) {
    var td = input.parentElement;
    var row = td.closest('tr');
    var changed = input.value !== input.getAttribute('data-original');
    var actions = td.querySelector('.date-actions');
    var tag = td.querySelector('.pending-tag');
    if (changed) {
      if (!actions) {
        actions = document.createElement('div');
        actions.className = 'date-actions';
        actions.innerHTML = '<button class="btn sm" type="button" data-save-date>Save</button><button class="btn sm out" type="button" data-cancel-date>Cancel</button>';
        td.appendChild(actions);
      }
      if (!tag) {
        tag = document.createElement('span');
        tag.className = 'pending-tag';
        tag.textContent = 'Pending save to Dynamics 365';
        td.appendChild(tag);
      }
      if (row) row.classList.add('is-pending');
    } else {
      if (actions) actions.remove();
      if (tag) tag.remove();
      if (row) row.classList.remove('is-pending');
    }
  }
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

  function restorePlan(block) {
    if (block._snap) block.innerHTML = block._snap;
    block._snap = null;
    block.classList.remove('editing');
    var edit = (block.closest('.screen') || document).querySelector('[data-edit-plan]');
    if (edit) edit.disabled = false;
  }
  function applyPick(scope) {
    all('.dim', scope).forEach(function (e) { e.classList.remove('dim'); });
    all('.picked', scope).forEach(function (e) { e.classList.remove('picked'); });
    if (!scope._pick) return;
    var parts = scope._pick.split('|');
    var grp = parts[0], val = parts[1];
    all('[data-' + grp + ']', scope).forEach(function (e) {
      if (e.getAttribute('data-' + grp) !== val) e.classList.add('dim');
    });
    all('[data-pick]', scope).forEach(function (e) {
      if (e.getAttribute('data-pick') === grp && e.getAttribute('data-value') === val) e.classList.add('picked');
    });
  }
  function refreshAccounts() {
    var sel = document.querySelector('[data-account-select]');
    if (!sel) return;
    if (!sel._all) sel._all = Array.prototype.slice.call(sel.options);
    var role = document.body.getAttribute('data-role');
    var keep = sel.value;
    sel.innerHTML = '';
    sel._all.forEach(function (o) {
      var dr = o.getAttribute('data-roles') || '';
      if (dr.split(' ').indexOf(role) !== -1) sel.appendChild(o);
    });
    var found = Array.prototype.some.call(sel.options, function (o) { return o.value === keep; });
    if (!found) keep = sel.options.length ? sel.options[0].value : '';
    sel.value = keep;
    var scope = sel.closest('.screen') || document;
    all('.acct', scope).forEach(function (b) {
      var dr = b.getAttribute('data-roles') || '';
      b.hidden = !(dr.split(' ').indexOf(role) !== -1 && b.getAttribute('data-acc') === keep);
    });
  }
  function setRole(role) {
    if (!ROLE_LABELS[role]) return;
    document.body.setAttribute('data-role', role);
    all('.user').forEach(function (u) {
      var n = u.querySelector('.n'), r = u.querySelector('.r'), av = u.querySelector('.avatar');
      if (n) n.textContent = ROLE_LABELS[role][0];
      if (r) r.textContent = ROLE_LABELS[role][1];
      if (av) av.textContent = role === 'seller' ? 'TS' : role === 'manager' ? 'TM' : 'LD';
    });
    all('[data-set-role]').forEach(function (b) {
      b.setAttribute('aria-pressed', b.getAttribute('data-set-role') === role ? 'true' : 'false');
    });
    try { sessionStorage.setItem('ci-role', role); } catch (e) { /* storage unavailable */ }
    applyFilters(document);
    refreshAccounts();
  }

  document.addEventListener('click', function (e) {
    var t = e.target;

    var roleBtn = t.closest('[data-set-role]');
    if (roleBtn) { setRole(roleBtn.getAttribute('data-set-role')); return; }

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
        if (rw) {
          if (action === 'snooze') { rw.setAttribute('data-snoozed', '1'); rw.hidden = true; }
          else rw.classList.add('is-done');
        }
        cb.checked = false;
      });
      return;
    }

    var chip = t.closest('[data-chip]');
    if (chip) {
      var chipScope = chip.closest('.panel');
      all('[data-chip]', chipScope).forEach(function (c) { c.setAttribute('aria-pressed', c === chip ? 'true' : 'false'); });
      var val = chip.getAttribute('data-chip');
      all('[data-type]', chipScope).forEach(function (r) {
        r.hidden = r.getAttribute('data-snoozed') === '1' || !(val === 'all' || r.getAttribute('data-type') === val);
      });
      return;
    }

    var view = t.closest('[data-view]');
    if (view) {
      var screen = view.closest('.screen') || document;
      all('[data-view]', screen).forEach(function (s) {
        var on = s === view;
        s.classList.toggle('on', on);
        s.setAttribute('aria-pressed', on ? 'true' : 'false');
      });
      var v = view.getAttribute('data-view');
      all('[data-view-block]', screen).forEach(function (b) { b.hidden = b.getAttribute('data-view-block') !== v; });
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
      var sel = all('select[data-filter="' + parts[0] + '"]', sc).filter(visible)[0];
      if (sel) {
        sel.value = sel.value === parts[1] ? 'all' : parts[1];
        applyFilters(sel.closest('.panel') || document);
        sel.closest('.panel').scrollIntoView({ behavior: 'smooth', block: 'start' });
      }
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
      var cs = clr.closest('.panel') || document;
      all('[data-filter]', cs).forEach(function (c) { c.value = c.tagName === 'SELECT' ? 'all' : ''; });
      applyFilters(cs);
      return;
    }

    var saveDate = t.closest('[data-save-date]');
    if (saveDate) {
      var sTd = saveDate.closest('td');
      var sTag = sTd.querySelector('.pending-tag');
      if (sTag) { sTag.textContent = 'Queued for Dynamics 365 (prototype, not connected)'; sTag.className = 'pending-tag queued'; }
      saveDate.disabled = true; saveDate.textContent = 'Queued';
      var sCancel = sTd.querySelector('[data-cancel-date]');
      if (sCancel) sCancel.disabled = true;
      return;
    }

    var cancelDate = t.closest('[data-cancel-date]');
    if (cancelDate) {
      var cTd = cancelDate.closest('td');
      var cInput = cTd.querySelector('input.dateinp');
      if (cInput) { cInput.value = cInput.getAttribute('data-original'); updateDate(cInput); }
      return;
    }
    var editPlan = t.closest('[data-edit-plan]');
    if (editPlan) {
      var eScope = editPlan.closest('.screen') || document;
      var eBlock = all('.acct', eScope).filter(function (b) { return !b.hidden; })[0];
      if (eBlock && !eBlock.classList.contains('editing')) {
        eBlock._snap = eBlock.innerHTML;
        eBlock.classList.add('editing');
        all('[data-editable] .t, [data-editable] .m, [data-editable] .kv-row > span', eBlock).forEach(function (el) { el.setAttribute('contenteditable', 'true'); });
        var eBar = document.createElement('div');
        eBar.className = 'plan-edit-bar';
        eBar.innerHTML = '<span>Editing. Changes stay pending until saved to Dynamics 365.</span><div><button class="btn sm" type="button" data-save-plan>Save</button> <button class="btn sm out" type="button" data-cancel-plan>Cancel</button></div>';
        eBlock.insertBefore(eBar, eBlock.firstChild);
        editPlan.disabled = true;
      }
      return;
    }

    var savePlan = t.closest('[data-save-plan]');
    if (savePlan) {
      var sBlock = savePlan.closest('.acct');
      all('[contenteditable]', sBlock).forEach(function (el) { el.removeAttribute('contenteditable'); });
      sBlock.classList.remove('editing');
      var sBar = sBlock.querySelector('.plan-edit-bar');
      if (sBar) sBar.remove();
      var sPending = document.createElement('div');
      sPending.className = 'plan-pending';
      sPending.textContent = 'Pending save to Dynamics 365. Changes queued (prototype, not connected)';
      sBlock.insertBefore(sPending, sBlock.firstChild);
      sBlock._snap = null;
      var sEdit = (sBlock.closest('.screen') || document).querySelector('[data-edit-plan]');
      if (sEdit) sEdit.disabled = false;
      return;
    }

    var cancelPlan = t.closest('[data-cancel-plan]');
    if (cancelPlan) {
      var cBlock = cancelPlan.closest('.acct');
      if (cBlock) restorePlan(cBlock);
      return;
    }
    var pick = t.closest('[data-pick]');
    if (pick) {
      var pScope = pick.closest('.screen') || document;
      var key = pick.getAttribute('data-pick') + '|' + pick.getAttribute('data-value');
      pScope._pick = pScope._pick === key ? null : key;
      applyPick(pScope);
      return;
    }

    var pickClear = t.closest('[data-pick-clear]');
    if (pickClear) {
      var cScope = pickClear.closest('.screen') || document;
      cScope._pick = null;
      applyPick(cScope);
      return;
    }
    var refresh = t.closest('[data-refresh]');
    if (refresh) {
      refresh.disabled = true;
      refresh.textContent = 'Refreshing...';
      setTimeout(function () { refresh.disabled = false; refresh.textContent = 'Refresh preparation'; }, 900);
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
    if (e.target.matches('[data-filter]')) applyFilters(e.target.closest('.panel') || document);
  });

  document.addEventListener('change', function (e) {
    if (e.target.matches('input.dateinp')) updateDate(e.target);
    if (e.target.matches('[data-filter]')) applyFilters(e.target.closest('.panel') || document);
    if (e.target.matches('[data-meeting-select]')) refreshMeeting(meetingsScope());
    if (e.target.matches('[data-account-select]')) {
      all('.acct.editing').forEach(restorePlan);
      refreshAccounts();
    }
  });

  var saved = null;
  try { saved = sessionStorage.getItem('ci-role'); } catch (e) { saved = null; }
  setRole(ROLE_LABELS[saved] ? saved : 'seller');

  all('input.dateinp').forEach(function (i) { i.setAttribute('data-original', i.value); });
  var m = new URLSearchParams(location.search).get('m');
  if (m && !document.getElementById('meetings')) selectMeeting(m);
  else refreshMeeting(meetingsScope());

  refreshAccounts();
  all('.screen').forEach(applyFilters);
  if (!document.querySelector('.screen')) applyFilters(document);
})();









