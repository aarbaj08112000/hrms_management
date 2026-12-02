<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>{{if !empty($company_name)}}{{$company_name}} — {{/if}}HRMS — Sign In</title>
  <link rel="icon" type="image/png" href="public/assets/images/logos/favicon.png?v=2" />
  <link rel="shortcut icon" type="image/png" href="public/assets/images/logos/favicon.png?v=2" />
  <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
  {literal}
  <script id="tailwind-config">
    globalThis.tailwind = globalThis.tailwind || {};
    globalThis.tailwind.config = {
      darkMode: 'class',
      theme: {
        extend: {
          colors: {
            'light-primary': '#3525CD',
            'light-on-primary': '#FFFFFF',
            'light-primary-container': '#4F46E5',
            'light-on-primary-container': '#FFFFFF',
            'light-primary-soft': '#EEF2FF',
            'light-surface-container-lowest': '#FFFFFF',
            'light-surface-container-low': '#F8F7FC',
            'light-on-surface': '#1B1B24',
            'light-on-surface-variant': '#464555',
            'light-outline-variant': '#E2E0EC',
            'light-inverse-surface': '#302F39',
            'light-inverse-on-surface': '#F3EFFC',
          },
          borderRadius: {
            'sm': '6px',
            'DEFAULT': '8px',
            'md': '10px',
            'lg': '12px',
            'xl': '16px',
            'full': '9999px',
          },
          spacing: {
            'gutter-xs': '4px',
            'gutter-sm': '8px',
            'gutter-md': '16px',
            'gutter-lg': '24px',
            'gutter-xl': '32px',
          },
          fontFamily: {
            'headline': ['"Wix Madefor Display"', 'sans-serif'],
            'body': ['"Radio Canada Big"', 'sans-serif'],
          },
          fontSize: {
            'headline-lg': ['24px', { lineHeight: '32px', letterSpacing: '-0.2px', fontWeight: '700' }],
            'headline-md': ['20px', { lineHeight: '28px', letterSpacing: '-0.1px', fontWeight: '700' }],
            'title-md': ['16px', { lineHeight: '24px', letterSpacing: '0px', fontWeight: '600' }],
            'title-sm': ['14px', { lineHeight: '20px', letterSpacing: '0px', fontWeight: '600' }],
            'body-md': ['14px', { lineHeight: '20px', letterSpacing: '0px', fontWeight: '400' }],
            'body-sm': ['12px', { lineHeight: '16px', letterSpacing: '0px', fontWeight: '400' }],
            'label-lg': ['14px', { lineHeight: '20px', letterSpacing: '0px', fontWeight: '500' }],
            'label-md': ['12px', { lineHeight: '16px', letterSpacing: '0.4px', fontWeight: '600' }],
          },
        },
      },
    };
  </script>
  {/literal}
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Radio+Canada+Big:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Wix+Madefor+Display:wght@600;700&display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=block" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/css/toastr.min.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link rel="stylesheet" href="public/css/custom_toaster.css" />
  <link rel="stylesheet" href="public/css/plugin/loader.css" />
  <style>
    .material-symbols-outlined {
      display: inline-block;
      width: 1em;
      height: 1em;
      line-height: 1 !important;
      box-sizing: content-box;
      overflow: hidden;
      white-space: nowrap;
      direction: ltr;
      vertical-align: middle;
    }
    label.error {
      color: #dc2626;
      font-size: 12px;
      margin-top: 4px;
      display: block;
    }
    .toast {
      z-index: 9999 !important;
      top: 20px !important;
      right: 24px !important;
      border: 1px solid #e2e8f0 !important;
      box-shadow: 0 10px 30px rgba(15, 23, 42, 0.14) !important;
    }
  </style>
  <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
</head>

