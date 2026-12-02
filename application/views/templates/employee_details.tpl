<link rel="stylesheet" href="public/css/employee_details_stitch.css?v=6" />
<div class="main-middle-container stitch-details-page">
    <div class="sub-header att-sub-header">
        <div class="sub-header-left pull-left">
            <h3>Employee Details</h3>
        </div>
        <div class="sub-header-right pull-right">
            <div class="timesheet-summary icon-box">
                <div class="timesheet-summary-lst">
                    <a href="employee-listing.html" class="btn stitch-btn-outline" title="Back to List">
                        <i class="ti ti-arrow-left"></i>
                        <span>Back to List</span>
                    </a>
                </div>
                {if $data[0]['is_edit'] == "No"}
                <div class="timesheet-summary-lst">
                    <a href="employee-add.html?id={$employee_id}" class="btn stitch-btn-primary" title="Edit Profile">
                        <i class="ti ti-pencil"></i>
                        <span>Edit Profile</span>
                    </a>
                </div>
                {/if}
            </div>
        </div>
    </div>

    <div class="inner-container" style="position: static; zoom: 1;">
        <div class="stitch-profile-card">
            <!-- Indigo Hero Banner -->
            <div class="stitch-profile-banner">
                <div class="stitch-banner-avatar">
                    <img src="{{$base_url}}public/img/uploads/employee_profile/{{$data[0]['profile_image']}}" alt="{$data[0].first_name} {$data[0].last_name}">
                    <span class="stitch-banner-status {if $data[0]['status'] == 'Inactive'}stitch-banner-status--inactive{else}stitch-banner-status--active{/if}" title="{$data[0]['status']}"></span>
                </div>
                <div class="stitch-banner-info">
                    <div class="stitch-banner-name-row">
                        <h2>{$data[0].first_name} {$data[0].middle_name} {$data[0].last_name}</h2>
                        <span class="stitch-emp-code-badge">{$data[0].employee_code}</span>
                    </div>
                    <p class="stitch-banner-subtitle">
                        {$data[0].designation_name} &middot; {$data[0].departmen_name} ({$data[0].department_code})
                    </p>
                </div>
            </div>

            <!-- Tabs Navigation -->
            <div class="stitch-profile-tabs">
                <div class="nav nav-tabs" id="nav-tab" role="tablist">
                    <button class="nav-link active" id="nav-home-tab" data-bs-toggle="tab" data-bs-target="#nav-home" type="button" role="tab" aria-controls="nav-home" aria-selected="true">
                        <i class="ti ti-user"></i>
                        <span>Personal Details</span>
                    </button>
                    <button class="nav-link" id="nav-profile-tab" data-bs-toggle="tab" data-bs-target="#nav-profile" type="button" role="tab" aria-controls="nav-profile" aria-selected="false">
                        <i class="ti ti-briefcase"></i>
                        <span>Work Details</span>
                    </button>
                    <button class="nav-link" id="nav-contact-tab" data-bs-toggle="tab" data-bs-target="#nav-contact" type="button" role="tab" aria-controls="nav-contact" aria-selected="false">
                        <i class="ti ti-building-bank"></i>
                        <span>Bank Accounts</span>
                    </button>
                </div>
            </div>

            <!-- Tabs Content -->
            <div class="tab-content stitch-profile-body" id="nav-tabContent">
                <!-- Tab 1: Personal Details -->
                <div class="tab-pane fade show active" id="nav-home" role="tabpanel" aria-labelledby="nav-home-tab">
                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Personal Information</h4>
                        </div>
                        <div class="stitch-info-box">
                            <div class="stitch-info-grid">
                                <div>
                                    <div class="stitch-info-label">Name</div>
                                    <div class="stitch-info-value">{$data[0].first_name} {$data[0].middle_name} {$data[0].last_name}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Email</div>
                                    <div class="stitch-info-value">{$data[0].email}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Phone Number</div>
                                    <div class="stitch-info-value">{$data[0].phone_code} {$data[0].mobile_number}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Secondary Mobile Number</div>
                                    <div class="stitch-info-value">
                                        {if $data[0].secondary_mobile_number neq ''}
                                            {$data[0].secondary_mobile_code} {$data[0].secondary_mobile_number}
                                        {else}
                                            {display_no_character()}
                                        {/if}
                                    </div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Gender</div>
                                    <div class="stitch-info-value">{$data[0].gender}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Marital Status</div>
                                    <div class="stitch-info-value">{$data[0].marital_status}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Date of Birth</div>
                                    <div class="stitch-info-value">{$data[0].dob|date_format:"%d %B %Y"}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Address Information</h4>
                        </div>
                        {if $data[0].country_name neq '' || $data[0].vState neq '' || $data[0].city neq '' || $data[0].zipcode neq '' || $data[0].address neq ''}
                        <div class="stitch-info-box">
                            <div class="stitch-info-grid">
                                <div>
                                    <div class="stitch-info-label">Country</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].country_name)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">State</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].vState)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">City</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].city)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Pincode</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].zipcode)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Address</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].address)}</div>
                                </div>
                            </div>
                        </div>
                        {else}
                        <div class="stitch-empty-box">
                            <div class="stitch-empty-icon"><i class="ti ti-map-pin"></i></div>
                            <p class="stitch-empty-title">No address information found</p>
                            <p class="stitch-empty-sub">Update the employee profile to add residential address details.</p>
                        </div>
                        {/if}
                    </div>
                </div>

                <!-- Tab 2: Work Details -->
                <div class="tab-pane fade" id="nav-profile" role="tabpanel" aria-labelledby="nav-profile-tab">
                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Work Information</h4>
                        </div>
                        <div class="stitch-info-box">
                            <div class="stitch-info-grid">
                                <div>
                                    <div class="stitch-info-label">Company</div>
                                    <div class="stitch-info-value">
                                        {if in_array($user_data['role'],["super_admin","admin"])}
                                            <a href="{get_entiry_url('company','View',$data[0].company_id)}">{{$data[0].company_name}}</a>
                                        {else}
                                            {{$data[0].company_name}}
                                        {/if}
                                    </div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Department</div>
                                    <div class="stitch-info-value">{$data[0].departmen_name} ({$data[0].department_code})</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Designation</div>
                                    <div class="stitch-info-value">{$data[0].designation_name}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Employee Type</div>
                                    <div class="stitch-info-value">{$data[0].role}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Employee Code</div>
                                    <div class="stitch-info-value">{$data[0].employee_code}</div>
                                </div>
                                {{if $data[0]['reporting_manager'] > 0}}
                                <div>
                                    <div class="stitch-info-label">Reporting Manager</div>
                                    <div class="stitch-info-value">{$data[0].manager}</div>
                                </div>
                                {{/if}}
                                <div>
                                    <div class="stitch-info-label">Joining Date</div>
                                    <div class="stitch-info-value">{$data[0].employment_date|date_format:"%d %B %Y"}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Week Off</div>
                                    <div class="stitch-info-value">{$data[0].employee_week_off}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Overtime Allowed</div>
                                    <div class="stitch-info-value">{$data[0].over_time_allow}</div>
                                </div>
                                {if $data[0].over_time_allow eq 'Yes'}
                                <div>
                                    <div class="stitch-info-label">Overtime Rate (Per Hour)</div>
                                    <div class="stitch-info-value">&#8377;{getNumberFormate($data[0].overtime_rate_per_hour)}</div>
                                </div>
                                {/if}
                                <div>
                                    <div class="stitch-info-label">Work Mobile Number</div>
                                    <div class="stitch-info-value">{$data[0].work_mobile_code} {$data[0].work_mobile_number}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Work Email</div>
                                    <div class="stitch-info-value">{$data[0].work_email}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Shift Details</h4>
                        </div>
                        {if is_valid_array($shift_details)}
                        <div class="stitch-info-box">
                            <div class="stitch-info-grid">
                                <div>
                                    <div class="stitch-info-label">Shift Name</div>
                                    <div class="stitch-info-value">{$shift_details.shift_name}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Shift Start Date</div>
                                    <div class="stitch-info-value">{$shift_details.start_date}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Shift End Date</div>
                                    <div class="stitch-info-value">{$shift_details.end_date}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Shift Start Time</div>
                                    <div class="stitch-info-value">{display_no_character($shift_details.start_time)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Shift End Time</div>
                                    <div class="stitch-info-value">{display_no_character($shift_details.end_time)}</div>
                                </div>
                            </div>
                        </div>
                        {else}
                        <div class="stitch-empty-box">
                            <div class="stitch-empty-icon"><i class="ti ti-clock"></i></div>
                            <p class="stitch-empty-title">No shift data found</p>
                            <p class="stitch-empty-sub">Assign a work shift to track attendance and overtime schedules.</p>
                        </div>
                        {/if}
                    </div>

                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Additional Info</h4>
                        </div>
                        {if $data[0].aadhar_number neq '' || $data[0].pan_card_number neq '' || $data[0].pf_number neq '' || $data[0].uan_number neq ''}
                        <div class="stitch-info-box">
                            <div class="stitch-info-grid">
                                <div>
                                    <div class="stitch-info-label">Aadhar Number</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].aadhar_number)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">PAN Card Number</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].pan_card_number)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">PF Number</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].pf_number)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">UAN Number</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].uan_number)}</div>
                                </div>
                            </div>
                        </div>
                        {else}
                        <div class="stitch-empty-box">
                            <div class="stitch-empty-icon"><i class="ti ti-id"></i></div>
                            <p class="stitch-empty-title">No additional info found</p>
                            <p class="stitch-empty-sub">Add Aadhar, PAN, PF, or UAN numbers in the employee profile.</p>
                        </div>
                        {/if}
                    </div>

                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Education Details</h4>
                        </div>
                        {if $data[0].education_degree neq '' || $data[0].education_feild neq '' || $data[0].education_college neq '' || $data[0].education_pass_out_year neq ''}
                        <div class="stitch-info-box">
                            <div class="stitch-info-grid">
                                <div>
                                    <div class="stitch-info-label">Degree</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].education_degree)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Field</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].education_feild)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">College Name</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].education_college)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Pass Out Year</div>
                                    <div class="stitch-info-value">{display_no_character($data[0].education_pass_out_year)}</div>
                                </div>
                            </div>
                        </div>
                        {else}
                        <div class="stitch-empty-box">
                            <div class="stitch-empty-icon"><i class="ti ti-school"></i></div>
                            <p class="stitch-empty-title">No education details found</p>
                            <p class="stitch-empty-sub">Academic qualification records have not been added yet.</p>
                        </div>
                        {/if}
                    </div>
                </div>

                <!-- Tab 3: Bank Accounts -->
                <div class="tab-pane fade" id="nav-contact" role="tabpanel" aria-labelledby="nav-contact-tab">
                    {if count($bank_data) > 0}
                        {foreach from=$bank_data item=bank_data_val}
                        <div class="stitch-detail-section">
                            <div class="stitch-detail-section-header">
                                <h4 class="stitch-detail-section-title">Bank Information</h4>
                                {if $bank_data_val['default_bank'] == 'Yes'}
                                <span class="stitch-default-pill">
                                    <i class="ti ti-circle-check"></i>
                                    <span>Default Account</span>
                                </span>
                                {/if}
                            </div>
                            <div class="stitch-info-box">
                                <div class="stitch-info-grid">
                                    <div>
                                        <div class="stitch-info-label">Bank Name</div>
                                        <div class="stitch-info-value">{$bank_data_val["bank_name"]}</div>
                                    </div>
                                    <div>
                                        <div class="stitch-info-label">Branch Address</div>
                                        <div class="stitch-info-value">{$bank_data_val['branch_address']}</div>
                                    </div>
                                    <div>
                                        <div class="stitch-info-label">IFSC Code</div>
                                        <div class="stitch-info-value">{$bank_data_val['ifsc_code']}</div>
                                    </div>
                                    <div>
                                        <div class="stitch-info-label">Account Type</div>
                                        <div class="stitch-info-value">{$bank_data_val['account_type']}</div>
                                    </div>
                                    <div>
                                        <div class="stitch-info-label">Account Number</div>
                                        <div class="stitch-info-value">{$bank_data_val['account_no']}</div>
                                    </div>
                                    <div>
                                        <div class="stitch-info-label">Account Holder Name</div>
                                        <div class="stitch-info-value">{$bank_data_val['account_holder_name']}</div>
                                    </div>
                                    <div>
                                        <div class="stitch-info-label">Default Bank</div>
                                        <div class="stitch-info-value">{$bank_data_val['default_bank']}</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        {/foreach}
                    {else}
                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Bank Information</h4>
                        </div>
                        <div class="stitch-empty-box">
                            <div class="stitch-empty-icon"><i class="ti ti-building-bank"></i></div>
                            <p class="stitch-empty-title">No bank accounts found</p>
                            <p class="stitch-empty-sub">Add a bank account to enable payroll and salary disbursements.</p>
                        </div>
                    </div>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>
</div>
<!-- footer end -->
</div>
</div>
</div>
{include file="footer.tpl" }
