<link rel="stylesheet" href="public/css/employee_details_stitch.css?v=6" />
<div class="main-middle-container stitch-details-page">
    <div class="sub-header att-sub-header">
        <div class="sub-header-left pull-left">
            <h3>Company Details</h3>
        </div>
        <div class="sub-header-right pull-right">
            <div class="timesheet-summary icon-box">
                <div class="timesheet-summary-lst">
                    <a href="company.html" class="btn stitch-btn-outline" title="Back to List">
                        <i class="ti ti-arrow-left"></i>
                        <span>Back to List</span>
                    </a>
                </div>
                {if in_array($user_data['role'],["super_admin"])}
                <div class="timesheet-summary-lst">
                    <a href="add-company.html?id={$id}" class="btn stitch-btn-primary" title="Edit Company">
                        <i class="ti ti-pencil"></i>
                        <span>Edit Company</span>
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
                    <img src="public/img/uploads/company_logo/{$company_data['company_logo']}" alt="{$company_data.company_name}">
                </div>
                <div class="stitch-banner-info">
                    <div class="stitch-banner-name-row">
                        <h2>{$company_data.company_name}</h2>
                        {if $company_data.company_code neq ''}
                        <span class="stitch-emp-code-badge">{$company_data.company_code}</span>
                        {/if}
                    </div>
                    <p class="stitch-banner-subtitle">
                        {$company_data.company_email}{if $company_data.website neq ''} &middot; {$company_data.website}{/if}
                    </p>
                </div>
            </div>

            <!-- Tabs Navigation -->
            <div class="stitch-profile-tabs">
                <div class="nav nav-tabs" id="nav-tab" role="tablist">
                    <button class="nav-link active" id="nav-home-tab" data-bs-toggle="tab" data-bs-target="#nav-home" type="button" role="tab" aria-controls="nav-home" aria-selected="true">
                        <i class="ti ti-building"></i>
                        <span>Company Details</span>
                    </button>
                    <button class="nav-link" id="nav-contact-tab" data-bs-toggle="tab" data-bs-target="#nav-contact" type="button" role="tab" aria-controls="nav-contact" aria-selected="false">
                        <i class="ti ti-building-bank"></i>
                        <span>Bank Accounts</span>
                    </button>
                </div>
            </div>

            <!-- Tabs Content -->
            <div class="tab-content stitch-profile-body" id="nav-tabContent">
                <!-- Tab 1: Company Details -->
                <div class="tab-pane fade show active" id="nav-home" role="tabpanel" aria-labelledby="nav-home-tab">
                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Company Information</h4>
                        </div>
                        <div class="stitch-info-box">
                            <div class="stitch-info-grid">
                                <div>
                                    <div class="stitch-info-label">Phone Number</div>
                                    <div class="stitch-info-value">{$company_data.contact_number_code} {$company_data.contact_number}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Website</div>
                                    <div class="stitch-info-value">{display_no_character($company_data.website)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Email</div>
                                    <div class="stitch-info-value">{$company_data.company_email}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Founding Date</div>
                                    <div class="stitch-info-value">{$company_data.date_founded|date_format:"%d %B %Y"}</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="stitch-detail-section">
                        <div class="stitch-detail-section-header">
                            <h4 class="stitch-detail-section-title">Address Information</h4>
                        </div>
                        {if $company_data.country_name neq '' || $company_data.vState neq '' || $company_data.city neq '' || $company_data.zip_code neq '' || $company_data.company_address neq ''}
                        <div class="stitch-info-box">
                            <div class="stitch-info-grid">
                                <div>
                                    <div class="stitch-info-label">Country</div>
                                    <div class="stitch-info-value">{display_no_character($company_data.country_name)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">State</div>
                                    <div class="stitch-info-value">{display_no_character($company_data.vState)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">City</div>
                                    <div class="stitch-info-value">{display_no_character($company_data.city)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Zipcode</div>
                                    <div class="stitch-info-value">{display_no_character($company_data.zip_code)}</div>
                                </div>
                                <div>
                                    <div class="stitch-info-label">Address</div>
                                    <div class="stitch-info-value">{display_no_character($company_data.company_address)}</div>
                                </div>
                            </div>
                        </div>
                        {else}
                        <div class="stitch-empty-box">
                            <div class="stitch-empty-icon"><i class="ti ti-map-pin"></i></div>
                            <p class="stitch-empty-title">No address information found</p>
                            <p class="stitch-empty-sub">Update the company profile to add office address details.</p>
                        </div>
                        {/if}
                    </div>
                </div>

                <!-- Tab 2: Bank Accounts -->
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
                            <p class="stitch-empty-sub">Add a bank account to configure company payroll and disbursements.</p>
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
