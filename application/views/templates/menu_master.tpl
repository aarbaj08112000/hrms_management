<div class="main-middle-container">
  <div class="sub-header att-sub-header">
    <div class="sub-header-left pull-left">
      <h3>Listing</h3>
    </div>
    <div class="sub-header-right pull-right">
      <div class="timesheet-summary icon-box">
        <div class="timesheet-summary-lst">
          <div class="dropdown grid-drop-down" title="Role Access">
            <a href="./role-access.html" class="btn btn-secondary top-btn-row" style="display:flex;align-items:center;justify-content:center;">
              <i class="ti ti-shield-lock" style="color: black"></i>
            </a>
          </div>
        </div>
        <div class="timesheet-summary-lst">
          <button type="button" class="btn btn-primary add-action" id="addMenuBtn">
            <i class="ti ti-plus"></i>
            <span>Add Menu</span>
          </button>
        </div>
      </div>
    </div>
  </div>

  <div class="inner-container" style="position: static; zoom: 1;">
    <div class="timesheet-container">
      <div class="custom-modal-content custom-content-table-with-fixed-column">
        <table width="100%" border="1" cellspacing="0" cellpadding="0" id="menu_master_table" class="table leave-list-table display" style="border-collapse: collapse;" border-color="#e1e1e1">
          <thead>
            <tr class="text-center">
              <th scope="col">Menu Name</th>
              <th scope="col">Parent Menu</th>
              <th scope="col">Menu Key</th>
              <th scope="col">URL</th>
              <th scope="col">Icon</th>
              <th scope="col">Order</th>
              <th scope="col">Status</th>
              <th scope="col">Action</th>
            </tr>
          </thead>
          <tbody id="leave_data_body" tabindex="5001" style="overflow: hidden; outline: none;">
            {if !empty($menus)}
              {foreach from=$menus item=m}
              <tr class="department-request-row">
                <td class="stitch-qv-cell" data-qv-type="auto" data-qv-title="Menu Details" data-qv-icon="ti ti-list-tree" data-qv-edit=".edit-menu-btn" data-qv-edit-label="Edit Menu">{if $m.parent_id == 0}<span style="font-family: var(--bs-body-font-family, 'Plus Jakarta Sans', sans-serif); font-weight: 600; color: #1b1b24;">{$m.menu_name}</span>{else}{$m.menu_name}{/if}</td>
                <td>{if $m.parent_id == 0}Parent{else}{$m.parent_name|default:'--'}{/if}</td>
                <td>{$m.menu_key}</td>
                <td>{display_no_character($m.menu_url)}</td>
                <td>{if !empty($m.icon)}<i class="{$m.icon}"></i> <small class="text-muted">{$m.icon}</small>{else}--{/if}</td>
                <td>{$m.sort_order}</td>
                <td>{$m.status}</td>
                <td>
                  <span class="edit-menu-btn me-2 text-secondary cursor" data-id="{$m.menu_id}" title="Edit Menu">
                    <i class="la-edit ti ti-edit"></i>
                  </span>
                  <span class="delete-menu-btn text-danger cursor" data-id="{$m.menu_id}" title="Delete Menu">
                    <i class="ti ti-trash"></i>
                  </span>
                </td>
              </tr>
              {/foreach}
            {/if}
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>

