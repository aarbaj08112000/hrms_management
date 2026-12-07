/* Common Reusable Right-Side Quick View Drawer */
(function ($) {
  function escHtml(str) {
    if (str === null || str === undefined) return '';
    return String(str)
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;');
  }

  function valOrDash(val) {
    return val !== null && val !== undefined && String(val).trim() !== '' ? escHtml(val) : '--';
  }

  var activeEditCallback = null;

  function openDrawer(title) {
    $('#stitchQvTitle').text(title || 'Details');
    $('#stitchQvBody').html('<div class="stitch-qv-loading">Loading details...</div>');
    $('#stitchQvPrimaryBtn').hide().off('click');
    activeEditCallback = null;
    $('#stitchQvBackdrop').addClass('open');
    $('#stitchQvDrawer').addClass('open');
  }

  function closeDrawer() {
    $('#stitchQvBackdrop').removeClass('open');
    $('#stitchQvDrawer').removeClass('open');
  }

  function setPrimaryLink(label, url, iconClass) {
    var icon = iconClass ? '<i class="' + iconClass + '"></i> ' : '';
    $('#stitchQvPrimaryBtn')
      .attr('href', url)
      .html(icon + escHtml(label) + ' <i class="ti ti-chevron-right"></i>')
      .show();
  }

  function setPrimaryAction(label, iconClass, cb) {
    var icon = iconClass ? '<i class="' + iconClass + '"></i> ' : '';
    activeEditCallback = cb;
    $('#stitchQvPrimaryBtn')
      .attr('href', 'javascript:void(0)')
      .html(icon + escHtml(label))
      .show()
      .off('click')
      .on('click', function (e) {
        e.preventDefault();
        closeDrawer();
        if (typeof activeEditCallback === 'function') {
          activeEditCallback();
        }
      });
  }

  function renderEmployeeQuickView(d) {
    var dotClass = d.status === 'Inactive' ? 'inactive' : '';
    var html = '' +
      '<div class="stitch-qv-hero">' +
        '<div class="stitch-qv-avatar">' +
          '<img src="' + escHtml(d.avatar_url) + '" alt="' + escHtml(d.name) + '">' +
          '<span class="stitch-qv-avatar-dot ' + dotClass + '"></span>' +
        '</div>' +
        '<div>' +
          '<h4 class="stitch-qv-hero-title">' + escHtml(d.name) + '</h4>' +
          '<p class="stitch-qv-hero-sub">' + valOrDash(d.designation) + '</p>' +
          '<div class="stitch-qv-badges">' +
            (d.employee_code ? '<span class="stitch-qv-badge stitch-qv-badge--indigo">' + escHtml(d.employee_code) + '</span>' : '') +
            (d.employee_type ? '<span class="stitch-qv-badge stitch-qv-badge--sky">' + escHtml(d.employee_type) + '</span>' : '') +
          '</div>' +
        '</div>' +
      '</div>' +
      '<div class="stitch-qv-actions">' +
        '<a class="stitch-qv-action-btn" href="tel:' + escHtml(d.phone_raw || '') + '"><i class="ti ti-phone"></i><span>Call</span></a>' +
        '<a class="stitch-qv-action-btn" href="mailto:' + escHtml(d.work_email || d.email || '') + '"><i class="ti ti-mail"></i><span>Email</span></a>' +
        '<a class="stitch-qv-action-btn" href="' + escHtml(d.edit_url) + '"><i class="ti ti-pencil"></i><span>Edit</span></a>' +
        '<a class="stitch-qv-action-btn" href="' + escHtml(d.detail_url) + '"><i class="ti ti-id"></i><span>Profile</span></a>' +
      '</div>' +
      '<div class="stitch-qv-box">' +
        '<div class="stitch-qv-box-head">' +
          '<span class="stitch-qv-box-title">Company &amp; Work</span>' +
          '<span class="stitch-qv-box-right">' + valOrDash(d.company_name) + '</span>' +
        '</div>' +
        '<div class="stitch-qv-box-grid">' +
          '<div><div class="stitch-qv-item-label">Department</div><div class="stitch-qv-item-val">' + valOrDash(d.department) + '</div></div>' +
          '<div><div class="stitch-qv-item-label">Reporting Manager</div><div class="stitch-qv-item-val">' + valOrDash(d.reporting_manager) + '</div></div>' +
          '<div><div class="stitch-qv-item-label">Joining Date</div><div class="stitch-qv-item-val">' + valOrDash(d.joining_date) + '</div></div>' +
          '<div><div class="stitch-qv-item-label">Week Off</div><div class="stitch-qv-item-val">' + valOrDash(d.week_off) + '</div></div>' +
          '<div><div class="stitch-qv-item-label">Shift</div><div class="stitch-qv-item-val">' + (d.shift_name ? escHtml(d.shift_name) : 'Not Assigned') + '</div></div>' +
          '<div><div class="stitch-qv-item-label">Shift Timing</div><div class="stitch-qv-item-val">' + valOrDash(d.shift_time) + '</div></div>' +
        '</div>' +
      '</div>' +
      '<h5 class="stitch-qv-section-title">Contact Information</h5>' +
      '<div class="stitch-qv-kv-list">' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Work Email</span><span class="stitch-qv-kv-val">' + valOrDash(d.work_email) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Personal Email</span><span class="stitch-qv-kv-val">' + valOrDash(d.email) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Phone</span><span class="stitch-qv-kv-val">' + valOrDash(d.phone) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Location</span><span class="stitch-qv-kv-val">' + valOrDash(d.location) + '</span></div>' +
      '</div>';

    $('#stitchQvBody').html(html);
    setPrimaryLink('View Full Profile', d.detail_url, '');
  }

  function renderCompanyQuickView(d) {
    var statusBadge = d.status === 'Inactive' ? 'stitch-qv-badge--red' : 'stitch-qv-badge--green';
    var logoHtml = d.logo_url
      ? '<div class="stitch-qv-avatar"><img src="' + escHtml(d.logo_url) + '" alt="' + escHtml(d.company_name) + '"></div>'
      : '<span class="stitch-qv-icon-box"><i class="ti ti-building-skyscraper"></i></span>';
    var html = '' +
      '<div class="stitch-qv-hero">' +
        logoHtml +
        '<div>' +
          '<h4 class="stitch-qv-hero-title">' + escHtml(d.company_name) + '</h4>' +
          '<div class="stitch-qv-badges">' +
            (d.company_code ? '<span class="stitch-qv-badge stitch-qv-badge--indigo">' + escHtml(d.company_code) + '</span>' : '') +
            '<span class="stitch-qv-badge ' + statusBadge + '">' + escHtml(d.status || 'Active') + '</span>' +
          '</div>' +
        '</div>' +
      '</div>' +
      '<div class="stitch-qv-stats">' +
        '<div class="stitch-qv-stat-card"><div class="stitch-qv-stat-label">Employees</div><div class="stitch-qv-stat-val">' + valOrDash(d.employee_count) + '</div></div>' +
        '<div class="stitch-qv-stat-card"><div class="stitch-qv-stat-label">Founding Date</div><div class="stitch-qv-stat-val" style="font-size:14px;">' + valOrDash(d.date_founded) + '</div></div>' +
      '</div>' +
      '<div class="stitch-qv-kv-list">' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Company Name</span><span class="stitch-qv-kv-val">' + valOrDash(d.company_name) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Email</span><span class="stitch-qv-kv-val">' + valOrDash(d.email) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Website</span><span class="stitch-qv-kv-val">' + valOrDash(d.website) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Phone</span><span class="stitch-qv-kv-val">' + valOrDash(d.phone) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Contact Person</span><span class="stitch-qv-kv-val">' + valOrDash(d.contact_person) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Address</span><span class="stitch-qv-kv-val">' + valOrDash(d.address) + '</span></div>' +
      '</div>';

    $('#stitchQvBody').html(html);
    setPrimaryLink('More Details', d.detail_url, '');
  }

  function renderDepartmentQuickView(d, $row) {
    var desigHtml = '';
    if (d.designations && d.designations.length) {
      desigHtml = '<h5 class="stitch-qv-section-title mt-3">Designations</h5><div class="stitch-qv-chip-list">';
      d.designations.forEach(function (item) {
        desigHtml += '<div class="stitch-qv-chip-row"><span>' + escHtml(item.designation_name) + '</span><span class="stitch-qv-badge stitch-qv-badge--indigo">' + valOrDash(item.grads) + '</span></div>';
      });
      desigHtml += '</div>';
    }

    var html = '' +
      '<div class="stitch-qv-hero">' +
        '<span class="stitch-qv-icon-box"><i class="ti ti-sitemap"></i></span>' +
        '<div>' +
          '<h4 class="stitch-qv-hero-title">' + escHtml(d.department_name) + '</h4>' +
          '<div class="stitch-qv-badges">' +
            '<span class="stitch-qv-badge stitch-qv-badge--indigo">' + escHtml(d.department_code) + '</span>' +
            '<span class="stitch-qv-badge stitch-qv-badge--green">Active</span>' +
          '</div>' +
        '</div>' +
      '</div>' +
      '<div class="stitch-qv-stats">' +
        '<div class="stitch-qv-stat-card"><div class="stitch-qv-stat-label">Total Employees</div><div class="stitch-qv-stat-val">' + valOrDash(d.employee_count) + '</div></div>' +
        '<div class="stitch-qv-stat-card"><div class="stitch-qv-stat-label">Designations</div><div class="stitch-qv-stat-val">' + (d.designations ? d.designations.length : 0) + '</div></div>' +
      '</div>' +
      '<div class="stitch-qv-kv-list">' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Company</span><span class="stitch-qv-kv-val">' + valOrDash(d.company_name) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Added By</span><span class="stitch-qv-kv-val">' + valOrDash(d.added_by) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Added Date</span><span class="stitch-qv-kv-val">' + valOrDash(d.added_date) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Last Updated</span><span class="stitch-qv-kv-val">' + valOrDash(d.updated_date) + '</span></div>' +
      '</div>' +
      desigHtml;

    $('#stitchQvBody').html(html);
    var $editBtn = $row.find('.edit-department');
    if ($editBtn.length) {
      setPrimaryAction('Edit Department', 'ti ti-pencil', function () {
        $editBtn.trigger('click');
      });
    }
  }

  function renderGenericRowQuickView(title, iconClass, subtitle, rows, $editBtn, editLabel) {
    var listHtml = '<div class="stitch-qv-kv-list">';
    rows.forEach(function (r) {
      listHtml += '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">' + escHtml(r.label) + '</span><span class="stitch-qv-kv-val">' + valOrDash(r.value) + '</span></div>';
    });
    listHtml += '</div>';

    var html = '' +
      '<div class="stitch-qv-hero">' +
        '<span class="stitch-qv-icon-box"><i class="' + iconClass + '"></i></span>' +
        '<div>' +
          '<h4 class="stitch-qv-hero-title">' + escHtml(title) + '</h4>' +
          (subtitle ? '<p class="stitch-qv-hero-sub">' + escHtml(subtitle) + '</p>' : '') +
        '</div>' +
      '</div>' +
      listHtml;

    $('#stitchQvBody').html(html);
    if ($editBtn && $editBtn.length) {
      setPrimaryAction(editLabel || 'Edit', 'ti ti-pencil', function () {
        $editBtn.trigger('click');
      });
    }
  }

  function renderShiftGroupQuickView(d, $row) {
    var empHtml = '';
    if (d.employees && d.employees.length) {
      empHtml = '<h5 class="stitch-qv-section-title mt-3">Employees (' + d.employees.length + ')</h5><div class="stitch-qv-chip-list">';
      d.employees.forEach(function (emp) {
        empHtml += '<div class="stitch-qv-chip-row">' +
          '<a href="employee-details.html?id=' + escHtml(emp.employee_id) + '" class="stitch-qv-trigger" data-qv-type="employee" data-qv-id="' + escHtml(emp.employee_id) + '">' + escHtml(emp.full_name) + '</a>' +
          (emp.employee_code ? '<span class="stitch-qv-badge stitch-qv-badge--indigo">' + escHtml(emp.employee_code) + '</span>' : '') +
        '</div>';
      });
      empHtml += '</div>';
    } else {
      empHtml = '<h5 class="stitch-qv-section-title mt-3">Employees (0)</h5><div class="stitch-qv-loading" style="padding:16px;">No employees assigned.</div>';
    }

    var html = '' +
      '<div class="stitch-qv-hero">' +
        '<span class="stitch-qv-icon-box"><i class="ti ti-users-group"></i></span>' +
        '<div>' +
          '<h4 class="stitch-qv-hero-title">' + escHtml(d.group_title) + '</h4>' +
          '<div class="stitch-qv-badges">' +
            (d.shift_name ? '<span class="stitch-qv-badge stitch-qv-badge--indigo">' + escHtml(d.shift_name) + '</span>' : '') +
            (d.shift_type ? '<span class="stitch-qv-badge stitch-qv-badge--sky">Type ' + escHtml(d.shift_type) + '</span>' : '') +
          '</div>' +
        '</div>' +
      '</div>' +
      '<div class="stitch-qv-kv-list">' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Start Date</span><span class="stitch-qv-kv-val">' + valOrDash(d.start_date) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">End Date</span><span class="stitch-qv-kv-val">' + valOrDash(d.end_date) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Timing</span><span class="stitch-qv-kv-val">' + valOrDash(d.start_time) + ' - ' + valOrDash(d.end_time) + '</span></div>' +
        '<div class="stitch-qv-kv-row"><span class="stitch-qv-kv-label">Employee Count</span><span class="stitch-qv-kv-val">' + valOrDash(d.employee_count) + '</span></div>' +
      '</div>' +
      empHtml;

    $('#stitchQvBody').html(html);
    var $editBtn = $row.find('.edit_employee_shift');
    if ($editBtn.length) {
      setPrimaryAction('Edit Shift Group', 'ti ti-pencil', function () {
        $editBtn.trigger('click');
      });
    }
  }

  $(document).ready(function () {
    $(document).on('click', '#stitchQvBackdrop, #stitchQvCloseBtn, #stitchQvFooterClose', function () {
      closeDrawer();
    });

    $(document).on('keydown', function (e) {
      if (e.key === 'Escape' && $('#stitchQvDrawer').hasClass('open')) {
        closeDrawer();
      }
    });

    $(document).on('click', '.stitch-qv-trigger, .stitch-qv-cell', function (e) {
      var $el = $(this);
      var type = $el.data('qv-type');
      var id = $el.data('qv-id');
      if (!type) return;

      e.preventDefault();
      var $row = $el.closest('tr');

      if (type === 'employee' || type === 'employee-name') {
        var empParams = type === 'employee-name' ? { name: $el.data('qv-name') || $.trim($el.text()) } : { id: id };
        openDrawer('Employee Quick View');
        $.getJSON('home/employee_quick_view', empParams, function (res) {
          if (res && res.success === 1) {
            renderEmployeeQuickView(res.data);
          } else {
            $('#stitchQvBody').html('<div class="stitch-qv-loading">Unable to load employee details.</div>');
          }
        });
      } else if (type === 'company') {
        openDrawer('Company Details');
        $.getJSON('company/company_quick_view', { id: id }, function (res) {
          if (res && res.success === 1) {
            renderCompanyQuickView(res.data);
          } else {
            $('#stitchQvBody').html('<div class="stitch-qv-loading">Unable to load company details.</div>');
          }
        });
      } else if (type === 'department') {
        openDrawer('Department Details');
        $.getJSON('master/department_quick_view', { id: id }, function (res) {
          if (res && res.success === 1) {
            renderDepartmentQuickView(res.data, $row);
          } else {
            $('#stitchQvBody').html('<div class="stitch-qv-loading">Unable to load department details.</div>');
          }
        });
      } else if (type === 'shift-group') {
        openDrawer('Shift Group Details');
        $.getJSON('shift/shift_group_quick_view', { id: id }, function (res) {
          if (res && res.success === 1) {
            renderShiftGroupQuickView(res.data, $row);
          } else {
            $('#stitchQvBody').html('<div class="stitch-qv-loading">Unable to load shift group details.</div>');
          }
        });
      } else if (type === 'designation') {
        var $cells = $row.find('td');
        openDrawer('Designation Details');
        renderGenericRowQuickView(
          $.trim($cells.eq(0).text()),
          'ti ti-id-badge-2',
          $.trim($cells.eq(1).text()),
          [
            { label: 'Designation Name', value: $.trim($cells.eq(0).text()) },
            { label: 'Department', value: $.trim($cells.eq(1).text()) },
            { label: 'Grade', value: $.trim($cells.eq(2).text()) }
          ],
          $row.find('.edit_holiday'),
          'Edit Designation'
        );
      } else if (type === 'designation-cell') {
        var rawDesig = $.trim($el.text());
        var deptText = $.trim($row.find('td').eq(0).text());
        var gradeMatch = rawDesig.match(/\((?:Grade\s*-\s*)?([^)]+)\)\s*$/i);
        var desigName = gradeMatch ? $.trim(rawDesig.replace(gradeMatch[0], '')) : rawDesig;
        var gradeVal = gradeMatch ? $.trim(gradeMatch[1]) : '--';
        openDrawer('Designation Details');
        renderGenericRowQuickView(
          desigName,
          'ti ti-id-badge-2',
          deptText,
          [
            { label: 'Designation Name', value: desigName },
            { label: 'Department', value: deptText },
            { label: 'Grade', value: gradeVal }
          ],
          null,
          ''
        );
      } else if (type === 'shift') {
        var $sc = $row.find('td');
        openDrawer('Shift Details');
        renderGenericRowQuickView(
          $.trim($sc.eq(1).text()),
          'ti ti-clock',
          $.trim($sc.eq(0).text()),
          [
            { label: 'Department', value: $.trim($sc.eq(0).text()) },
            { label: 'Shift Name', value: $.trim($sc.eq(1).text()) },
            { label: 'Shift Type', value: $.trim($sc.eq(2).text()) },
            { label: 'Start Time', value: $.trim($sc.eq(3).text()) },
            { label: 'End Time', value: $.trim($sc.eq(4).text()) }
          ],
          $row.find('.edit_shift'),
          'Edit Shift'
        );
      } else if (type === 'auto') {
        var drawerTitle = $el.data('qv-title') || 'Details';
        var iconClass = $el.data('qv-icon') || 'ti ti-info-circle';
        var editSel = $el.data('qv-edit') || '';
        var editLabel = $el.data('qv-edit-label') || 'Edit';
        var $table = $row.closest('table');
        var $ths = $table.find('thead tr').first().find('th');
        var $tds = $row.find('td');
        var kvRows = [];
        var primaryTitle = $.trim($el.text());

        $tds.each(function (idx) {
          var label = $.trim($ths.eq(idx).text());
          if (!label || /^action$/i.test(label) || $(this).find('input[type="checkbox"]').length) {
            return;
          }
          var val = $.trim($(this).text());
          kvRows.push({ label: label, value: val });
        });

        openDrawer(drawerTitle);
        var $editTarget = editSel ? $row.find(editSel).first() : $();
        if ($editTarget.length && $editTarget.is('a') && $editTarget.attr('href') && $editTarget.attr('href') !== 'javascript:void(0)') {
          renderGenericRowQuickView(primaryTitle, iconClass, '', kvRows, null, '');
          setPrimaryLink(editLabel, $editTarget.attr('href'), 'ti ti-pencil');
        } else {
          renderGenericRowQuickView(primaryTitle, iconClass, '', kvRows, $editTarget, editLabel);
        }
      }
    });

    // AJAX DataTables: Bank Listing
    $(document).on('click', '.stitch-bank-table tbody tr td:first-child', function (e) {
      var $td = $(this);
      if ($td.hasClass('dataTables_empty')) return;
      var $row = $td.closest('tr');
      var $ths = $('.stitch-bank-table thead tr').first().find('th');
      var $tds = $row.find('td');
      var kvRows = [];
      $tds.each(function (idx) {
        var label = $.trim($ths.eq(idx).text());
        if (!label || /^action$/i.test(label)) return;
        kvRows.push({ label: label, value: $.trim($(this).text()) });
      });
      openDrawer('Bank Details');
      renderGenericRowQuickView($.trim($td.text()), 'ti ti-building-bank', $.trim($tds.eq(1).text()), kvRows, $row.find('.edit-bank, .edit_bank'), 'Edit Bank');
    });

    // Intercept all Employee / Company detail links in tables (e.g. Added By, Updated By, Name)
    $(document).on('click', 'table a[href*="employee-details.html?id="], table a[href*="company-view?id="]', function (e) {
      var href = $(this).attr('href') || '';
      var empMatch = href.match(/employee-details\.html\?id=(\d+)/);
      var compMatch = href.match(/company-view\?id=(\d+)/);
      if (!empMatch && !compMatch) return;

      e.preventDefault();
      e.stopPropagation();

      if (empMatch) {
        openDrawer('Employee Quick View');
        $.getJSON('home/employee_quick_view', { id: empMatch[1] }, function (res) {
          if (res && res.success === 1) {
            renderEmployeeQuickView(res.data);
          } else {
            $('#stitchQvBody').html('<div class="stitch-qv-loading">Unable to load employee details.</div>');
          }
        });
      } else if (compMatch) {
        openDrawer('Company Details');
        $.getJSON('company/company_quick_view', { id: compMatch[1] }, function (res) {
          if (res && res.success === 1) {
            renderCompanyQuickView(res.data);
          } else {
            $('#stitchQvBody').html('<div class="stitch-qv-loading">Unable to load company details.</div>');
          }
        });
      }
    });

    // Generic AJAX/Table Quick View (.stitch-qv-table)
    $(document).on('click', '.stitch-qv-table[data-qv-col="0"] tbody tr td:nth-child(1), .stitch-qv-table[data-qv-col="1"] tbody tr td:nth-child(2)', function (e) {
      var $td = $(this);
      if ($td.hasClass('dataTables_empty')) return;
      e.preventDefault();
      var $table = $td.closest('table');
      var mode = $table.data('qv-mode') || '';
      var $link = $td.find('a').first();

      if (mode === 'employee') {
        var href = $link.length ? ($link.attr('href') || '') : '';
        var empMatch = href.match(/employee-details\.html\?id=(\d+)/);
        var empParams = empMatch ? { id: empMatch[1] } : { name: $.trim($td.text()) };
        openDrawer('Employee Quick View');
        $.getJSON('home/employee_quick_view', empParams, function (res) {
          if (res && res.success === 1) {
            renderEmployeeQuickView(res.data);
          } else {
            $('#stitchQvBody').html('<div class="stitch-qv-loading">Unable to load employee details.</div>');
          }
        });
        return;
      }

      var $row = $td.closest('tr');
      var $ths = $table.find('thead tr').first().find('th');
      var $tds = $row.find('td');
      var kvRows = [];
      $tds.each(function (idx) {
        var label = $.trim($ths.eq(idx).text());
        if (!label || /^action$/i.test(label) || /^image$/i.test(label) || $(this).find('img').length) return;
        kvRows.push({ label: label, value: $.trim($(this).text()) });
      });

      var title = $table.data('qv-title') || 'Details';
      var icon = $table.data('qv-icon') || 'ti ti-info-circle';
      var editSel = $table.data('qv-edit') || '';
      var editLabel = $table.data('qv-edit-label') || 'Edit';
      var $link = $td.find('a').first();
      var $editBtn = editSel ? $row.find(editSel).first() : $();

      openDrawer(title);
      renderGenericRowQuickView($.trim($td.text()), icon, '', kvRows, $editBtn, editLabel);
      if (!$editBtn.length && $link.length && $link.attr('href') && $link.attr('href') !== 'javascript:void(0)') {
        setPrimaryLink('View Profile', $link.attr('href'), 'ti ti-user');
      }
    });

    // Generic AJAX/Table Quick View (.stitch-qv-table)
    $(document).on('click', '.stitch-qv-table[data-qv-col="0"] tbody tr td:nth-child(1), .stitch-qv-table[data-qv-col="1"] tbody tr td:nth-child(2)', function (e) {
      var $td = $(this);
      if ($td.hasClass('dataTables_empty')) return;
      e.preventDefault();
      var $table = $td.closest('table');
      var mode = $table.data('qv-mode') || '';
      var $link = $td.find('a').first();

      if (mode === 'employee') {
        var href = $link.length ? ($link.attr('href') || '') : '';
        var empMatch = href.match(/employee-details\.html\?id=(\d+)/);
        var empParams = empMatch ? { id: empMatch[1] } : { name: $.trim($td.text()) };
        openDrawer('Employee Quick View');
        $.getJSON('home/employee_quick_view', empParams, function (res) {
          if (res && res.success === 1) {
            renderEmployeeQuickView(res.data);
          } else {
            $('#stitchQvBody').html('<div class="stitch-qv-loading">Unable to load employee details.</div>');
          }
        });
        return;
      }

      var $row = $td.closest('tr');
      var $ths = $table.find('thead tr').first().find('th');
      var $tds = $row.find('td');
      var kvRows = [];
      $tds.each(function (idx) {
        var label = $.trim($ths.eq(idx).text());
        if (!label || /^action$/i.test(label) || /^image$/i.test(label) || $(this).find('img').length) return;
        kvRows.push({ label: label, value: $.trim($(this).text()) });
      });

      var title = $table.data('qv-title') || 'Details';
      var icon = $table.data('qv-icon') || 'ti ti-info-circle';
      var editSel = $table.data('qv-edit') || '';
      var editLabel = $table.data('qv-edit-label') || 'Edit';
      var $link = $td.find('a').first();
      var $editBtn = editSel ? $row.find(editSel).first() : $();

      openDrawer(title);
      renderGenericRowQuickView($.trim($td.text()), icon, '', kvRows, $editBtn, editLabel);
      if (!$editBtn.length && $link.length && $link.attr('href') && $link.attr('href') !== 'javascript:void(0)') {
        setPrimaryLink('View Profile', $link.attr('href'), 'ti ti-user');
      }
    });
  });
})(jQuery);

