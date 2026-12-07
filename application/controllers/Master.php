<?php
defined("BASEPATH") or exit("No direct script access allowed");

class Master extends MY_controller
{
    function __construct()
    {

        parent::__construct();
        $this->load->model("master_model");
        $base_url = $this->config->item("base_url");
        $this->smarty->assign("base_url", $base_url);
    }
    public function department(){
        $this->require_role('admin_roles');
    	$department = $this->master_model->get_department();
    	$data["department"] = $department;
        $data["no_data_message"] = '<div class="p-3 no-data-found-block"><img class="p-2" src="' .
            base_url() .
            'public/assets/images/images/no_data_found_new.png" height="150" width="150"><br> No department data found..!</div>';
        $data["company_details"] = $this->master_model->get_companies();
        $data["selected_company"] = getCompanyId();
        $this->smarty->view("department.tpl", $data);
    }
    public function add_update_department(){
        $this->require_role('admin_roles');
    	
        $post_data = $this->input->post();
        $success = 0;
        $message = "Some thing went wrong!";
        if($post_data['mode'] == "Add"){

            $inser_arr = ["departmen_name"=>$post_data['department_name'],"department_code"=>$post_data['department_code'],"company_id"=>$post_data["company_id"],"added_by"=>$_SESSION["employee_id"],"added_date"=>date("Y-m-d H:i:s")];
            $insert_id = $this->master_model->insert_department($inser_arr);
            if($insert_id > 0){
                $success = 1;
                $message = "Department added successfully.";
            }
        }else if($post_data['mode'] == "Update"){
            $update_arr = ["departmen_name"=>$post_data['department_name'],"updated_by"=>$_SESSION["employee_id"],"updated_date"=>date("Y-m-d H:i:s")];
            $afftected_row = $this->master_model->update_department($update_arr,$post_data['department_id']);
            if($afftected_row > 0){
                $success = 1;
                $message = "Department updated successfully.";
            }
            
        }

        $return_arr["message"] = $message;
        $return_arr["success"] = $success;
        echo json_encode($return_arr);
        exit();        
    }
    public function check_department_code()
    {
        $department_code = $this->input->post("department_code");
        $company_id = $this->input->post("company_id");
        $valid = $this->master_model->check_department_code($department_code,$company_id);

        if ($valid == "Yes") {
            echo "false";
        } else {
            echo "true";
        }
        exit();
    }

    /* holiday and designation */
    public function designation()
    {
        $this->require_role('admin_roles');
        $data["no_data_message"] = '<div class="p-3 no-data-found-block"><img class="p-2" src="' .
            base_url() .
            'public/assets/images/images/no_data_found_new.png" height="150" width="150"><br> No designation data found..!</div>';
        $data["grads_data"] = [["id"=>"I","val"=>"I"],["id"=>"II","val"=>"II"],["id"=>"III","val"=>"III"]];
        $data["designation"] = $this->master_model->get_designation();
        $data["departmen"] = $this->master_model->get_department_list();
        // pr($data,1);
        $this->smarty->view("designation.tpl", $data);
    }

    public function get_designation_details()
    {
        $data["data"] = [];
        if (isset($_POST["edit"])) {
            $id = $this->input->post("edit");
            $designation_details = $this->master_model->get_designation_details(
                $id
            );
            $data["data"] = $designation_details[0];
        }
        echo json_encode($data);
        exit();
    }
    public function designation_action()
    {
        $this->require_role('admin_roles');
        if (isset($_POST["id"])) {
            $id = $this->input->post("id");
        } else {
            $id = "";
        }
        
        
        if ($id == "") {
            $data = [
                "designation_name" => $this->input->post("designation_name"),
                "department_id"=>$this->input->post("department"),
                "grads" => $this->input->post("grads"),
                "created_by" => 0,
                "created_on" => date("Y-m-d H:i:s"),
            ];
        } else {
            $data = [
                "id" => $this->input->post("id"),
                "designation_name" => $this->input->post("designation_name"),
                "department_id"=>$this->input->post("department"),
                "grads" => $this->input->post("grads"),
                "updated_by" => 0,
                "updated_on" => date("Y-m-d H:i:s"),
            ];
        }
        $result = $this->master_model->designation_action($data);
        if ($result < 0) {
            $success = -1;
            $message = "Designation configration already exits.";
        } elseif ($result == "update") {
            $success = 1;
            $message = "Designation updated successfully!";
        } elseif ($result > 0) {
            $success = 1;
            $message = "Designation added successfully!";
        } else {
            $success = 0;
            $message = "Error add data.";
        }

        $return_arr["message"] = $message;
        $return_arr["success"] = $success;

        echo json_encode($return_arr);
        exit();
    }
    public function delete_designation()
    {
        $this->require_role('admin_roles');
        $id = $this->input->post("id");

        $result = $this->master_model->delete_designation($id);

        if ($result) {
            $success = 1;
            $message = "Designation Delete successfully!";
        } else {
            $success = 0;
            $message = "An error occurred. Please try again.!";
        }

        $return_arr["message"] = $message;
        $return_arr["success"] = $success;
        echo json_encode($return_arr);
        exit();
    }

