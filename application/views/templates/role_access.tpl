<link rel="stylesheet" href="public/css/role_access_stitch.css?v=2" />
<div class="main-middle-container stitch-role-access-page">
  <div class="sub-header att-sub-header">
    <div class="sub-header-left pull-left">
      <h3>Role Access Management</h3>
    </div>
    <div class="sub-header-right pull-right">
      <div class="timesheet-summary icon-box">
        <div class="timesheet-summary-lst">
          <div class="dropdown grid-drop-down" title="Role Master">
            <a href="./role-management.html" class="btn btn-secondary top-btn-row" style="display:flex;align-items:center;justify-content:center;">
              <i class="ti ti-arrow-left" style="color: black"></i>
            </a>
          </div>
        </div>
        <div class="timesheet-summary-lst">
          <button type="button" class="btn btn-secondary top-btn-row" id="checkAllBtn" title="Select All Permissions">
            <i class="ti ti-checks" style="color: black"></i>
          </button>
        </div>
        <div class="timesheet-summary-lst">
          <button type="button" class="btn btn-secondary top-btn-row" id="uncheckAllBtn" title="Clear All Permissions">
            <i class="ti ti-x" style="color: black"></i>
          </button>
        </div>
        <div class="timesheet-summary-lst">
          <button type="button" class="btn btn-primary add-action" id="savePermissionsBtn">
            <i class="ti ti-device-floppy"></i>
            <span>Save Permissions</span>
          </button>
        </div>
      </div>
    </div>
  </div>

  <div class="inner-container" style="position: static; zoom: 1;">
    <div class="timesheet-container">
      <form id="roleAccessForm">
        <!-- Role Selector & Filter Toolbar -->
        <div class="role-access-toolbar card border-0 shadow-sm mb-3">
          <div class="card-body py-3 px-4">
            <div class="row g-3 align-items-end">
              <div class="col-md-4">
                <label for="select_role_id" class="form-label fw-semibold mb-1">Select Role</label>
                <select class="form-select" id="select_role_id" name="role_id">
                  {foreach from=$roles item=r}
                    <option value="{$r.role_id}" {if $r.role_id == $selected_role_id}selected{/if}>
                      {$r.role_name} ({$r.role_code})
                    </option>
                  {/foreach}
                </select>
              </div>
              <div class="col-md-4">
                <label for="moduleSearch" class="form-label fw-semibold mb-1">Search Module</label>
                <div class="module-search-wrap">
                  <i class="ti ti-search module-search-icon"></i>
                  <input type="text" id="moduleSearch" class="form-control module-search-input" placeholder="Search by module or category..." />
                </div>
              </div>
              <div class="col-md-4 d-flex align-items-center justify-content-md-end gap-2">
                {if !empty($selected_role)}
                  <span class="badge rounded-pill {if $selected_role.is_system == 1}bg-light-primary text-primary{else}bg-light-secondary text-secondary{/if} px-3 py-2">
                    {if $selected_role.is_system == 1}System Role{else}Custom Role{/if}
                  </span>
                {/if}
                <span class="badge rounded-pill bg-light-success text-success px-3 py-2" id="permSummaryBadge">
                  0 / 0 Enabled
                </span>
              </div>
            </div>

            <!-- Category Filter Pills -->
            <div class="d-flex flex-wrap gap-2 mt-3 pt-2 border-top" id="categoryFilterBar">
              <button type="button" class="btn btn-sm cat-pill active" data-category="all">All Menus</button>
              {foreach from=$menu_tree item=parent_menu}
                <button type="button" class="btn btn-sm cat-pill" data-category="{$parent_menu.menu_name}">{$parent_menu.menu_name}</button>
              {/foreach}
            </div>
          </div>
        </div>

        <!-- Permissions Matrix Card -->
        <div class="card border-0 shadow-sm role-matrix-card">
          <div class="table-responsive role-matrix-scroll">
            <table class="table table-hover align-middle mb-0 role-matrix-table">
              <thead>
                <tr>
                  <th style="min-width: 240px;">Module</th>
                  <th class="text-center" style="width: 85px;">All</th>
                  <th class="text-center" style="width: 105px;">
                    <div class="d-inline-flex align-items-center gap-1">
                      <input type="checkbox" class="form-check-input col-toggle m-0" data-action="view" id="col_view" />
                      <label class="cursor mb-0" for="col_view">View</label>
                    </div>
                  </th>
                  <th class="text-center" style="width: 105px;">
                    <div class="d-inline-flex align-items-center gap-1">
                      <input type="checkbox" class="form-check-input col-toggle m-0" data-action="add" id="col_add" />
                      <label class="cursor mb-0" for="col_add">Add</label>
                    </div>
                  </th>
                  <th class="text-center" style="width: 105px;">
                    <div class="d-inline-flex align-items-center gap-1">
                      <input type="checkbox" class="form-check-input col-toggle m-0" data-action="update" id="col_update" />
                      <label class="cursor mb-0" for="col_update">Update</label>
                    </div>
                  </th>
                  <th class="text-center" style="width: 105px;">
                    <div class="d-inline-flex align-items-center gap-1">
                      <input type="checkbox" class="form-check-input col-toggle m-0" data-action="delete" id="col_delete" />
                      <label class="cursor mb-0" for="col_delete">Delete</label>
                    </div>
                  </th>
                  <th class="text-center" style="width: 105px;">
                    <div class="d-inline-flex align-items-center gap-1">
                      <input type="checkbox" class="form-check-input col-toggle m-0" data-action="import" id="col_import" />
                      <label class="cursor mb-0" for="col_import">Import</label>
                    </div>
                  </th>
                  <th class="text-center" style="width: 105px;">
                    <div class="d-inline-flex align-items-center gap-1">
                      <input type="checkbox" class="form-check-input col-toggle m-0" data-action="export" id="col_export" />
                      <label class="cursor mb-0" for="col_export">Export</label>
                    </div>
                  </th>
                </tr>
              </thead>
              <tbody>
                {foreach from=$menu_tree item=parent_menu}
                  <tr class="category-group-row" data-category="{$parent_menu.menu_name}">
                    <td colspan="8">
                      <span class="category-group-label"><i class="{$parent_menu.icon|default:'ti ti-folder'}"></i>{$parent_menu.menu_name}</span>
                    </td>
                  </tr>
                  {foreach from=$parent_menu.children item=child}
                    {assign var="mid" value=$child.menu_id}
                    {assign var="perm" value=$permissions[$mid]|default:[]}
                    <tr class="module-perm-row" data-module="{$child.menu_key}" data-name="{$child.menu_name|lower}" data-category="{$parent_menu.menu_name}">
                      <td>
                        <div class="stitch-module-cell">
                          <span class="stitch-module-icon"><i class="{$child.icon|default:'ti ti-circle'}"></i></span>
                          <div>
                            <div class="stitch-module-name">{$child.menu_name}</div>
                            <div class="stitch-module-url">{$child.menu_url}</div>
                          </div>
                        </div>
                      </td>
                      <td class="text-center">
                        <div class="form-check form-switch d-inline-flex justify-content-center m-0">
                          <input type="checkbox" class="form-check-input row-toggle" />
                        </div>
                      </td>
                      <td class="text-center">
                        <div class="form-check form-switch d-inline-flex justify-content-center m-0">
                          <input type="checkbox" class="form-check-input perm-chk perm-view" name="permissions[{$mid}][view]" value="1" {if !empty($perm.can_view)}checked{/if} />
                        </div>
                      </td>
                      <td class="text-center">
                        <div class="form-check form-switch d-inline-flex justify-content-center m-0">
                          <input type="checkbox" class="form-check-input perm-chk perm-add" name="permissions[{$mid}][add]" value="1" {if !empty($perm.can_add)}checked{/if} />
                        </div>
                      </td>
                      <td class="text-center">
                        <div class="form-check form-switch d-inline-flex justify-content-center m-0">
                          <input type="checkbox" class="form-check-input perm-chk perm-update" name="permissions[{$mid}][update]" value="1" {if !empty($perm.can_update)}checked{/if} />
                        </div>
                      </td>
                      <td class="text-center">
                        <div class="form-check form-switch d-inline-flex justify-content-center m-0">
                          <input type="checkbox" class="form-check-input perm-chk perm-delete" name="permissions[{$mid}][delete]" value="1" {if !empty($perm.can_delete)}checked{/if} />
                        </div>
                      </td>
                      <td class="text-center">
                        <div class="form-check form-switch d-inline-flex justify-content-center m-0">
                          <input type="checkbox" class="form-check-input perm-chk perm-import" name="permissions[{$mid}][import]" value="1" {if !empty($perm.can_import)}checked{/if} />
                        </div>
                      </td>
                      <td class="text-center">
                        <div class="form-check form-switch d-inline-flex justify-content-center m-0">
                          <input type="checkbox" class="form-check-input perm-chk perm-export" name="permissions[{$mid}][export]" value="1" {if !empty($perm.can_export)}checked{/if} />
                        </div>
                      </td>
                    </tr>
                  {/foreach}
                {/foreach}
              </tbody>
            </table>
          </div>
        </div>
      </form>
    </div>
  </div>
