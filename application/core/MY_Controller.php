<?php
defined('BASEPATH') or exit('No direct script access allowed');
class MY_Controller extends CI_Controller
{
  protected $user_permissions = [];

  function __construct()
  {
    parent::__construct();
    

        
   // pr($this->config);
   	$base_url = $this->config->item('base_url');
    $this->smarty->assign("base_url", $base_url);
    
    $route_arr = $this->router->routes;
    $route_arr = array_keys($route_arr);
    $authentication_arr = ["login.html","signup.html","attendance.html","forgot.html","check_company_exit","daily-log","send_email","auto-out-log","send-notification","salary-calc"];

    $current_route = '';
    if(array_key_exists('PATH_INFO',$_SERVER)){
      $parts = explode('/', $_SERVER['PATH_INFO']);
      $current_route = $parts[1] ?? '';
    } elseif ($this->uri->segment(1)) {
      $current_route = $this->uri->segment(1);
    }

    $current_class  = strtolower((string) $this->router->fetch_class());
    $current_method = strtolower((string) $this->router->fetch_method());
    $public_endpoints = [
      'user' => [
        'login', 'login_action', 'signup', 'signup_action',
        'forgot_password', 'verify_user', 'change_password',
        'attendance', 'attendance_action', 'attendance_in_out_action',
        'check_company_code', 'employee_email', 'no_page_found',
        'thankyou', 'log_out', 'logout_action', 'send_email'
      ],
      'notification' => ['daily_attendance_log', 'auto_out_log', 'send_notifiction'],
      'salary' => ['employeesalarycalculation'],
    ];
    $is_public_endpoint = in_array($current_route, $authentication_arr, true)
      || (isset($public_endpoints[$current_class]) && in_array($current_method, $public_endpoints[$current_class], true));

    $this->load->model('user_model');
    $config = $this->user_model->get_company_config();
    /* set config */
    if(getCompanyId() > 0){
        $config = $this->user_model->get_company_config(getCompanyId());
        if(count($config) > 0){
            foreach ($config as $key => $value) {
                $this->config->set_item($value['name'], $value['value']);
            }
        }
    }   

    if (!$is_public_endpoint && !is_cli()) {
        if (empty($_SESSION['login'])) {
            if ($this->input->is_ajax_request()) {
                $this->output
                    ->set_status_header(401)
                    ->set_content_type('application/json')
                    ->set_output(json_encode(['success' => 0, 'message' => 'Unauthorized']));
                exit;
            }
            redirect('./login.html');
        }
        $this->load->model('role_model');
        $current_user_role = (string) $this->session->userdata('role');
        $this->user_permissions = $this->role_model->get_permissions_map_by_role_code($current_user_role);
        $this->smarty->assign("user_permissions", $this->user_permissions);
    }

    if(in_array($current_route, $route_arr) && !in_array($current_route, $authentication_arr)){
        $ajax_json = $this->session->userdata();
        $config = (array) $this->config;
        $ajax_json['config'] = $config['config'];
        if (empty($ajax_json['config']['company_prifix'])) {
            $company_id = getCompanyId();
            $comp_row = $company_id ? $this->db->select('company_code')->from('companies')->where('company_id', $company_id)->get()->row_array() : [];
            $ajax_json['config']['company_prifix'] = !empty($comp_row['company_code']) ? $comp_row['company_code'] : $this->user_model->get_compnay_prefix($company_id);
        }
        $ajax_json['user_permissions'] = $this->user_permissions;
        if ($this->has_role('super_admin_roles')) {
            $ajax_json['company_name'] = $this->config->item('super_admin_company_name') ?: 'Code Crafter Infotech';
            $super_logo = $this->config->item('super_admin_company_logo');
            if (!empty($super_logo)) {
                $ajax_json['comapany_logo'] = base_url() . ltrim($super_logo, '/');
            }
        } else {
            $cid = (int) $this->session->userdata('company_id');
            if ($cid > 0) {
                $comp = $this->user_model->get_company_details($cid);
                if (!empty($comp)) {
                    $ajax_json['company_name'] = $comp['company_name'] ?? ($ajax_json['company_name'] ?? 'HRMS');
                    if (!empty($comp['company_logo'])) {
                        $ajax_json['comapany_logo'] = base_url() . $this->config->item("company_logo_path") . $comp['company_logo'];
                    }
                }
            }
        }
        $sidebar_menus = $this->role_model->get_sidebar_menu_for_role((string) $this->session->userdata('role'));
        $this->smarty->assign("sidebar_menus", $sidebar_menus);
        $this->smarty->assign("user_data", $ajax_json);
        $html = $this->smarty->fetch("header.tpl",$ajax_json);
        echo $html;
    }

  }