    public function update_user_password()
    {
        
        $new_pass = $this->input->post("new_pass");
        $old_pass = $this->input->post("old_pass");

        $affected_row = 0;
        if($new_pass != "" && $old_pass != ''){
            $employee_id = $_SESSION['employee_id'];
            $affected_row = $this->master_model->update_password($old_pass,$new_pass,$employee_id);
        }
        

        if ($affected_row > 0)  {
            $success = 1;
            $message = "Password reset successfully!";
        } else if($affected_row == -1){
            $success = 0;
            $message = "Please enter the correct old password!";
        }else {
            $success = 0;
            $message = "something went wrong!.";
        }

        $return_arr["message"] = $message;
        $return_arr["success"] = $success;
        echo json_encode($return_arr);
        exit();
    }

    public function update_user_attendance_pin()
    {
        
        $new_attendance_pin = $this->input->post("new_attendance_pin");

        $affected_row = 0;
        if($new_attendance_pin != ""){
            $employee_id = $_SESSION['employee_id'];
            $affected_row = $this->master_model->update_attendance_pin($new_attendance_pin,$employee_id);
        }
        

        if ($affected_row > 0)  {
            $success = 1;
            $message = "Attendance pin reset successfully!";
        } else {
            $success = 0;
            $message = "something went wrong!.";
        }

        $return_arr["message"] = $message;
        $return_arr["success"] = $success;
        echo json_encode($return_arr);
        exit();
    }

    /* company config */

    public function company_config()
    {
        $this->require_role('admin_roles');
        $company_id = (int) $this->session->userdata("company_id");
        $data['company_id'] = $company_id;
        $data['company_config'] = $this->master_model->get_company_config($company_id);
        $company_logo_url = base_url() . "public/assets/images/logos/dark-logo.svg";
        if ($company_id > 0) {
            $this->load->model("user_model");
            $company_data = $this->user_model->get_company_details($company_id);
            if (!empty($company_data['company_logo'])) {
                $path = $this->config->item("company_logo_path");
                $company_logo_url = base_url() . $path . $company_data['company_logo'];
            }
        }
        $data['company_logo_url'] = $company_logo_url;
        $attendance_cover_url = base_url() . "public/assets/images/cover.avif";
        if ($company_id > 0) {
            $cover_row = $this->db->select("value")
                ->from("company_variables")
                ->where("company_id", $company_id)
                ->where("name", "attendance_cover_image")
                ->get()
                ->row_array();
            if (!empty($cover_row["value"])) {
                $attendance_cover_url = base_url() . "public/img/uploads/attendance_cover/" . $cover_row["value"];
            }
        }
        $data['attendance_cover_url'] = $attendance_cover_url;
        $this->smarty->view("company_config.tpl",$data);
    }

    public function update_company_logo()
    {
        $this->require_role('admin_roles');
        $company_id = (int) $this->input->post("company_id");
        if ($company_id <= 0) {
            $company_id = (int) $this->session->userdata("company_id");
        }
        if (empty($_FILES["company_logo"]["name"])) {
            echo json_encode(["success" => 0, "message" => "Please select a valid company logo."]);
            exit();
        }

        $upload_path = FCPATH . "public/img/uploads/company_logo/";
        if (!is_dir($upload_path)) {
            mkdir($upload_path, 0775, true);
        }
        $config["upload_path"] = "public/img/uploads/company_logo/";
        $config["allowed_types"] = "gif|jpg|jpeg|png|svg|webp";
        $config["encrypt_name"] = true;
        $this->load->library("upload", $config);

        if (!$this->upload->do_upload("company_logo")) {
            echo json_encode([
                "success" => 0,
                "message" => strip_tags($this->upload->display_errors())
            ]);
            exit();
        }

        $upload_data = $this->upload->data();
        $file_name = $upload_data["file_name"];
        $this->master_model->update_company_logo($company_id, $file_name);

        $path = $this->config->item("company_logo_path");
        $logo_url = base_url() . $path . $file_name;
        if ((int) $this->session->userdata("company_id") === $company_id) {
            $this->session->set_userdata("comapany_logo", $logo_url);
        }

        echo json_encode([
            "success" => 1,
            "message" => "Company logo updated successfully!",
            "logo_url" => $logo_url
        ]);
        exit();
    }