<!-- Add/Edit Menu Side Drawer Modal -->
<div class="modal fade leave-popup-block" id="menuModal" aria-hidden="true" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="menuModalTitle">Add Menu</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <form id="menuForm" action="javascript:void(0)" method="post">
        <div class="modal-body">
          <div class="main-content">
            <div class="card mb-3 leave-box">
              <div class="row g-0 m-3">
                <input type="hidden" name="menu_id" id="menu_id" value="0" />
                <div class="mb-3">
                  <label for="parent_id" class="form-label">Parent Menu</label>
                  <select class="form-select" name="parent_id" id="parent_id">
                    <option value="0">None (Top-Level Parent)</option>
                    {foreach from=$parent_menus item=pm}
                      <option value="{$pm.menu_id}">{$pm.menu_name}</option>
                    {/foreach}
                  </select>
                </div>
                <div class="mb-3">
                  <label for="menu_name" class="form-label">Menu Name <span class="text-danger">*</span></label>
                  <input type="text" class="form-control" name="menu_name" id="menu_name" placeholder="Enter Menu Name" required />
                </div>
                <div class="mb-3">
                  <label for="menu_key" class="form-label">Menu Key <span class="text-danger">*</span></label>
                  <input type="text" class="form-control" name="menu_key" id="menu_key" placeholder="e.g. menu_master" required />
                </div>
                <div class="mb-3">
                  <label for="menu_url" class="form-label">Menu URL</label>
                  <input type="text" class="form-control" name="menu_url" id="menu_url" placeholder="e.g. ./menu-management.html" />
                </div>
                <div class="mb-3">
                  <label for="icon" class="form-label">Icon Class (Tabler)</label>
                  <input type="text" class="form-control" name="icon" id="icon" placeholder="e.g. ti ti-list-tree" />
                </div>
                <div class="mb-3">
                  <label for="sort_order" class="form-label">Sort Order</label>
                  <input type="number" class="form-control" name="sort_order" id="sort_order" value="1" min="0" />
                </div>
                <div class="mb-3">
                  <label for="menu_status" class="form-label">Status</label>
                  <select class="form-select" name="status" id="menu_status">
                    <option value="Active">Active</option>
                    <option value="Inactive">Inactive</option>
                  </select>
                </div>
              </div>
            </div>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
          <button type="submit" class="btn btn-primary">Submit</button>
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
  var no_data_message = {{$no_data_message|json_encode}};
  $(document).ready(function() {
    var menuModal = new bootstrap.Modal(document.getElementById('menuModal'));
    $('#parent_id, #menu_status').select2({
      dropdownParent: $('#menuModal')
    });

    if ($.fn.DataTable) {
      $('#menu_master_table').DataTable({
        dom: 'Bfrtilp',
        searching: true,
        scrollX: true,
        scrollY: true,
        bScrollCollapse: true,
        ordering: false,
        language: {
          loadingRecords: '&nbsp;',
          processing: '<div class="spinner"></div>',
          emptyTable: no_data_message,
          paginate: {
            first: '<<',
            last: '>>',
            next: '>',
            previous: '<',
          },
        },
      });
      $('.dataTables_length')
        .find('label')
        .contents()
        .filter(function () {
          return this.nodeType === 3;
        })
        .remove();
    }

    $('#menu_name').on('input', function() {
      if ($('#menu_id').val() == '0') {
        var key = $(this).val().toLowerCase().replace(/[^a-z0-9]+/g, '_').replace(/^_+|_+$/g, '');
        $('#menu_key').val(key);
      }
    });

    $('#addMenuBtn').on('click', function() {
      $('#menuForm')[0].reset();
      $('#menu_id').val('0');
      $('#parent_id').val('0').trigger('change');
      $('#menu_status').val('Active').trigger('change');
      $('#sort_order').val('1');
      $('#menuModalTitle').text('Add Menu');
      menuModal.show();
    });

    $(document).on('click', '.edit-menu-btn', function() {
      var menuId = $(this).data('id');
      $.ajax({
        url: './role/get_menu_details',
        type: 'POST',
        dataType: 'json',
        data: { menu_id: menuId },
        success: function(res) {
          if (res.success == 1 && res.data) {
            $('#menu_id').val(res.data.menu_id);
            $('#parent_id').val(res.data.parent_id).trigger('change');
            $('#menu_name').val(res.data.menu_name);
            $('#menu_key').val(res.data.menu_key);
            $('#menu_url').val(res.data.menu_url);
            $('#icon').val(res.data.icon);
            $('#sort_order').val(res.data.sort_order);
            $('#menu_status').val(res.data.status).trigger('change');
            $('#menuModalTitle').text('Update Menu');
            menuModal.show();
          }
        }
      });
    });

    $('#menuForm').on('submit', function(e) {
      e.preventDefault();
      $.ajax({
        url: './role/save_menu',
        type: 'POST',
        dataType: 'json',
        data: $(this).serialize(),
        success: function(res) {
          if (res.success == 1) {
            toaster('success', res.message);
            setTimeout(function() { location.reload(); }, 1000);
          } else {
            toaster('error', res.message || 'Error saving menu');
          }
        }
      });
    });

    $(document).on('click', '.delete-menu-btn', function() {
      var menuId = $(this).data('id');
      Swal.fire({
        title: 'Delete Menu',
        text: 'Are you sure you want to delete this menu?',
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Yes, delete it!'
      }).then(function(result) {
        if (result.isConfirmed) {
          $.ajax({
            url: './role/delete_menu',
            type: 'POST',
            dataType: 'json',
            data: { menu_id: menuId },
            success: function(res) {
              if (res.success == 1) {
                toaster('success', res.message);
                setTimeout(function() { location.reload(); }, 1000);
              } else {
                toaster('error', res.message || 'Could not delete menu');
              }
            }
          });
        }
      });
    });
  });
</script>

<link rel="stylesheet" href="public/css/attendance_sheet.css" />
<link rel="stylesheet" href="public/css/leave.css" />
<link rel="stylesheet" href="public/css/department.css" />
{include file="footer.tpl" }

