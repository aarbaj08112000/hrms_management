<!--  -->
<!doctype html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{{if !empty($user_data['company_name'])}}{{$user_data['company_name']}} — {{/if}}HRMS</title>
  <link rel="icon" type="image/png" href="public/assets/images/logos/favicon.png?v=2" />
  <link rel="shortcut icon" type="image/png" href="public/assets/images/logos/favicon.png?v=2" />
  <link rel="stylesheet" href="public/assets/css/styles.min.css" />
  <link rel="stylesheet" href="public/assets/css/responsive_page.css" />
  <link href="public/css/plugin/line_awesome/line_awesome.css" rel="stylesheet" />

  <!-- <link
  rel="stylesheet"
  href="https://cdnjs.cloudflare.com/ajax/libs/line-awesome/1.3.0/font-awesome-line-awesome/css/all.min.css"
  integrity="sha512-dC0G5HMA6hLr/E1TM623RN6qK+sL8sz5vB+Uc68J7cBon68bMfKcvbkg6OqlfGHo1nMmcCxO5AinnRTDhWbWsA=="
  crossorigin="anonymous"
  referrerpolicy="no-referrer"
  /> -->
  <!-- chosen -->
   <!-- <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/chosen/1.4.2/chosen.min.css" /> -->
  <link rel="stylesheet" href="public/css/plugin/chosen/chosen.css" />
  <!--  tabler css -->
  <link rel="stylesheet" href="public/css/plugin/tabler_css/tabler_icons.css" />
  <!--  tabler css -->

  <!-- slect2 -->
  <link href="public/css/plugin/select2/select2.css" rel="stylesheet" />
  <!-- slect2 -->

  <!-- font awesomw  -->
  <link rel="stylesheet" href="public/css/plugin/fontawesome/font_awesome.css">


  <!-- toaster -->
    <link rel="stylesheet" href="public/css/custom_toaster.css" />
  <!-- toaster -->

  <!-- time date picker -->
    <link rel="stylesheet" href="public/css/time_picker.css" />
  <!-- time date picker -->

  <!-- <script src="public/assets/js/plugins/jquer_file.js"></script> -->

  <!-- date picker -->
  <link rel="stylesheet" type="text/css" href="public/css/plugin/date_picker.css">
  <!-- date picker -->

  <!-- loader -->
  <link rel="stylesheet" href="public/css/plugin/loader.css" />
  <!-- loader -->

  <!-- tool tip css -->
  <link rel="stylesheet" href="public/css/plugin/tooltip/tooltip.css" />
  <!-- tool tip css -->

  <!-- swal alert css -->
    <link rel="stylesheet" href="public/css/plugin/swal_alert/animate.css" />
    <link rel="stylesheet" href="public/css/plugin/swal_alert/sweetalert2.css" />
  <!-- swal alert css -->
  <link rel="stylesheet" href="public/css/side_drawer_modal.css" />
  <link rel="stylesheet" href="public/css/stitch_theme.css?v=21" />

  <!-- jquey -->
    <script src="public/assets/js/plugins/jquer_file.js"></script>
    <!-- <script src="https://code.jquery.com/jquery-2.2.4.min.js" integrity="sha256-BbhdlvQf/xTY9gja0Dq3HiwQF8LaCRTXxZKRutelT44=" crossorigin="anonymous"></script> -->
  <!-- jquey -->

  <!-- datatable -->
    <link rel="stylesheet" type="text/css" href="public/css/data_table/jquery.dataTables.min.css">
    <link rel="stylesheet" type="text/css" href="public/css/data_table/searchPanes.dataTables.min.css">
    <link rel="stylesheet" type="text/css" href="public/css/data_table/select.dataTables.min.css">
    <script type="text/javascript" src="public/js/plugin/datatable/jquery.dataTables.min.js"></script>
  <!-- datatable -->

  <!-- slect2 -->
  <script src="public/js/plugin/select2/select2.min.js"></script>
  <!-- slect2 -->

  <!-- swal alert js -->
   <script src="public/js/plugin/swal_alert/sweetalert2.js"></script>
   <!-- swal alert js -->

  <!-- date time picker -->
    <script src="public/js/plugin/date_picker/date_picker.js"></script>
  <!-- date time picker -->

  <!-- time picker -->
     <script src="public/js/plugin/time_picker.js"></script>
  <!-- time picker -->

  <script src="https://cdn.datatables.net/buttons/2.2.2/js/dataTables.buttons.min.js"></script>
  <script src="https://cdn.datatables.net/buttons/2.2.2/js/buttons.html5.min.js"></script>
  <script src="https://cdn.datatables.net/buttons/2.2.2/js/buttons.print.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.70/pdfmake.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.70/vfs_fonts.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.1.3/jszip.min.js"></script>

  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.20.0/jquery.validate.min.js" integrity="sha512-WMEKGZ7L5LWgaPeJtw9MBM4i5w5OSBlSjTjCtSnvFJGSVD26gE5+Td12qN5pvWXhuWaWcVwF++F7aqu9cvqP0A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

  <!-- chosen  -->
   <script src="public/js/plugin/chosen/chosen.js"></script>
  <!-- <script src="https://cdnjs.cloudflare.com/ajax/libs/chosen/1.4.2/chosen.jquery.min.js"></script> -->