    /**
     * Upload and save the daily Attendance Kiosk left-side image per company.
     */
    public function update_attendance_cover()
    {
        $this->require_role('admin_roles');
        $company_id = (int) $this->input->post("company_id");
        if ($company_id <= 0) {
            $company_id = (int) $this->session->userdata("company_id");
        }
        if (empty($_FILES["attendance_cover"]["name"])) {
            echo json_encode(["success" => 0, "message" => "Please select a valid attendance image."]);
            exit();
        }

        $upload_path = FCPATH . "public/img/uploads/attendance_cover/";
        if (!is_dir($upload_path)) {
            mkdir($upload_path, 0775, true);
        }
        $config["upload_path"] = "public/img/uploads/attendance_cover/";
        $config["allowed_types"] = "gif|jpg|jpeg|png|webp|avif";
        $config["encrypt_name"] = true;
        $this->load->library("upload", $config);

        if (!$this->upload->do_upload("attendance_cover")) {
            echo json_encode([
                "success" => 0,
                "message" => strip_tags($this->upload->display_errors())
            ]);
            exit();
        }

        $upload_data = $this->upload->data();
        $file_name = $upload_data["file_name"];

        $existing = $this->db->select("id")
            ->from("company_variables")
            ->where("company_id", $company_id)
            ->where("name", "attendance_cover_image")
            ->get()
            ->row_array();

        if (!empty($existing)) {
            $this->db->where("id", $existing["id"])->update("company_variables", ["value" => $file_name]);
        } else {
            $this->db->insert("company_variables", [
                "company_id" => $company_id,
                "name" => "attendance_cover_image",
                "title" => "Daily Attendance Image",
                "description" => "Left-side image displayed on the attendance kiosk page",
                "type" => "image",
                "value" => $file_name,
            ]);
        }

        echo json_encode([
            "success" => 1,
            "message" => "Attendance image updated successfully!",
            "cover_url" => base_url() . "public/img/uploads/attendance_cover/" . $file_name
        ]);
        exit();
    }

    public function update_company_config()
    {
        $this->require_role('admin_roles');
        
        $update_arr = $this->input->post("config_arr");
        $affected_row = $this->master_model->update_config($update_arr);
         if ($affected_row > -1)  {
            $success = 1;
            $message = "Company settings updated successfully!";
            foreach ($update_arr as $key => $value) {
                $this->config->set_item($value['name'], $value['value']);
            }
        } else {
            $success = 0;
            $message = "something went wrong!.";
        }
        $return_arr["message"] = $message;
        $return_arr["success"] = $success;
        echo json_encode($return_arr);
        exit();
        
        
    }

    /**
     * Return JSON summary for the Department right-side Quick View drawer.
     */
    public function department_quick_view()
    {
        $id = (int) $this->input->get('id');
        if ($id <= 0) {
            echo json_encode(['success' => 0]);
            exit();
        }
        $dept = $this->db->select('dm.*, cm.company_name, CONCAT(add_emp.first_name, " ", add_emp.last_name) as added_by_name')
            ->from('department_master as dm')
            ->join('companies as cm', 'cm.company_id = dm.company_id', 'left')
            ->join('employee_master as add_emp', 'add_emp.employee_id = dm.added_by', 'left')
            ->where('dm.department_id', $id)
            ->get()
            ->row_array();

        if (empty($dept)) {
            echo json_encode(['success' => 0]);
            exit();
        }

        $emp_count = (int) $this->db->where('department', $id)->where('sys_record_delete !=', 1)->count_all_results('employee_master');
        $designations = $this->db->select('designation_name, grads')
            ->from('designation_master')
            ->where('department_id', $id)
            ->get()
            ->result_array();

        echo json_encode([
            'success' => 1,
            'data' => [
                'department_id' => $id,
                'department_name' => $dept['departmen_name'] ?? '',
                'department_code' => $dept['department_code'] ?? '',
                'company_name' => $dept['company_name'] ?? '',
                'added_by' => trim((string) ($dept['added_by_name'] ?? '')) ?: '--',
                'added_date' => !empty($dept['added_date']) ? date('d M Y', strtotime($dept['added_date'])) : '--',
                'updated_date' => !empty($dept['updated_date']) ? date('d M Y', strtotime($dept['updated_date'])) : '--',
                'employee_count' => $emp_count,
                'designations' => $designations,
            ]
        ]);
        exit();
    }

}