</div>

</div>
</div>
</div>
</div>

<script>
$(document).ready(function() {
  $('#select_role_id').select2();
  $('#select_role_id').on('change', function() {
    window.location.href = './role-access.html?role_id=' + $(this).val();
  });

  function syncIndicators() {
    $('.module-perm-row').each(function() {
      var total = $(this).find('.perm-chk').length;
      var checked = $(this).find('.perm-chk:checked').length;
      $(this).find('.row-toggle').prop('checked', total > 0 && checked === total);
    });

    ['view', 'add', 'update', 'delete', 'import', 'export'].forEach(function(action) {
      var total = $('.perm-' + action).length;
      var checked = $('.perm-' + action + ':checked').length;
      $('.col-toggle[data-action="' + action + '"]').prop('checked', total > 0 && checked === total);
    });

    var allTotal = $('.perm-chk').length;
    var allChecked = $('.perm-chk:checked').length;
    $('#permSummaryBadge').text(allChecked + ' / ' + allTotal + ' Enabled');
  }

  syncIndicators();

  $(document).on('change', '.perm-chk', function() {
    syncIndicators();
  });

  $(document).on('change', '.row-toggle', function() {
    $(this).closest('tr').find('.perm-chk').prop('checked', $(this).is(':checked'));
    syncIndicators();
  });

  $(document).on('change', '.col-toggle', function() {
    var action = $(this).data('action');
    $('.perm-' + action).prop('checked', $(this).is(':checked'));
    syncIndicators();
  });

  $('#checkAllBtn').on('click', function() {
    $('.perm-chk').prop('checked', true);
    syncIndicators();
  });

  $('#uncheckAllBtn').on('click', function() {
    $('.perm-chk').prop('checked', false);
    syncIndicators();
  });

  var activeCategory = 'all';
  function filterMatrix() {
    var q = ($('#moduleSearch').val() || '').toLowerCase().trim();
    $('.module-perm-row').each(function() {
      var cat = $(this).data('category');
      var name = $(this).data('name') || '';
      var mkey = ($(this).data('module') || '').toLowerCase();
      var catOk = activeCategory === 'all' || cat === activeCategory;
      var qOk = q === '' || name.indexOf(q) !== -1 || mkey.indexOf(q) !== -1 || cat.toLowerCase().indexOf(q) !== -1;
      $(this).toggle(catOk && qOk);
    });

    $('.category-group-row').each(function() {
      var cat = $(this).data('category');
      var hasVisible = $('.module-perm-row[data-category="' + cat + '"]:visible').length > 0;
      $(this).toggle(hasVisible);
    });
  }

  $('#moduleSearch').on('input', filterMatrix);

  $(document).on('click', '.cat-pill', function() {
    $('.cat-pill').removeClass('active');
    $(this).addClass('active');
    activeCategory = $(this).data('category');
    filterMatrix();
  });

  $('#savePermissionsBtn').on('click', function() {
    $.ajax({
      url: './role/save_permissions',
      type: 'POST',
      dataType: 'json',
      data: $('#roleAccessForm').serialize(),
      success: function(res) {
        if (res.success == 1) {
          toaster('success', res.message);
        } else {
          toaster('error', res.message || 'Error saving permissions');
        }
      }
    });
  });
});
</script>

