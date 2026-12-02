<div class="main-middle-container">
  <div class="sub-header att-sub-header">
    <div class="sub-header-left pull-left">
      <h3>Listing</h3>
    </div>
    <div class="sub-header-right pull-right">
      <div class="timesheet-summary icon-box">
        <div class="timesheet-summary-lst">
          <div class="dropdown grid-drop-down" title="Access Matrix">
            <a href="./role-access.html" class="btn btn-secondary top-btn-row" style="display:flex;align-items:center;justify-content:center;">
              <i class="ti ti-shield-lock" style="color: black"></i>
            </a>
          </div>
        </div>
        <div class="timesheet-summary-lst">
          <button type="button" class="btn btn-primary add-action" id="addRoleBtn">
            <i class="ti ti-plus"></i>
            <span>Add Role</span>
          </button>
        </div>
      </div>
    </div>
  </div>

  <div class="inner-container" style="position: static; zoom: 1;">
    <div class="timesheet-container">
      <div class="custom-modal-content custom-content-table-with-fixed-column">
        <table width="100%" border="1" cellspacing="0" cellpadding="0" id="role_master_table" class="table leave-list-table display" style="border-collapse: collapse;" border-color="#e1e1e1">
          <thead>
            <tr class="text-center">
              <th scope="col">Role Name</th>
              <th scope="col">Role Code</th>
              <th scope="col">Description</th>
              <th scope="col">Type</th>
              <th scope="col">Status</th>
              <th scope="col">Action</th>
            </tr>
          </thead>
          <tbody id="leave_data_body" tabindex="5001" style="overflow: hidden; outline: none;">
            {if !empty($roles)}
              {foreach from=$roles item=r}
              <tr class="department-request-row">
                <td class="stitch-qv-cell" data-qv-type="auto" data-qv-title="Role Details" data-qv-icon="ti ti-user-shield" data-qv-edit=".edit-role-btn" data-qv-edit-label="Edit Role">{$r.role_name}</td>
                <td>{$r.role_code}</td>
                <td>{display_no_character($r.description)}</td>
                <td>
                  {if $r.is_system == 1}
                    System
                  {else}
                    Custom
                  {/if}
                </td>
                <td>{$r.status}</td>
                <td>
                  <a href="./role-access.html?role_id={$r.role_id}" class="me-2 text-secondary cursor" title="Manage Access">
                    <i class="ti ti-shield-lock"></i>
                  </a>
                  <span class="edit-role-btn me-2 text-secondary cursor" data-id="{$r.role_id}" title="Edit Role">
                    <i class="la-edit ti ti-edit"></i>
                  </span>
                  {if $r.is_system != 1}
                  <span class="delete-role-btn text-danger cursor" data-id="{$r.role_id}" title="Delete Role">
                    <i class="ti ti-trash"></i>
                  </span>
                  {/if}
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

<!-- Add/Edit Role Modal -->
<div class="modal fade leave-popup-block" id="roleModal" aria-hidden="true" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="roleModalTitle">Role</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <form id="roleForm" action="javascript:void(0)" method="post">
        <div class="modal-body">
          <div class="main-content">
            <div class="card mb-3 leave-box">
              <div class="row g-0 m-3">
                <input type="hidden" name="role_id" id="role_id" value="0" />
                <div class="mb-3">
                  <label for="role_name" class="form-label">Role Name</label>
                  <input type="text" class="form-control" name="role_name" id="role_name" placeholder="Enter Role Name" required />
                </div>
                <div class="mb-3">
                  <label for="role_code" class="form-label">Role Code</label>
                  <input type="text" class="form-control" name="role_code" id="role_code" placeholder="Enter Role Code" required />
                </div>
                <div class="mb-3">
                  <label for="description" class="form-label">Description</label>
                  <textarea class="form-control" name="description" id="description" rows="2" placeholder="Enter Description"></textarea>
                </div>
                <div class="mb-3">
                  <label for="role_status" class="form-label">Status</label>
                  <select class="form-select" name="status" id="role_status">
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
    var roleModal = new bootstrap.Modal(document.getElementById('roleModal'));
    $('#role_status').select2({
      dropdownParent: $('#roleModal')
    });

    if ($.fn.DataTable) {
      $('#role_master_table').DataTable({
        dom: 'Bfrtilp',
        searching: true,
        scrollX: true,
        scrollY: true,
        bScrollCollapse: true,
        columnDefs: [{ sortable: false, targets: 5 }],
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

    $('#role_name').on('input', function() {
      if ($('#role_id').val() == '0') {
        var code = $(this).val().toLowerCase().replace(/[^a-z0-9]+/g, '_').replace(/^_+|_+$/g, '');
        $('#role_code').val(code);
      }
    });

    $('#addRoleBtn').on('click', function() {
      $('#roleForm')[0].reset();
      $('#role_id').val('0');
      $('#role_code').prop('readonly', false);
      $('#role_status').val('Active').trigger('change');
      $('#roleModalTitle').text('Add Role');
      roleModal.show();
    });

    $(document).on('click', '.edit-role-btn', function() {
      var roleId = $(this).data('id');
      $.ajax({
        url: './role/get_role_details',
        type: 'POST',
        dataType: 'json',
        data: { role_id: roleId },
        success: function(res) {
          if (res.success == 1 && res.data) {
            $('#role_id').val(res.data.role_id);
            $('#role_name').val(res.data.role_name);
            $('#role_code').val(res.data.role_code).prop('readonly', res.data.is_system == 1);
            $('#description').val(res.data.description);
            $('#role_status').val(res.data.status).trigger('change');
            $('#roleModalTitle').text('Update Role');
            roleModal.show();
          }
        }
      });
    });

    $('#roleForm').on('submit', function(e) {
      e.preventDefault();
      $.ajax({
        url: './role/save_role',
        type: 'POST',
        dataType: 'json',
        data: $(this).serialize(),
        success: function(res) {
          if (res.success == 1) {
            toaster('success', res.message);
            setTimeout(function() { location.reload(); }, 1000);
          } else {
            toaster('error', res.message || 'Error saving role');
          }
        }
      });
    });

    $(document).on('click', '.delete-role-btn', function() {
      var roleId = $(this).data('id');
      Swal.fire({
        title: 'Delete Role',
        text: 'Are you sure you want to delete this role?',
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Yes, delete it!'
      }).then(function(result) {
        if (result.isConfirmed) {
          $.ajax({
            url: './role/delete_role',
            type: 'POST',
            dataType: 'json',
            data: { role_id: roleId },
            success: function(res) {
              if (res.success == 1) {
                toaster('success', res.message);
                setTimeout(function() { location.reload(); }, 1000);
              } else {
                toaster('error', res.message || 'Could not delete role');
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
<style>
  #roleModal .select2-container--default .select2-selection--single {
    display: flex;
    align-items: center;
    height: 40px;
  }
  #roleModal .select2-container--default .select2-selection--single .select2-selection__rendered {
    line-height: 38px;
    padding-left: 12px;
  }
  #roleModal .select2-container--default .select2-selection--single .select2-selection__arrow {
    height: 38px;
    top: 1px;
  }
</style>
{include file="footer.tpl" }
