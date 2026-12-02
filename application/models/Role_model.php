<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Role_model extends CI_Model
{
    private static $tables_checked = false;

    public function __construct()
    {
        parent::__construct();
        $this->ensure_tables_exist();
    }

    /**
     * Auto-creates role_master, menu_master & role_access_permissions tables and seeds defaults.
     */
    public function ensure_tables_exist()
    {
        if (self::$tables_checked) {
            return;
        }
        self::$tables_checked = true;

        $this->db->query("CREATE TABLE IF NOT EXISTS `role_master` (
            `role_id` int(11) NOT NULL AUTO_INCREMENT,
            `role_code` varchar(50) NOT NULL,
            `role_name` varchar(100) NOT NULL,
            `description` varchar(255) DEFAULT NULL,
            `company_id` int(11) NOT NULL DEFAULT 0,
            `is_system` tinyint(1) NOT NULL DEFAULT 0,
            `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
            `added_by` int(11) DEFAULT NULL,
            `added_date` datetime DEFAULT NULL,
            `updated_by` int(11) DEFAULT NULL,
            `updated_date` datetime DEFAULT NULL,
            PRIMARY KEY (`role_id`),
            UNIQUE KEY `uniq_role_code` (`role_code`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci");

        $this->db->query("CREATE TABLE IF NOT EXISTS `menu_master` (
            `menu_id` int(11) NOT NULL AUTO_INCREMENT,
            `parent_id` int(11) NOT NULL DEFAULT 0,
            `menu_name` varchar(100) NOT NULL,
            `menu_key` varchar(100) NOT NULL,
            `menu_url` varchar(255) DEFAULT NULL,
            `icon` varchar(100) DEFAULT NULL,
            `sort_order` int(11) NOT NULL DEFAULT 0,
            `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
            PRIMARY KEY (`menu_id`),
            UNIQUE KEY `uniq_menu_key` (`menu_key`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci");

        $this->db->query("CREATE TABLE IF NOT EXISTS `role_access_permissions` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `role_id` int(11) NOT NULL,
            `menu_id` int(11) NOT NULL DEFAULT 0,
            `module_key` varchar(100) NOT NULL,
            `can_view` tinyint(1) NOT NULL DEFAULT 0,
            `can_add` tinyint(1) NOT NULL DEFAULT 0,
            `can_update` tinyint(1) NOT NULL DEFAULT 0,
            `can_delete` tinyint(1) NOT NULL DEFAULT 0,
            `can_import` tinyint(1) NOT NULL DEFAULT 0,
            `can_export` tinyint(1) NOT NULL DEFAULT 0,
            `updated_by` int(11) DEFAULT NULL,
            `updated_date` datetime DEFAULT NULL,
            PRIMARY KEY (`id`),
            UNIQUE KEY `uniq_role_module` (`role_id`,`module_key`),
            KEY `idx_role_menu` (`role_id`,`menu_id`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci");

        // Upgrade existing role_access_permissions table if menu_id column is missing
        $col_check = $this->db->query("SHOW COLUMNS FROM `role_access_permissions` LIKE 'menu_id'");
        if (is_object($col_check) && $col_check->num_rows() === 0) {
            $this->db->query("ALTER TABLE `role_access_permissions` ADD COLUMN `menu_id` int(11) NOT NULL DEFAULT 0 AFTER `role_id`, ADD KEY `idx_role_menu` (`role_id`,`menu_id`)");
        }

        if ((int) $this->db->count_all('role_master') === 0) {
            $now = date('Y-m-d H:i:s');
            $defaults = [
                ['role_code' => 'super_admin', 'role_name' => 'Super Admin', 'description' => 'Full system access across all companies and modules', 'company_id' => 0, 'is_system' => 1, 'status' => 'Active', 'added_date' => $now],
                ['role_code' => 'admin',       'role_name' => 'Admin',       'description' => 'Company-level administrator with HR & payroll management access', 'company_id' => 0, 'is_system' => 1, 'status' => 'Active', 'added_date' => $now],
                ['role_code' => 'manager',     'role_name' => 'Manager',     'description' => 'Team manager with approval and attendance oversight access', 'company_id' => 0, 'is_system' => 1, 'status' => 'Active', 'added_date' => $now],
                ['role_code' => 'employee',    'role_name' => 'Employee',    'description' => 'Standard employee self-service access', 'company_id' => 0, 'is_system' => 1, 'status' => 'Active', 'added_date' => $now],
            ];
            $this->db->insert_batch('role_master', $defaults);
        }

        if ((int) $this->db->count_all('menu_master') === 0) {
            $this->seed_default_menus();
        } else {
            // Ensure Menu Master entry exists under Settings for already-seeded DBs
            $exists = $this->db->where('menu_key', 'menu_master')->count_all_results('menu_master');
            if ($exists === 0) {
                $settings_parent = $this->db->where('menu_key', 'settings_group')->get('menu_master')->row_array();
                if (!empty($settings_parent)) {
                    $this->db->insert('menu_master', [
                        'parent_id'  => (int) $settings_parent['menu_id'],
                        'menu_name'  => 'Menu Master',
                        'menu_key'   => 'menu_master',
                        'menu_url'   => './menu-management.html',
                        'icon'       => 'ti ti-list-tree',
                        'sort_order' => 4,
                        'status'     => 'Active',
                    ]);
                }
            }
        }

        $this->sync_role_permissions_with_menus();
    }

    private function seed_default_menus()
    {
        $structure = [
            [
                'menu_name' => 'Home', 'menu_key' => 'home_group', 'icon' => 'ti ti-home', 'sort_order' => 1,
                'children' => [
                    ['menu_name' => 'Dashboard', 'menu_key' => 'dashboard', 'menu_url' => 'home.html', 'icon' => 'ti ti-layout-dashboard', 'sort_order' => 1],
                ],
            ],
            [
                'menu_name' => 'Master', 'menu_key' => 'master_group', 'icon' => 'ti ti-database', 'sort_order' => 2,
                'children' => [
                    ['menu_name' => 'Companies',    'menu_key' => 'company',        'menu_url' => 'company.html',          'icon' => 'ti ti-building-skyscraper', 'sort_order' => 1],
                    ['menu_name' => 'Department',   'menu_key' => 'department',     'menu_url' => 'department.html',       'icon' => 'ti ti-sitemap',             'sort_order' => 2],
                    ['menu_name' => 'Designation',  'menu_key' => 'designation',    'menu_url' => 'designation.html',      'icon' => 'ti ti-id-badge-2',          'sort_order' => 3],
                    ['menu_name' => 'Bank',         'menu_key' => 'bank',           'menu_url' => 'bank-listing.html',     'icon' => 'ti ti-building-bank',       'sort_order' => 4],
                    ['menu_name' => 'Shift Master', 'menu_key' => 'shift',          'menu_url' => 'shift-management.html', 'icon' => 'ti ti-clock',               'sort_order' => 5],
                    ['menu_name' => 'Shift Groups', 'menu_key' => 'employee_shift', 'menu_url' => 'employee-shift.html',   'icon' => 'ti ti-users-group',         'sort_order' => 6],
                ],
            ],
            [
                'menu_name' => 'Salary', 'menu_key' => 'salary_group', 'icon' => 'ti ti-wallet', 'sort_order' => 3,
                'children' => [
                    ['menu_name' => 'Salary Component', 'menu_key' => 'salary_component', 'menu_url' => 'salary-component.html', 'icon' => 'ti ti-coins',        'sort_order' => 1],
                    ['menu_name' => 'Salary Structure', 'menu_key' => 'salary_structure', 'menu_url' => 'salary-structure.html', 'icon' => 'ti ti-file-invoice', 'sort_order' => 2],
                ],
            ],
            [
                'menu_name' => 'User', 'menu_key' => 'user_group', 'icon' => 'ti ti-users', 'sort_order' => 4,
                'children' => [
                    ['menu_name' => 'Profile',          'menu_key' => 'profile',  'menu_url' => 'employee-details.html', 'icon' => 'ti ti-user',  'sort_order' => 1],
                    ['menu_name' => 'Employee Listing', 'menu_key' => 'employee', 'menu_url' => 'employee-list.html',    'icon' => 'ti ti-users', 'sort_order' => 2],
                ],
            ],
            [
                'menu_name' => 'Leave', 'menu_key' => 'leave_group', 'icon' => 'ti ti-calendar-off', 'sort_order' => 5,
                'children' => [
                    ['menu_name' => 'Leave',            'menu_key' => 'leave',            'menu_url' => 'leave-list.html',            'icon' => 'ti ti-plane-departure', 'sort_order' => 1],
                    ['menu_name' => 'Leave Management', 'menu_key' => 'leave_management', 'menu_url' => 'leave-management-list.html', 'icon' => 'ti ti-calendar-user',   'sort_order' => 2],
                    ['menu_name' => 'Leave Allocation', 'menu_key' => 'leave_allocation', 'menu_url' => 'leave-allocation.html',      'icon' => 'ti ti-calendar-plus',   'sort_order' => 3],
                ],
            ],
            [
                'menu_name' => 'Combo off', 'menu_key' => 'combo_off_group', 'icon' => 'ti ti-clock', 'sort_order' => 6,
                'children' => [
                    ['menu_name' => 'Combo Off Request', 'menu_key' => 'combo_off_request', 'menu_url' => 'combo-off-request.html', 'icon' => 'ti ti-hourglass',    'sort_order' => 1],
                    ['menu_name' => 'Combo Off',         'menu_key' => 'combo_off',         'menu_url' => 'combo-off.html',         'icon' => 'ti ti-clock-hour-4', 'sort_order' => 2],
                ],
            ],
            [
                'menu_name' => 'Holiday', 'menu_key' => 'holiday_group', 'icon' => 'ti ti-sun', 'sort_order' => 7,
                'children' => [
                    ['menu_name' => 'Holiday',            'menu_key' => 'holiday',            'menu_url' => 'holiday.html',            'icon' => 'ti ti-sun',          'sort_order' => 1],
                    ['menu_name' => 'Holiday Management', 'menu_key' => 'holiday_management', 'menu_url' => 'holiday-management.html', 'icon' => 'ti ti-calendar-cog', 'sort_order' => 2],
                ],
            ],
            [
                'menu_name' => 'Attendance', 'menu_key' => 'attendance_group', 'icon' => 'ti ti-calendar-check', 'sort_order' => 8,
                'children' => [
                    ['menu_name' => 'Time Sheet',            'menu_key' => 'attendance',            'menu_url' => 'attendance-sheet.html',      'icon' => 'ti ti-clock-hour-4',   'sort_order' => 1],
                    ['menu_name' => 'Attendance In Out',     'menu_key' => 'attendance_in_out',     'menu_url' => 'attendance.html',            'icon' => 'ti ti-calendar-time',  'sort_order' => 2],
                    ['menu_name' => 'Attendance Correction', 'menu_key' => 'attendance_correction', 'menu_url' => 'attendance-correction.html', 'icon' => 'ti ti-calendar-check', 'sort_order' => 3],
                ],
            ],
            [
                'menu_name' => 'Settings', 'menu_key' => 'settings_group', 'icon' => 'ti ti-settings', 'sort_order' => 9,
                'children' => [
                    ['menu_name' => 'Company Settings', 'menu_key' => 'company_settings', 'menu_url' => 'company-settings',    'icon' => 'ti ti-settings',    'sort_order' => 1],
                    ['menu_name' => 'Role Master',      'menu_key' => 'role_master',      'menu_url' => 'role-management.html', 'icon' => 'ti ti-user-shield', 'sort_order' => 2],
                    ['menu_name' => 'Role Access',      'menu_key' => 'role_access',      'menu_url' => 'role-access.html',     'icon' => 'ti ti-shield-lock', 'sort_order' => 3],
                    ['menu_name' => 'Menu Master',      'menu_key' => 'menu_master',      'menu_url' => 'menu-management.html', 'icon' => 'ti ti-list-tree',   'sort_order' => 4],
                ],
            ],
        ];

        foreach ($structure as $parent) {
            $this->db->insert('menu_master', [
                'parent_id'  => 0,
                'menu_name'  => $parent['menu_name'],
                'menu_key'   => $parent['menu_key'],
                'menu_url'   => '',
                'icon'       => '',
                'sort_order' => $parent['sort_order'],
                'status'     => 'Active',
            ]);
            $parent_id = (int) $this->db->insert_id();
            foreach ($parent['children'] as $child) {
                $this->db->insert('menu_master', [
                    'parent_id'  => $parent_id,
                    'menu_name'  => $child['menu_name'],
                    'menu_key'   => $child['menu_key'],
                    'menu_url'   => $child['menu_url'],
                    'icon'       => $child['icon'],
                    'sort_order' => $child['sort_order'],
                    'status'     => 'Active',
                ]);
            }
        }
    }

    /**
     * Ensures every child menu in menu_master has a permission row (with menu_id) per role.
     */
    private function sync_role_permissions_with_menus()
    {
        $roles = $this->get_roles();
        $child_menus = $this->get_child_menus();
        if (empty($roles) || empty($child_menus)) {
            return;
        }

        // Backfill menu_id on any legacy rows that only had module_key
        $this->db->query("UPDATE `role_access_permissions` rap
            INNER JOIN `menu_master` mm ON mm.menu_key = rap.module_key
            SET rap.menu_id = mm.menu_id
            WHERE rap.menu_id = 0");

        $now = date('Y-m-d H:i:s');
        $employee_self = ['dashboard', 'profile', 'leave', 'combo_off', 'holiday', 'attendance', 'attendance_in_out'];
        $manager_self  = ['dashboard', 'profile', 'employee', 'leave', 'combo_off', 'holiday', 'attendance', 'attendance_in_out', 'attendance_correction'];

        foreach ($roles as $role) {
            $role_id = (int) $role['role_id'];
            $code = strtolower($role['role_code']);

            $existing = $this->db->select('menu_id, module_key')
                ->from('role_access_permissions')
                ->where('role_id', $role_id)
                ->get()
                ->result_array();
            $existing_menu_ids = array_map('intval', array_column($existing, 'menu_id'));
            $existing_keys     = array_column($existing, 'module_key');

            foreach ($child_menus as $menu) {
                $mid = (int) $menu['menu_id'];
                $mkey = $menu['menu_key'];
                if (in_array($mid, $existing_menu_ids, true) || in_array($mkey, $existing_keys, true)) {
                    continue;
                }

                $view = $add = $update = $delete = $import = $export = 0;
                if ($code === 'super_admin') {
                    $view = $add = $update = $delete = $import = $export = 1;
                } elseif ($code === 'admin') {
                    if ($mkey !== 'company_settings') {
                        $view = $add = $update = $delete = $import = $export = 1;
                    }
                } elseif ($code === 'manager') {
                    if (in_array($mkey, $manager_self, true)) {
                        $view = 1;
                        if (in_array($mkey, ['leave', 'combo_off', 'attendance_correction'], true)) {
                            $add = $update = 1;
                        }
                        if ($mkey === 'attendance') {
                            $export = 1;
                        }
                    }
                } elseif ($code === 'employee') {
                    if (in_array($mkey, $employee_self, true)) {
                        $view = 1;
                        if (in_array($mkey, ['leave', 'combo_off'], true)) {
                            $add = 1;
                        }
                    }
                }

                $this->db->insert('role_access_permissions', [
                    'role_id'      => $role_id,
                    'menu_id'      => $mid,
                    'module_key'   => $mkey,
                    'can_view'     => $view,
                    'can_add'      => $add,
                    'can_update'   => $update,
                    'can_delete'   => $delete,
                    'can_import'   => $import,
                    'can_export'   => $export,
                    'updated_date' => $now,
                ]);
            }
        }
    }

    public function get_child_menus($active_only = true)
    {
        $this->db->from('menu_master');
        $this->db->where('parent_id >', 0);
        if ($active_only) {
            $this->db->where('status', 'Active');
        }
        $this->db->order_by('sort_order', 'ASC');
        $res = $this->db->get();
        return is_object($res) ? $res->result_array() : [];
    }

    /**
     * Returns full parent-child menu tree from menu_master.
     */
    public function get_menu_tree($active_only = true)
    {
        $this->db->from('menu_master');
        if ($active_only) {
            $this->db->where('status', 'Active');
        }
        $this->db->order_by('parent_id', 'ASC');
        $this->db->order_by('sort_order', 'ASC');
        $res = $this->db->get();
        $rows = is_object($res) ? $res->result_array() : [];

        $parents = [];
        $children_by_parent = [];
        foreach ($rows as $row) {
            $pid = (int) $row['parent_id'];
            if ($pid === 0) {
                $row['children'] = [];
                $parents[(int) $row['menu_id']] = $row;
            } else {
                $children_by_parent[$pid][] = $row;
            }
        }

        foreach ($parents as $pid => $parent) {
            $parents[$pid]['children'] = $children_by_parent[$pid] ?? [];
        }

        return array_values($parents);
    }

    /**
     * Returns dynamic sidebar menu tree filtered by role's can_view permission.
     */
    public function get_sidebar_menu_for_role($role_code = '')
    {
        $tree = $this->get_menu_tree(true);
        $code = strtolower(trim((string) $role_code));
        if ($code === 'super_admin') {
            return $tree;
        }

        $perms = $this->get_permissions_map_by_role_code($code);
        $filtered = [];
        foreach ($tree as $parent) {
            $visible_children = [];
            foreach ($parent['children'] as $child) {
                $mkey = $child['menu_key'];
                if (!empty($perms[$mkey]['view'])) {
                    $visible_children[] = $child;
                }
            }
            if (!empty($visible_children)) {
                $parent['children'] = $visible_children;
                $filtered[] = $parent;
            }
        }
        return $filtered;
    }

    public function get_roles($active_only = false)
    {
        $this->db->select('*');
        $this->db->from('role_master');
        if ($active_only) {
            $this->db->where('status', 'Active');
        }
        $this->db->order_by('is_system', 'DESC');
        $this->db->order_by('role_id', 'ASC');
        $res = $this->db->get();
        return is_object($res) ? $res->result_array() : [];
    }

    public function get_role_by_id($role_id = 0)
    {
        $this->db->from('role_master');
        $this->db->where('role_id', (int) $role_id);
        $res = $this->db->get();
        return is_object($res) ? $res->row_array() : [];
    }

    public function get_role_by_code($role_code = '')
    {
        $this->db->from('role_master');
        $this->db->where('role_code', strtolower(trim((string) $role_code)));
        $res = $this->db->get();
        return is_object($res) ? $res->row_array() : [];
    }

    public function role_code_exists($role_code, $exclude_id = 0)
    {
        $this->db->from('role_master');
        $this->db->where('role_code', $role_code);
        if ((int) $exclude_id > 0) {
            $this->db->where('role_id !=', (int) $exclude_id);
        }
        return $this->db->count_all_results() > 0;
    }

    public function save_role($data, $role_id = 0)
    {
        if ((int) $role_id > 0) {
            $this->db->where('role_id', (int) $role_id);
            $this->db->update('role_master', $data);
            return (int) $role_id;
        }
        $this->db->insert('role_master', $data);
        $new_id = (int) $this->db->insert_id();
        $this->sync_role_permissions_with_menus();
        return $new_id;
    }

    public function delete_role($role_id = 0)
    {
        $role = $this->get_role_by_id($role_id);
        if (empty($role) || (int) $role['is_system'] === 1) {
            return false;
        }
        $this->db->where('role_id', (int) $role_id);
        $this->db->delete('role_access_permissions');

        $this->db->where('role_id', (int) $role_id);
        $this->db->delete('role_master');
        return $this->db->affected_rows() > 0;
    }

    /**
     * Returns permissions for a role keyed by menu_id.
     */
    public function get_role_permissions($role_id = 0)
    {
        $this->db->from('role_access_permissions');
        $this->db->where('role_id', (int) $role_id);
        $res = $this->db->get();
        $rows = is_object($res) ? $res->result_array() : [];
        $mapped = [];
        foreach ($rows as $row) {
            $mapped[(int) $row['menu_id']] = $row;
        }
        return $mapped;
    }

    /**
     * Saves role permissions keyed by menu_id from menu_master.
     */
    public function save_role_permissions($role_id, $permissions_input = [], $updated_by = 0)
    {
        $role_id = (int) $role_id;
        if ($role_id <= 0) {
            return false;
        }
        $child_menus = $this->get_child_menus(true);
        $now = date('Y-m-d H:i:s');

        $this->db->where('role_id', $role_id);
        $this->db->delete('role_access_permissions');

        $insert_rows = [];
        foreach ($child_menus as $menu) {
            $mid = (int) $menu['menu_id'];
            $p = isset($permissions_input[$mid]) && is_array($permissions_input[$mid]) ? $permissions_input[$mid] : [];
            $insert_rows[] = [
                'role_id'      => $role_id,
                'menu_id'      => $mid,
                'module_key'   => $menu['menu_key'],
                'can_view'     => !empty($p['view']) ? 1 : 0,
                'can_add'      => !empty($p['add']) ? 1 : 0,
                'can_update'   => !empty($p['update']) ? 1 : 0,
                'can_delete'   => !empty($p['delete']) ? 1 : 0,
                'can_import'   => !empty($p['import']) ? 1 : 0,
                'can_export'   => !empty($p['export']) ? 1 : 0,
                'updated_by'   => (int) $updated_by,
                'updated_date' => $now,
            ];
        }

        if (!empty($insert_rows)) {
            $this->db->insert_batch('role_access_permissions', $insert_rows);
        }
        return true;
    }

    public function get_permissions_map_by_role_code($role_code = '')
    {
        $role = $this->get_role_by_code($role_code);
        if (empty($role)) {
            return [];
        }

        $this->db->select('rap.*, mm.menu_key');
        $this->db->from('role_access_permissions as rap');
        $this->db->join('menu_master as mm', 'mm.menu_id = rap.menu_id', 'left');
        $this->db->where('rap.role_id', (int) $role['role_id']);
        $res = $this->db->get();
        $rows = is_object($res) ? $res->result_array() : [];

        $map = [];
        foreach ($rows as $row) {
            $key = !empty($row['menu_key']) ? $row['menu_key'] : $row['module_key'];
            $map[$key] = [
                'menu_id' => (int) $row['menu_id'],
                'view'    => (int) $row['can_view'] === 1,
                'add'     => (int) $row['can_add'] === 1,
                'update'  => (int) $row['can_update'] === 1,
                'delete'  => (int) $row['can_delete'] === 1,
                'import'  => (int) $row['can_import'] === 1,
                'export'  => (int) $row['can_export'] === 1,
            ];
        }
        return $map;
    }

    public function get_all_menus()
    {
        $this->db->select('m.*, p.menu_name as parent_name');
        $this->db->from('menu_master as m');
        $this->db->join('menu_master as p', 'p.menu_id = m.parent_id', 'left');
        $this->db->order_by('CASE WHEN m.parent_id = 0 THEN m.sort_order ELSE p.sort_order END', 'ASC', false);
        $this->db->order_by('m.parent_id', 'ASC');
        $this->db->order_by('m.sort_order', 'ASC');
        $res = $this->db->get();
        return is_object($res) ? $res->result_array() : [];
    }

    public function get_parent_menus()
    {
        $this->db->from('menu_master');
        $this->db->where('parent_id', 0);
        $this->db->order_by('sort_order', 'ASC');
        $res = $this->db->get();
        return is_object($res) ? $res->result_array() : [];
    }

    public function get_menu_by_id($menu_id = 0)
    {
        $this->db->from('menu_master');
        $this->db->where('menu_id', (int) $menu_id);
        $res = $this->db->get();
        return is_object($res) ? $res->row_array() : [];
    }

    public function menu_key_exists($menu_key, $exclude_id = 0)
    {
        $this->db->from('menu_master');
        $this->db->where('menu_key', $menu_key);
        if ((int) $exclude_id > 0) {
            $this->db->where('menu_id !=', (int) $exclude_id);
        }
        return $this->db->count_all_results() > 0;
    }

    public function save_menu($data, $menu_id = 0)
    {
        if ((int) $menu_id > 0) {
            $this->db->where('menu_id', (int) $menu_id);
            $this->db->update('menu_master', $data);
            $this->sync_role_permissions_with_menus();
            return (int) $menu_id;
        }
        $this->db->insert('menu_master', $data);
        $new_id = (int) $this->db->insert_id();
        $this->sync_role_permissions_with_menus();
        return $new_id;
    }

    public function delete_menu($menu_id = 0)
    {
        $menu_id = (int) $menu_id;
        $has_children = $this->db->where('parent_id', $menu_id)->count_all_results('menu_master');
        if ($has_children > 0) {
            return false;
        }
        $this->db->where('menu_id', $menu_id);
        $this->db->delete('role_access_permissions');

        $this->db->where('menu_id', $menu_id);
        $this->db->delete('menu_master');
        return $this->db->affected_rows() > 0;
    }
}