<body class="bg-light-surface-container-lowest text-light-on-surface font-body antialiased">
  <div class="min-h-screen grid grid-cols-1 lg:grid-cols-2 outer-div-box">

    <!-- Left 50%: Visual Image Panel -->
    <section aria-label="Workspace visual" class="relative min-h-screen hidden lg:flex flex-col justify-end overflow-hidden bg-light-inverse-surface">
      <img src="{{$base_url}}public/assets/images/login-office.jpg" alt="Modern team collaborating in an office workspace" class="absolute inset-0 w-full h-full object-cover">
      <div class="relative z-10 m-gutter-xl p-gutter-lg rounded-xl bg-light-inverse-surface/90 text-light-inverse-on-surface border border-light-outline-variant/20 flex flex-col gap-gutter-sm max-w-lg backdrop-blur-md">
        <div class="flex items-center gap-gutter-sm">
          <span class="w-8 h-8 rounded bg-light-primary-container text-light-on-primary-container flex items-center justify-center shrink-0">
            <span class="material-symbols-outlined" style="font-size: 18px; font-variation-settings: 'FILL' 1;" aria-hidden="true">manage_accounts</span>
          </span>
          <span class="font-headline text-title-md text-light-inverse-on-surface">HRMS Workspace</span>
        </div>
        <h2 class="font-headline text-headline-md text-light-inverse-on-surface text-balance">
          People, payroll, and attendance in one place.
        </h2>
        <p class="font-body text-body-md text-light-inverse-on-surface/90 text-pretty">
          Manage employee records, leave approvals, and team schedules from a single unified workspace.
        </p>
      </div>
    </section>

    <!-- Right 50%: Sign In Form Panel -->
    <main class="min-h-screen flex items-center justify-center p-8 lg:p-12 bg-light-surface-container-lowest">
      <div class="w-full max-w-[500px] flex flex-col gap-6">

        <!-- Brand & Heading -->
        <header class="flex flex-col gap-4">
          <div class="flex items-center gap-[10px]" style="font-family: 'Plus Jakarta Sans', sans-serif;">
            <img src="{{$company_logo}}" alt="Logo" style="width: 46px; height: 46px; object-fit: contain; flex-shrink: 0;" onerror="this.src='{{$base_url}}public/assets/images/logos/dark-logo.svg'">
            <div class="flex flex-col" style="line-height: 1.15;">
              <span style="font-size: 13px; font-weight: 400; letter-spacing: 0.03em; text-transform: uppercase; color: #334155;">{{$company_name}}</span>
              <span style="font-size: 17px; font-weight: 700; color: #0f172a; letter-spacing: -0.01em;">HRMS</span>
            </div>
          </div>

          <div class="flex flex-col gap-1 pt-4 border-t border-light-outline-variant">
            <h1 class="font-headline text-[28px] font-bold text-light-on-surface leading-tight">Sign In</h1>
            <p class="font-body text-[15px] text-light-on-surface-variant">
              Enter your Email Address and Password
            </p>
          </div>
        </header>

        <!-- Login Form -->
        <form action="javascript:void(0)" method="POST" id="login_form" class="flex flex-col gap-5">

          <!-- Email / Username Field -->
          <div class="flex flex-col gap-1.5">
            <label for="InputEmail" class="font-body text-[14px] font-semibold text-light-on-surface">Email Address</label>
            <div class="input-group relative flex items-center">
              <input id="InputEmail" name="username" type="text" value="{{$user_name}}" autocomplete="username" placeholder="name@company.com" class="w-full h-12 rounded bg-light-surface-container-low border border-light-outline-variant px-4 pr-11 font-body text-[15px] text-light-on-surface placeholder:text-light-on-surface-variant focus:border-light-primary-container focus:ring-2 focus:ring-light-primary-soft focus:outline-none transition-colors duration-150">
              <span class="material-symbols-outlined absolute right-3.5 text-light-on-surface-variant pointer-events-none" style="font-size: 20px;" aria-hidden="true">mail</span>
            </div>
          </div>

          <!-- Password Field -->
          <div class="flex flex-col gap-1.5 password-box">
            <label for="InputPassword" class="font-body text-[14px] font-semibold text-light-on-surface">Password</label>
            <div class="input-group relative flex items-center">
              <input id="InputPassword" name="password" type="password" value="{{$password}}" autocomplete="current-password" placeholder="Enter your password" class="w-full h-12 rounded bg-light-surface-container-low border border-light-outline-variant px-4 pr-11 font-body text-[15px] text-light-on-surface placeholder:text-light-on-surface-variant focus:border-light-primary-container focus:ring-2 focus:ring-light-primary-soft focus:outline-none transition-colors duration-150">
              <button id="toggle-password-btn" type="button" aria-label="Show password" class="absolute right-3 w-7 h-7 rounded flex items-center justify-center text-light-on-surface-variant hover:text-light-on-surface focus:outline-none">
                <span id="toggle-password-icon" class="material-symbols-outlined cursor" style="font-size: 20px;" aria-hidden="true">visibility</span>
              </button>
            </div>
          </div>

          <!-- Remember Device & Forgot Password -->
          <div class="flex items-center justify-between gap-2 py-1">
            <label for="flexCheckChecked" class="inline-flex items-center gap-2 cursor-pointer select-none">
              <input id="flexCheckChecked" name="remember" type="checkbox" value="" {if $remember_data eq 'Yes'}checked{/if} class="w-4 h-4 rounded border-light-outline-variant text-light-primary-container focus:ring-light-primary-container">
              <span class="font-body text-[13px] text-light-on-surface-variant">Remember this Device</span>
            </label>

            <a href="{{$base_url}}forgot.html" class="font-body text-[13px] font-semibold text-light-primary hover:underline rounded-sm">
              Forgot Password?
            </a>
          </div>

          <!-- Primary Submit Button -->
          <button type="submit" class="w-full h-12 inline-flex items-center justify-center gap-2 px-4 rounded bg-light-primary-container text-light-on-primary-container font-body text-[15px] font-semibold hover:bg-light-primary transition-colors duration-150">
            <span>Sign In</span>
          </button>

        </form>

      </div>
    </main>

  </div>

  <script src="public/js/plugin/loader.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.20.0/jquery.validate.min.js" integrity="sha512-WMEKGZ7L5LWgaPeJtw9MBM4i5w5OSBlSjTjCtSnvFJGSVD26gE5+Td12qN5pvWXhuWaWcVwF++F7aqu9cvqP0A==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/js/toastr.min.js"></script>
  <script src="public/js/custom_toaster.js"></script>
  <script src="public/js/login.js"></script>
  {literal}
  <script>
    (function () {
      const passwordInput = document.getElementById('InputPassword');
      const toggleBtn = document.getElementById('toggle-password-btn');
      const toggleIcon = document.getElementById('toggle-password-icon');

      if (toggleBtn && passwordInput && toggleIcon) {
        toggleBtn.addEventListener('click', function () {
          const isPassword = passwordInput.type === 'password';
          passwordInput.type = isPassword ? 'text' : 'password';
          toggleIcon.textContent = isPassword ? 'visibility_off' : 'visibility';
          toggleBtn.setAttribute('aria-label', isPassword ? 'Hide password' : 'Show password');
        });
      }
    })();
  </script>
  {/literal}
</body>

</html>
