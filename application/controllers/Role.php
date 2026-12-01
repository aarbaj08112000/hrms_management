<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Role extends MY_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->require_role('admin_roles');
        $this->load->model('role_model');
    }

    /**
     * Role Master listing page.
     */
    public function index()
    {
        $data['roles'] = $this->role_model->get_roles(false);
        $data['role'] = $this->session->userdata('role');
        $data['no_data_message'] = '<div class="p-3 no-data-found-block"><img class="p-2" src="' .
            base_url() .
            'public/assets/images/images/no_data_found_new.png" height="150" width="150"><br> No role data found..!</div>';
        $this->smarty->view('role_master.tpl', $data);
    }

    /**
     * Fetch single role details for edit modal.
     */
    public function get_role_details()
    {
        $role_id = (int) $this->input->post('role_id');
        $role = $this->role_model->get_role_by_id($role_id);
        echo json_encode([
            'success' => !empty($role) ? 1 : 0,
            'data'    => $role,
        ]);
        exit;
    }

    /**
     * Add or update a role in Role Master.
     */
    public function save_role()
    {
        $post = $this->input->post();
        $role_id = isset($post['role_id']) ? (int) $post['role_id'] : 0;
        $role_name = trim((string) ($post['role_name'] ?? ''));
        $role_code = strtolower(trim((string) ($post['role_code'] ?? '')));
        $role_code = preg_replace('/[^a-z0-9_]+/', '_', $role_code);
        $role_code = trim((string) $role_code, '_');
        $description = trim((string) ($post['description'] ?? ''));
        $status = in_array(($post['status'] ?? 'Active'), ['Active', 'Inactive'], true) ? $post['status'] : 'Active';

        if ($role_name === '' || $role_code === '') {
            echo json_encode(['success' => 0, 'message' => 'Role Name and Role Code are required.']);
            exit;
        }

        if ($this->role_model->role_code_exists($role_code, $role_id)) {
            echo json_encode(['success' => 0, 'message' => 'Role Code already exists.']);
            exit;
        }

        $now = date('Y-m-d H:i:s');
        $user_id = (int) $this->session->userdata('employee_id');

        if ($role_id > 0) {
            $existing = $this->role_model->get_role_by_id($role_id);
            if (empty($existing)) {
                echo json_encode(['success' => 0, 'message' => 'Role not found.']);
                exit;
            }
            $update_data = [
                'role_name'    => $role_name,
                'description'  => $description,
                'status'       => $status,
                'updated_by'   => $user_id,
                'updated_date' => $now,
            ];
            // Keep system role_code immutable
            if ((int) $existing['is_system'] !== 1) {
                $update_data['role_code'] = $role_code;
            }
            $this->role_model->save_role($update_data, $role_id);
            echo json_encode(['success' => 1, 'message' => 'Role updated successfully.']);
            exit;
        }

        $insert_data = [
            'role_code'   => $role_code,
            'role_name'   => $role_name,
            'description' => $description,
            'company_id'  => (int) getCompanyId(),
            'is_system'   => 0,
            'status'      => $status,
            'added_by'    => $user_id,
            'added_date'  => $now,
        ];
        $new_id = $this->role_model->save_role($insert_data, 0);
        if ($new_id > 0) {
            echo json_encode(['success' => 1, 'message' => 'Role added successfully.']);
        } else {
            echo json_encode(['success' => 0, 'message' => 'Failed to add role.']);
        }
        exit;
    }

    /**
     * Delete a custom role.
     */
    public function delete_role()
    {
        $role_id = (int) $this->input->post('role_id');
        $deleted = $this->role_model->delete_role($role_id);
        if ($deleted) {
            echo json_encode(['success' => 1, 'message' => 'Role deleted successfully.']);
        } else {
            echo json_encode(['success' => 0, 'message' => 'System roles cannot be deleted or role not found.']);
        }
        exit;
    }

    /**
     * Role Access Management page (module x action matrix).
     */
    public function access_management()
    {
        $roles = $this->role_model->get_roles(false);
        $selected_role_id = (int) $this->input->get('role_id');
        if ($selected_role_id <= 0 && !empty($roles)) {
            $selected_role_id = (int) $roles[0]['role_id'];
        }

        $data['roles'] = $roles;
        $data['selected_role_id'] = $selected_role_id;
        $data['selected_role'] = $this->role_model->get_role_by_id($selected_role_id);
        $data['menu_tree'] = $this->role_model->get_menu_tree(true);
        $data['permissions'] = $this->role_model->get_role_permissions($selected_role_id);
        $data['role'] = $this->session->userdata('role');

        $this->smarty->view('role_access.tpl', $data);
    }

    /**
     * Save permissions matrix for a role.
     */
    public function save_permissions()
    {
        $role_id = (int) $this->input->post('role_id');
        $permissions = $this->input->post('permissions');
        if (!is_array($permissions)) {
            $permissions = [];
        }

        $role = $this->role_model->get_role_by_id($role_id);
        if (empty($role)) {
            echo json_encode(['success' => 0, 'message' => 'Invalid role selected.']);
            exit;
        }

        $user_id = (int) $this->session->userdata('employee_id');
        $saved = $this->role_model->save_role_permissions($role_id, $permissions, $user_id);

        if ($saved) {
            echo json_encode(['success' => 1, 'message' => 'Role permissions updated successfully.']);
        } else {
            echo json_encode(['success' => 0, 'message' => 'Failed to update role permissions.']);
        }
        exit;
    }

    /**
     * Menu Master listing page.
     */
    public function menu_management()
    {
        $data['menus'] = $this->role_model->get_all_menus();
        $data['parent_menus'] = $this->role_model->get_parent_menus();
        $data['role'] = $this->session->userdata('role');
        $data['no_data_message'] = '<div class="p-3 no-data-found-block"><img class="p-2" src="' .
            base_url() .
            'public/assets/images/images/no_data_found_new.png" height="150" width="150"><br> No menu data found..!</div>';
        $this->smarty->view('menu_master.tpl', $data);
    }

    /**
     * Fetch single menu details for edit modal.
     */
    public function get_menu_details()
    {
        $menu_id = (int) $this->input->post('menu_id');
        $menu = $this->role_model->get_menu_by_id($menu_id);
        echo json_encode([
            'success' => !empty($menu) ? 1 : 0,
            'data'    => $menu,
        ]);
        exit;
    }

    /**
     * Add or update a menu in menu_master.
     */
    public function save_menu()
    {
        $post = $this->input->post();
        $menu_id    = isset($post['menu_id']) ? (int) $post['menu_id'] : 0;
        $parent_id  = isset($post['parent_id']) ? (int) $post['parent_id'] : 0;
        $menu_name  = trim((string) ($post['menu_name'] ?? ''));
        $menu_key   = strtolower(trim((string) ($post['menu_key'] ?? '')));
        $menu_key   = preg_replace('/[^a-z0-9_]+/', '_', $menu_key);
        $menu_key   = trim((string) $menu_key, '_');
        $menu_url   = trim((string) ($post['menu_url'] ?? ''));
        $icon       = trim((string) ($post['icon'] ?? ''));
        $sort_order = isset($post['sort_order']) ? (int) $post['sort_order'] : 0;
        $status     = in_array(($post['status'] ?? 'Active'), ['Active', 'Inactive'], true) ? $post['status'] : 'Active';

        if ($menu_name === '' || $menu_key === '') {
            echo json_encode(['success' => 0, 'message' => 'Menu Name and Menu Key are required.']);
            exit;
        }

        if ($menu_id > 0 && $parent_id === $menu_id) {
            echo json_encode(['success' => 0, 'message' => 'A menu cannot be its own parent.']);
            exit;
        }

        if ($this->role_model->menu_key_exists($menu_key, $menu_id)) {
            echo json_encode(['success' => 0, 'message' => 'Menu Key already exists.']);
            exit;
        }

        $payload = [
            'parent_id'  => $parent_id,
            'menu_name'  => $menu_name,
            'menu_key'   => $menu_key,
            'menu_url'   => $menu_url,
            'icon'       => $icon,
            'sort_order' => $sort_order,
            'status'     => $status,
        ];

        $saved_id = $this->role_model->save_menu($payload, $menu_id);
        if ($saved_id > 0) {
            $msg = $menu_id > 0 ? 'Menu updated successfully.' : 'Menu added successfully.';
            echo json_encode(['success' => 1, 'message' => $msg]);
        } else {
            echo json_encode(['success' => 0, 'message' => 'Failed to save menu.']);
        }
        exit;
    }

    /**
     * Delete a menu (only if it has no child menus).
     */
    public function delete_menu()
    {
        $menu_id = (int) $this->input->post('menu_id');
        $deleted = $this->role_model->delete_menu($menu_id);
        if ($deleted) {
            echo json_encode(['success' => 1, 'message' => 'Menu deleted successfully.']);
        } else {
            echo json_encode(['success' => 0, 'message' => 'Cannot delete a parent menu that has child menus.']);
        }
        exit;
    }
}

