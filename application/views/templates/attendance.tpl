<!doctype html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{{if !empty($company_name)}}{{$company_name}} — {{/if}}HRMS — Attendance</title>
  <link rel="icon" type="image/png" href="public/assets/images/logos/favicon.png?v=2" />
  <link rel="shortcut icon" type="image/png" href="public/assets/images/logos/favicon.png?v=2" />
  <link rel="stylesheet" href="public/assets/css/styles.min.css" />
  <link href="https://cdnjs.cloudflare.com/ajax/libs/line-awesome/1.3.0/line-awesome/css/line-awesome.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/css/toastr.min.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&amp;display=swap">
<link rel="stylesheet" href="public/css/custom_toaster.css" />
<link rel="stylesheet" href="public/css/attendance.css?v=5" />

<!-- swal alert css -->
    <link rel="stylesheet" href="public/css/plugin/swal_alert/animate.css" />
    <link rel="stylesheet" href="public/css/plugin/swal_alert/sweetalert2.css" />
  <!-- swal alert css -->

<!-- loader -->
<link rel="stylesheet" href="public/css/plugin/loader.css" />
 <script src="https://code.jquery.com/jquery-2.2.4.min.js" integrity="sha256-BbhdlvQf/xTY9gja0Dq3HiwQF8LaCRTXxZKRutelT44=" crossorigin="anonymous"></script>
 <!-- swal alert js -->
   <script src="public/js/plugin/swal_alert/sweetalert2.js"></script>
   <!-- swal alert js -->
</head>

<body>
  <!--  Body Wrapper -->
  <div class="page-wrapper" id="main-wrapper" data-layout="vertical" data-navbarbg="skin6" data-sidebartype="full"
    data-sidebar-position="fixed" data-header-position="fixed">
  
    <div
      class="position-relative overflow-hidden radial-gradient min-vh-100 d-flex align-items-center justify-content-center outer-div-box">
      <div class="toast ">
      <div class="toast-content">
              <i class="fas fa-solid "></i>

              <div class="message">
                <span class="text text-1">Success</span>
                <span class="text text-2">Your changes has been saved</span>
              </div>
            </div>
        <i class="fa-solid fa-xmark close"></i>

        <!-- Remove 'active' class, this is just to show in Codepen thumbnail -->
        <div class="progress"></div>
      </div>
      <div class="d-flex align-items-center justify-content-center w-100">
        <div class="row justify-content-center w-100">
          <div class="col-12 main-block px-2 px-sm-3">
            <div class="card mb-0 stitch-att-card">
              <div class="card-body p-0">
                <div class="row g-0 align-items-stretch stitch-att-row">
                  <div class="col-12 col-md-5 image-block">
                    <div class="att-left-top">
                      <a href="javascript:void(0)" class="att-brand-link">
                        <img src="{{$logo}}" alt="Logo" class="att-brand-logo">
                        <span class="att-brand-text">
                          <span class="att-brand-company">{{$company_name}}</span>
                          <span class="att-brand-title">HRMS Attendance</span>
                        </span>
                      </a>
                      <div class="att-clock-wrap">
                        <div class="att-clock-time" id="att-live-time">--:--</div>
                        <div class="att-clock-date" id="att-live-date">---</div>
                      </div>
                    </div>
                    <div class="cover-image">
                      <img src="{{$cover_image}}" alt="Attendance Cover">
                    </div>
                    <p class="att-left-caption" id="att-left-caption">Enter your employee code to record your shift arrival or departure.</p>
                  </div>

                  <div class="col-12 col-md-7 attendance-code-entry-box">
                    <div class="attendance-block">
                      <div class="att-id-header">
                        <span class="att-id-label">Employee ID</span>
                        <span class="att-id-hint">Enter digits to look up</span>
                      </div>
                      <div class="attendance-input">
                        <span class="titel-box">{{$prefix}}-</span>
                        <input type="text" class="form-control" id="employee-code" name="employee-code" value="" placeholder="____" autocomplete="off" autofocus>
                      </div>
                      <div class="attendance-btn">
                        <div class="att-keypad-grid">
                          <button type="button" class="btn number-btn" data-val="1">1</button>
                          <button type="button" class="btn number-btn" data-val="2">2</button>
                          <button type="button" class="btn number-btn" data-val="3">3</button>
                          <button type="button" class="btn number-btn" data-val="4">4</button>
                          <button type="button" class="btn number-btn" data-val="5">5</button>
                          <button type="button" class="btn number-btn" data-val="6">6</button>
                          <button type="button" class="btn number-btn" data-val="7">7</button>
                          <button type="button" class="btn number-btn" data-val="8">8</button>
                          <button type="button" class="btn number-btn" data-val="9">9</button>
                          <button type="button" class="btn cancel-btn" title="Clear"><i class="las la-times"></i></button>
                          <button type="button" class="btn number-btn" data-val="0">0</button>
                          <button type="button" class="btn back-btn" title="Backspace"><i class="las la-backspace"></i></button>
                        </div>
                      </div>
                      <div class="submit-btn-box">
                        <button type="button" class="btn btn-primary w-100" id="sumbmit_attendance">Submit <i class="las la-arrow-right ms-1"></i></button>
                      </div>
                      <div class="text-center mt-3">
                        <a href="{{$base_url}}login.html" class="stitch-att-login-link">Back to Sign In</a>
                      </div>
                    </div>
                  </div>

                  <div class="col-12 col-md-7 hide attendance-entry-box"></div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    
  </div>
 
   <script>
    var type =  {{$type|json_encode}};
    var prefix = {{$prefix|json_encode}};
    var logo =  {{$logo|json_encode}}
   </script>
    <script src="public/js/plugin/loader.js"></script>
   <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.20.0/jquery.validate.min.js" integrity="sha512-WMEKGZ7L5LWgaPeJtw9MBM4i5w5OSBlSjTjCtSnvFJGSVD26gE5+Td12qN5pvWXhuWaWcVwF++F7aqu9cvqP0A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
     <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/js/toastr.min.js"></script>
  <script src="public/assets/libs/bootstrap/dist/js/bootstrap.bundle.min.js"></script>
  <script src="public/js/custom_toaster.js"></script>
  <script src="public/js/attendance.js"></script>
  <script>
    (function () {
      function updateAttClock() {
        var now = new Date();
        var timeEl = document.getElementById('att-live-time');
        var dateEl = document.getElementById('att-live-date');
        if (timeEl) {
          timeEl.textContent = now.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', hour12: true });
        }
        if (dateEl) {
          dateEl.textContent = now.toLocaleDateString('en-GB', { weekday: 'long', day: 'numeric', month: 'short', year: 'numeric' });
        }
      }
      updateAttClock();
      setInterval(updateAttClock, 1000);
      var codeInput = document.getElementById('employee-code');
      if (codeInput) { codeInput.focus(); }
    })();
  </script>

</body>

</html>