  protected function has_role($allowed_roles = 'admin_roles')
  {
    if (is_string($allowed_roles)) {
      $configured = $this->config->item($allowed_roles);
      $allowed_roles = is_array($configured) ? $configured : [];
    }
    $role = strtolower((string) $this->session->userdata('role'));
    $allowed = array_map('strtolower', (array) $allowed_roles);
    return in_array($role, $allowed, true);
  }

  protected function require_role($allowed_roles = 'admin_roles')
  {
    if (!$this->has_role($allowed_roles)) {
      if ($this->input->is_ajax_request()) {
        $this->output
          ->set_status_header(403)
          ->set_content_type('application/json')
          ->set_output(json_encode(['success' => 0, 'message' => 'Forbidden: insufficient permissions.']));
        exit;
      }
      if (headers_sent()) {
        echo '<script>window.location.href="./home.html";</script>';
        exit;
      }
      redirect('./home.html');
    }
  }

  protected function has_permission($module_key, $action = 'view')
  {
    if ($this->has_role('super_admin_roles')) {
      return true;
    }
    $action = strtolower((string) $action);
    if (isset($this->user_permissions[$module_key][$action])) {
      return (bool) $this->user_permissions[$module_key][$action];
    }
    return false;
  }

  protected function require_permission($module_key, $action = 'view')
  {
    if (!$this->has_permission($module_key, $action)) {
      if ($this->input->is_ajax_request()) {
        $this->output
          ->set_status_header(403)
          ->set_content_type('application/json')
          ->set_output(json_encode(['success' => 0, 'message' => 'Forbidden: missing ' . $action . ' permission for ' . $module_key . '.']));
        exit;
      }
      if (headers_sent()) {
        echo '<script>window.location.href="./home.html";</script>';
        exit;
      }
      redirect('./home.html');
    }
  }
  public function email_sender($data = array(),$email_notification = false){
    $data['base_url']  = $this->config->item('base_url');
    $smtp_host = $this->config->item('smtp_host') ?: (getenv('SMTP_HOST') ?: 'smtp.gmail.com');
    $smtp_user = $this->config->item('smtp_user') ?: (getenv('SMTP_USER') ?: '');
    $smtp_pass = $this->config->item('smtp_pass') ?: (getenv('SMTP_PASS') ?: '');
    $smtp_crypto = $this->config->item('smtp_crypto') ?: (getenv('SMTP_CRYPTO') ?: 'tls');
    $smtp_port = $this->config->item('smtp_port') ?: (getenv('SMTP_PORT') ?: 587);
    $smtp_from = $this->config->item('smtp_from_email') ?: (getenv('SMTP_FROM_EMAIL') ?: $smtp_user);

    $mail = $this->phpmailer_lib->load();
    $mail->isSMTP();
    $mail->Host = $smtp_host;
    $mail->SMTPAuth = !empty($smtp_user);
    $mail->Username = $smtp_user;
    $mail->Password = $smtp_pass;
    $mail->SMTPSecure = $smtp_crypto;
    $mail->Port = (int) $smtp_port;
    if (!empty($smtp_from)) {
        $mail->From = $smtp_from;
    }
    $mail->FromName = !empty($data['title']) ? $data['title'] : 'HRMS';
    $mail->addAddress($data['email']);

    $mail->isHTML(true);
    $mail->Subject = $data['subject'];
    $html = $this->smarty->fetch($data['templete'],$data);
    $mail->Body    = $html;
    $mail->AltBody = strip_tags($html);
    if($this->config->item("email_notification") == "Yes" || $email_notification){
        if(!$mail->send()) {
          log_message('error', 'Email send failed: ' . $mail->ErrorInfo);
          $message =  'Message could not be sent.';
        } else {
            $message =  'Message has been sent';
        }
     }else{
        $message =  'notification turn off';
     }
    return $message;
  }


}

?>