</head>

<body>
  <!--  Body Wrapper -->
  <div class="page-wrapper" id="main-wrapper" data-layout="vertical" data-navbarbg="skin6" data-sidebartype="full"
    data-sidebar-position="fixed" data-header-position="fixed">
    <!-- Sidebar Start -->
    <div class=" outer-div-box">
    <aside class="left-sidebar">
      <!-- Sidebar scroll-->

      <div>
        <div class="brand-logo d-flex align-items-center justify-content-between">
          <a href="./home.html" class="text-nowrap logo-img hrms-brand-lockup">
            <img src="{{$user_data['comapany_logo']}}" class="hrms-brand-logo" alt="Logo" onerror="this.src='public/assets/images/logos/dark-logo.svg'" />
            <span class="hrms-brand-text">
              {{if !empty($user_data['company_name'])}}
              <span class="hrms-company-name">{{$user_data['company_name']}}</span>
              {{/if}}
              <span class="hrms-app-title">HRMS</span>
            </span>
          </a>
          <div class="close-btn d-xl-none d-block sidebartoggler cursor-pointer" id="sidebarCollapse">
            <i class="ti ti-x fs-8"></i>
          </div>
        </div>
        <!-- Sidebar navigation-->
        <nav class="sidebar-nav scroll-sidebar">
          <ul id="sidebarnav">
            {{if !empty($sidebar_menus)}}
              {{foreach from=$sidebar_menus item=parent_menu}}
              <li class="nav-small-cap">
                <i class="ti ti-dots nav-small-cap-icon fs-4"></i>
                <span class="hide-menu">{{$parent_menu.menu_name}}</span>
              </li>
              <div class="sub-menu">
                {{foreach from=$parent_menu.children item=child_menu}}
                {{if $child_menu.menu_key != "attendance_in_out" || !empty($config['company_prifix'])}}
                <li class="sidebar-item">
                  {{if $child_menu.menu_key == "attendance_in_out"}}
                  <a class="sidebar-link" href="{{$child_menu.menu_url}}?prefix={{$config['company_prifix']|default:''|base64_encode}}" aria-expanded="false">
                  {{else}}
                  <a class="sidebar-link" href="{{$child_menu.menu_url}}" aria-expanded="false">
                  {{/if}}
                    <span>
                      <i class="{{$child_menu.icon}}"></i>
                    </span>
                    <span class="hide-menu">{{$child_menu.menu_name}}</span>
                  </a>
                </li>
                {{/if}}
                {{/foreach}}
              </div>
              {{/foreach}}
            {{/if}}
          </ul>
        </nav>
        <!-- End Sidebar navigation -->
        <div class="sidebar-user-footer">
          <img src="{{if !empty($user_data['profile_image'])}}{{$base_url}}public/img/uploads/employee_profile/{{$user_data['profile_image']}}{{else}}public/assets/images/profile/user-1.jpg{{/if}}" alt="" class="sidebar-user-avatar" onerror="this.src='public/assets/images/profile/user-1.jpg'" />
          <div class="sidebar-user-info">
            <div class="sidebar-user-name">{{$user_data['first_name']}} {{$user_data['middle_name']}} {{$user_data['last_name']}}</div>
            <div class="sidebar-user-role">{{$role|replace:'_':' '}}</div>
          </div>
          <a href="javascript:void(0)" class="sidebar-logout-btn sign-out-btn" title="Logout">
            <i class="ti ti-logout"></i>
          </a>
        </div>
      </div>
      <!-- End Sidebar scroll-->
    </aside>
    <!--  Sidebar End -->
    <!--  Main wrapper -->
    <div class="body-wrapper ">
      <!--  Header Start -->
      <header class="app-header">
        <nav class="navbar navbar-expand-lg navbar-light">
          <div class="hrms-header-brand-wrap">
            <a href="./home.html" class="text-nowrap logo-img hrms-brand-lockup">
              <img src="{{$user_data['comapany_logo']}}" class="hrms-brand-logo" alt="Logo" onerror="this.src='public/assets/images/logos/dark-logo.svg'" />
              <span class="hrms-brand-text">
                {{if !empty($user_data['company_name'])}}
                <span class="hrms-company-name">{{$user_data['company_name']}}</span>
                {{/if}}
                <span class="hrms-app-title">HRMS</span>
              </span>
            </a>
          </div>
          <ul class="navbar-nav">
            <li class="nav-item d-block d-xl-none">
              <a class="nav-link sidebartoggler nav-icon-hover" id="headerCollapse" href="javascript:void(0)">
                <i class="ti ti-menu-2"></i>
              </a>
            </li>
          </ul>
          <div class="navbar-collapse justify-content-end px-0" id="navbarNav">
            <ul class="navbar-nav flex-row ms-auto align-items-center justify-content-end">
              <li class="nav-item">
              <a class="nav-link nav-icon-hover icon-block" href="./holiday.html" title="Holiday">
                <i class="ti ti-calendar-month" style="font-size: 22px;"></i>
              </a>
            </li> 
              <li class="nav-item">
              <a class="nav-link nav-icon-hover icon-block" href="./announcement_list.html" title="Annoucement">
                <i class="ti ti-bell-ringing"></i>
                <div class="notification bg-primary rounded-circle"></div>
              </a>
            </li>
            
              
              <li class="nav-item dropdown">
                <a class="nav-link nav-icon-hover" href="javascript:void(0)" id="drop2" data-bs-toggle="dropdown"
                  aria-expanded="false">
                  <img src="{{$base_url}}public/img/uploads/employee_profile/{{$user_data['profile_image']}}" alt="" width="45" height="45" class="rounded-circle">
                  <span class="active-dot"></span>
                </a>
                <div class="dropdown-menu dropdown-menu-end dropdown-menu-animate-up profile-drop-down p-0" aria-labelledby="drop2">
                  <div class="profile-block-div">
                    <div class="profile-basic-info">
                        <div class="profile-img">
                            <img width="40" height="40" class="profile-initial company-logo-top" alt="{{$user_data['first_name']}} {{$user_data['middle_name']}} {{$user_data['last_name']}}" src="{{$base_url}}public/img/uploads/employee_profile/{{$user_data['profile_image']}}" title="{{$user_data['first_name']}} {{$user_data['middle_name']}} {{$user_data['last_name']}}">
                        </div>
                        <div class="user-name">
                        {{$user_data['first_name']}} {{$user_data['middle_name']}} {{$user_data['last_name']}}
                        </div>
                      </div>
                    <div class="message-body">
                      <!-- <a href="./employee-details.html" class="d-flex align-items-center gap-2 dropdown-item mt-2 mb-2">
                        <i class="ti ti-user fs-6"></i>
                        <p class="mb-0 fs-3">My Profile</p>
                      </a> -->
                      <div class="logout-block" title="My Profile">
                         <a href="./employee-details.html" class="">My Profile <i class="ti ti-user-square-rounded"></i></a>
                      </div>
                      <div class="logout-block" title="Reset Attendance Pin">
                         <a href="javascript:void(0)" class="reset-attendance-pin-btn">Reset Attendance Pin <i class="ti ti-calendar-cog"></i></a>
                      </div>
                      <div class="logout-block" title="Reset Password">
                         <a href="javascript:void(0)" class="Reset-pasword-btn">Reset Password <i class="ti ti-lock"></i>
