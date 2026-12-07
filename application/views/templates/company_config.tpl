<link rel="stylesheet" href="public/css/company_config_stitch.css?v=5" />
<div class="main-middle-container stitch-settings-page">
    <div class="sub-header att-sub-header">
        <div class="sub-header-left pull-left">
            <h3>Company Settings</h3>
        </div>
        <div class="sub-header-right pull-right">
            <div class="timesheet-summary icon-box"></div>
        </div>
    </div>

    <div class="inner-container" style="position: static; zoom: 1;">
        <div class="timesheet-container">
            <input type="hidden" name="company_id" id="company_id" value="{$company_id}">

            <div class="setting-block">
                <!-- Branding & Identity -->
                <div class="stitch-settings-section">
                    <div class="stitch-settings-section-head">
                        <h4 class="stitch-settings-section-title">Branding &amp; Identity</h4>
                        <p class="stitch-settings-section-sub">Configure your workspace logo and employee ID prefix.</p>
                    </div>

                    <div class="logo-box">
                        <div class="stitch-setting-row">
                            <div class="stitch-setting-info title-box">
                                <label class="stitch-setting-label">Company Logo</label>
                                <span class="stitch-setting-desc">Displayed in the workspace sidebar, top bar, and sign-in screen.</span>
                            </div>
                            <div class="stitch-setting-control">
                                <div class="stitch-logo-preview-box">
                                    <img id="companyLogoPreview" src="{$company_logo_url}" alt="Company Logo" />
                                </div>
                                <label for="company_logo_input" class="stitch-upload-logo-btn">
                                    <i class="ti ti-upload"></i>
                                    <span>Upload Logo</span>
                                </label>
                                <input type="file" id="company_logo_input" name="company_logo" class="d-none" accept="image/*" />
                            </div>
                        </div>
                    </div>

                    <div class="logo-box">
                        <div class="stitch-setting-row">
                            <div class="stitch-setting-info title-box">
                                <label class="stitch-setting-label">Daily Attendance Image</label>
                                <span class="stitch-setting-desc">Left-side quote/banner image shown on the Attendance PIN Kiosk page.</span>
                            </div>
                            <div class="stitch-setting-control">
                                <div class="stitch-logo-preview-box">
                                    <img id="attendanceCoverPreview" src="{$attendance_cover_url}" alt="Attendance Image" />
                                </div>
                                <label for="attendance_cover_input" class="stitch-upload-logo-btn">
                                    <i class="ti ti-upload"></i>
                                    <span>Upload Image</span>
                                </label>
                                <input type="file" id="attendance_cover_input" name="attendance_cover" class="d-none" accept="image/*" />
                            </div>
                        </div>
                    </div>

                    {foreach from=$company_config key=company_key item=company_setting}
                        {if $company_setting.name == 'company_prefix'}
                        <div class="config-box stitch-setting-row" id="{$company_setting.id}">
                            <div class="stitch-setting-info title-box">
                                <label class="stitch-setting-label">{$company_setting.title}</label>
                                <span class="stitch-setting-desc">{$company_setting.description}</span>
                            </div>
                            <div class="stitch-setting-control value-box" data-id="{$company_setting.id}" data-name="{$company_setting.name}">
                                <input type="text" class="form-control" disabled placeholder="" value="{$company_setting.value}">
                            </div>
                        </div>
                        {/if}
                    {/foreach}
                </div>

                <!-- Notifications -->
                <div class="stitch-settings-section">
                    <div class="stitch-settings-section-head">
                        <h4 class="stitch-settings-section-title">Notifications</h4>
                        <p class="stitch-settings-section-sub">Control automated email alerts and employee milestone wishes.</p>
                    </div>

                    {foreach from=$company_config key=company_key item=company_setting}
                        {if $company_setting.type == 'check_box'}
                        <div class="config-box stitch-setting-row" id="{$company_setting.id}">
                            <div class="stitch-setting-info title-box">
                                <label class="stitch-setting-label">{$company_setting.title}</label>
                                <span class="stitch-setting-desc">{$company_setting.description}</span>
                            </div>
                            <div class="stitch-setting-control value-box" data-id="{$company_setting.id}" data-name="{$company_setting.name}">
                                <div class="form-switch">
                                    <input class="form-check-input" type="checkbox" role="switch" {if $company_setting.value == 'Yes'}checked{/if}>
                                </div>
                            </div>
                        </div>
                        {/if}
                    {/foreach}
                </div>

                <!-- Attendance & Leave Rules -->
                <div class="stitch-settings-section">
                    <div class="stitch-settings-section-head">
                        <h4 class="stitch-settings-section-title">Attendance &amp; Leave Rules</h4>
                        <p class="stitch-settings-section-sub">Set check-in security PINs and compensatory leave validity windows.</p>
                    </div>

                    {foreach from=$company_config key=company_key item=company_setting}
                        {if $company_setting.type != 'check_box' && $company_setting.name != 'company_prefix'}
                        <div class="config-box stitch-setting-row" id="{$company_setting.id}">
                            <div class="stitch-setting-info title-box">
                                <label class="stitch-setting-label">{$company_setting.title}</label>
                                <span class="stitch-setting-desc">{$company_setting.description}</span>
                            </div>
                            <div class="stitch-setting-control value-box" data-id="{$company_setting.id}" data-name="{$company_setting.name}">
                                {if $company_setting.name|strpos:'days' !== false || $company_setting.name|strpos:'comp_off' !== false || $company_setting.title|strpos:'Days' !== false}
                                <div class="stitch-days-group">
                                    <input type="text" class="form-control" placeholder="" value="{$company_setting.value}">
                                    <span class="stitch-days-suffix">days</span>
                                </div>
                                {else}
                                <input type="text" class="form-control" placeholder="" value="{$company_setting.value}">
                                {/if}
                            </div>
                        </div>
                        {/if}
                    {/foreach}
                </div>

                <!-- Footer -->
                <div class="setting-btn stitch-settings-footer">
                    <a class="stitch-settings-discard" href="./home.html">Discard</a>
                    <button type="button" class="btn btn-primary submit-config stitch-settings-save">
                        <i class="ti ti-check"></i>
                        <span>Save Settings</span>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>
</div>
</div>
<script src="public/js/comany_setting.js"></script>
{include file="footer.tpl" }