<link rel="stylesheet" href="public/css/attendance_sheet.css" />
<link rel="stylesheet" href="public/css/leave.css" />
<link rel="stylesheet" href="public/css/department.css" />
<style>
  .role-access-toolbar,
  .role-matrix-card {
    border-radius: 10px;
    border: 1px solid #e7ebf3 !important;
  }
  .cat-pill {
    border-radius: 20px;
    padding: 5px 14px;
    font-size: 12.5px;
    font-weight: 500;
    color: #475569;
    background: #f1f5f9;
    border: 1px solid transparent;
  }
  .cat-pill:hover {
    background: #e2e8f0;
    color: #1e293b;
  }
  .cat-pill.active {
    background: #5d87ff;
    color: #ffffff;
  }
  .role-matrix-scroll {
    max-height: calc(100vh - 320px);
    overflow-y: auto;
  }
  .role-matrix-table thead th {
    position: sticky;
    top: 0;
    z-index: 5;
    background: #f8fafc;
    color: #334155;
    font-size: 13px;
    font-weight: 600;
    padding: 13px 14px;
    border-bottom: 1px solid #e2e8f0;
  }
  .role-matrix-table tbody td {
    padding: 11px 14px;
    border-bottom: 1px solid #f1f5f9;
    font-size: 13.5px;
  }
  .category-group-row td {
    background: #f4f7ff !important;
    padding: 8px 14px !important;
    border-top: 1px solid #e2e8f0;
    border-bottom: 1px solid #e2e8f0;
  }
  .category-group-label {
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.04em;
    color: #5d87ff;
  }
  .role-matrix-table .form-check-input {
    cursor: pointer;
  }
  .role-matrix-table .form-switch .form-check-input {
    width: 2.3em;
    height: 1.2em;
  }
  .bg-light-primary { background-color: #ecf2ff; }
  .bg-light-secondary { background-color: #f1f5f9; }
  .bg-light-success { background-color: #e6fffa; }
  #roleAccessForm .select2-container {
    width: 100% !important;
  }
  #roleAccessForm .select2-container--default .select2-selection--single {
    display: flex;
    align-items: center;
    height: 40px;
    border-radius: 6px;
    border: 1px solid #dce1eb;
  }
  #roleAccessForm .select2-container--default .select2-selection--single .select2-selection__rendered {
    line-height: 38px;
    padding-left: 12px;
  }
  #roleAccessForm .select2-container--default .select2-selection--single .select2-selection__arrow {
    height: 38px;
    top: 1px;
  }
  .module-search-wrap {
    position: relative;
    width: 100%;
  }
  .module-search-icon {
    position: absolute;
    left: 12px;
    top: 50%;
    transform: translateY(-50%);
    color: #64748b;
    font-size: 16px;
    pointer-events: none;
  }
  .module-search-input {
    height: 40px !important;
    padding-left: 36px !important;
    border-radius: 6px !important;
    border: 1px solid #dce1eb !important;
    font-size: 13.5px;
    box-shadow: none !important;
  }
  .module-search-input:focus {
    border-color: #5d87ff !important;
  }
</style>
{include file="footer.tpl" }