</i></a>
                      </div>
                      <div class="logout-block" title="Logout">
                         <a href="javascript:void(0)" class="sign-out-btn">Logout <i class="ti ti-login-2"></i></a>
                      </div>

                    </div>
                  </div>
                </div>
              </li>
              <!-- <a href="javascript:void(0)"  data-bs-toggle="dropdown" class="user-name-block">{{$user_data['first_name']}}</a> -->
              <div class="modal fade leave-popup-block" id="reset_Password_popup" aria-hidden="true" aria-labelledby="exampleModalToggleLabel" tabindex="-1">
                <div class="modal-dialog modal-dialog-centered ">
                  <div class="modal-content">
                    <div class="modal-header">
                      <h5 class="modal-title" id="exampleModalToggleLabel">Reset Password</h5>
                      <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <form id="ResetPasswordForm" action="javascript:void(0)" method="post">
                        <div class="modal-body">
                          <div class="main-content">

                            <div class="card mb-3 leave-box">
                              <div class="row g-0 m-3">
                                <div class="mb-3 password-box">
                                  <label for="designationName" class="form-label">Old Password</label>
                                  <div class="input-group">
                                      <input type="password" class="form-control old_pass" id="old_pass" name="old_pass"  placeholder="Enter Old Password">
                                      <span class="input-group-text date-picker-addon">
                                        <i class=" ti ti-eye password-icon cursor"  style=""></i>
                                      </span>
                                  </div>
                                </div>
                                <div class="mb-3 password-box">
                                  <label for="designationName" class="form-label">New Password</label>
                                  <div class="input-group">
                                      <input type="password" class="form-control new_pass" id="new_pass" name="new_pass"  placeholder="Enter New Password">
                                      <span class="input-group-text date-picker-addon">
                                        <i class=" ti ti-eye password-icon cursor"  style=""></i>
                                      </span>
                                  </div>
                                </div>
                                <div class="mb-3 password-box">
                                  <label for="designationName" class="form-label">Confirm Password</label>
                                  <div class="input-group">
                                      <input type="password" class="form-control confirm_pass" id="confirm_pass" name="confirm_pass"  placeholder="Enter Confirm Password">
                                   <span class="input-group-text date-picker-addon">
                                        <i class=" ti ti-eye password-icon cursor"  style=""></i>
                                      </span>
                                  </div>
                                </div>
                              </div>
                            </div>
                          </div>


                        </div>
                        <div class="modal-footer">
                          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                          <button type="submit" class="btn btn-primary submit-holiday">Submit</button>
                        </div>
                      </form>
                  </div>
                </div>
              </div>
              <div class="modal fade leave-popup-block" id="reset_attendance_pin_popup" aria-hidden="true" aria-labelledby="exampleModalToggleLabel" tabindex="-1">
                <div class="modal-dialog modal-dialog-centered ">
                  <div class="modal-content">
                    <div class="modal-header">
                      <h5 class="modal-title" id="exampleModalToggleLabel">Reset Password</h5>
                      <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <form id="ResetAttendancePinForm" action="javascript:void(0)" method="post">
                        <div class="modal-body">
                          <div class="main-content">

                            <div class="card mb-3 leave-box">
                              <div class="row g-0 m-3">
                                <div class="mb-3">
                                  <label for="new_attendance_pin" class="form-label">New Attendance Pin</label>
                                  <input type="text" class="form-control new_attendance_pin number-value-formate-box" id="new_attendance_pin" name="new_attendance_pin"  placeholder="Enter Attendance Pin">
                                </div>
                                <!-- <div class="mb-3">
                                  <label for="designationName" class="form-label">Confirm Password</label>
                                  <input type="text" class="form-control confirm_pass" id="confirm_pass" name="confirm_pass"  placeholder="Enter Confirm Password">
                                </div> -->
                              </div>
                            </div>
                          </div>


                        </div>
                        <div class="modal-footer">
                          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                          <button type="submit" class="btn btn-primary submit-holiday">Submit</button>
                        </div>
                      </form>
                  </div>
                </div>
              </div>
            </ul>
          </div>
        </nav>
      </header>
      <!--  Header End -->
      <div class="container-fluid ">
        <script>
          $(document).ready(function() {
            var currentPath = window.location.pathname.split('/').pop() || 'home.html';
            var $activeLink = null;
            $('#sidebarnav .sidebar-link').each(function() {
              var href = ($(this).attr('href') || '').replace('./', '').split('?')[0];
              if (href && href === currentPath) {
                $activeLink = $(this);
                $('#sidebarnav .sidebar-link').removeClass('active');
                $activeLink.addClass('active');
                return false;
              }
            });

            var $subLeft = $('.sub-header.att-sub-header .sub-header-left').first();
            if ($subLeft.length && currentPath !== 'home.html' && currentPath !== 'holiday.html' && !$subLeft.find('.stitch-compact-bc').length) {
              var routeMap = {
                'employee-add.html': { section: 'User', page: 'Employee' },
                'add-company.html': { section: 'Master', page: 'Companies' },
                'update-company.html': { section: 'Master', page: 'Companies' },
                'company-view': { section: 'Master', page: 'Companies' },
                'salary-component-add.html': { section: 'Salary', page: 'Salary Component' },
                'salary-structure-add.html': { section: 'Salary', page: 'Salary Structure' },
                'salary-structure-update.html': { section: 'Salary', page: 'Salary Structure' },
                'employee-salary-structure.html': { section: 'User', page: 'Employee Salary Structure' },
                'employee-salary-structure-extend.html': { section: 'User', page: 'Employee Salary Structure' },
                'employee-salary-structure-update.html': { section: 'User', page: 'Employee Salary Structure' },
                'announcement.html': { section: 'Communication', page: 'Announcements' },
                'announcement_list.html': { section: 'Communication', page: 'Announcements' },
                'announcement_details.html': { section: 'Communication', page: 'Announcements' }
              };

              var mapped = routeMap[currentPath] || null;
              var pageLabel = mapped ? mapped.page : ($activeLink
                ? $.trim($activeLink.find('.hide-menu').text() || $activeLink.text())
                : $.trim($subLeft.find('h3').first().text()));
              pageLabel = pageLabel.replace(/\s+(Listing|List)$/i, '');

              var sectionLabel = mapped ? mapped.section : '';
              if (!sectionLabel && $activeLink) {
                var $subMenu = $activeLink.closest('.sub-menu');
                if ($subMenu.length) {
                  var $cap = $subMenu.prev('.nav-small-cap');
                  if ($cap.length) {
                    sectionLabel = $.trim($cap.find('.hide-menu').text() || $cap.text());
                    sectionLabel = sectionLabel.toLowerCase().replace(/\b\w/g, function(c) { return c.toUpperCase(); });
                  }
                }
              }

              var bcHtml = '<div class="stitch-compact-bc"><a href="./home.html">Dashboard</a>';
              if (sectionLabel && sectionLabel.toLowerCase() !== 'home') {
                bcHtml += ' <span class="bc-sep"><i class="ti ti-chevron-right"></i></span> <span>' + sectionLabel + '</span>';
              }
              if (pageLabel) {
                bcHtml += ' <span class="bc-sep"><i class="ti ti-chevron-right"></i></span> <span class="bc-current">' + pageLabel + '</span>';
              }
              bcHtml += '</div>';
              $subLeft.prepend(bcHtml);
            }

            $(document).on('click', '#sidebarnav .nav-small-cap', function(e) {
              e.preventDefault();
              e.stopPropagation();
              $(this).toggleClass('collapsed');
            });

            // Move header modals to body so they are not trapped behind .modal-backdrop
            $('.app-header .modal').appendTo('body');
          });
        </script>
