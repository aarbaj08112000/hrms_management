
{if count($bank_data) == 0}
<div class="form-contain stitch-bank-card mb-3">
    <div class="stitch-bank-card-header action-box">
        <input type="hidden" name="bank_id[{$index}]" value="">
        <div class="stitch-bank-card-title">
            <span class="stitch-bank-icon"><i class="ti ti-building-bank"></i></span>
            <span>Bank Account</span>
        </div>
        <div class="stitch-bank-card-actions">
            <label class="stitch-default-toggle" for="default_bank_check_{$index}">
                <input class="form-check-input" type="checkbox" value="Yes" aria-label="Default Account" id="default_bank_check_{$index}" name="defaul_bank[{$index}]" />
                <span>Default Account</span>
            </label>
            <i class="ti ti-trash cursor delete-bank stitch-delete-bank" data-id="" title="Remove Bank Account"></i>
        </div>
    </div>
    <div class="stitch-bank-card-body">
        <div class="row mb-3">
            <div class="col-md-6 col">
                <label for="bank_name" class="form-label">Bank Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="bank_name_{$index}" name="bank_name[{$index}]" placeholder="Enter Bank Name" />
            </div>
            <div class="col-md-6 col">
                <label for="branch_address" class="form-label">Branch Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="branch_address_{$index}" name="branch_address[{$index}]" placeholder="Enter Branch Name" />
            </div>
        </div>
        <div class="row mb-3">
            <div class="col-md-6 col">
                <label for="ifsc_code" class="form-label">IFSC Code <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="ifsc_code_{$index}" name="ifsc_code[{$index}]" placeholder="Enter IFSC Code" />
            </div>
            <div class="col-md-6 col">
                <label for="account_type" class="form-label">Account Type <span class="star_required">*</span></label>
                <select class="form-select form-control" name="account_type[{$index}]" id="account_type_{$index}">
                    <option value="">Select Account Type</option>
                    <option value="Saving">Saving</option>
                    <option value="Current">Current</option>
                    <option value="Domestic">Domestic</option>
                </select>
            </div>
        </div>
        <div class="row mb-0">
            <div class="col-md-6 col">
                <label for="account_number" class="form-label">Account Number <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="account_number_{$index}" name="account_number[{$index}]" placeholder="Enter Account Number" />
            </div>
            <div class="col-md-6 col">
                <label for="account_holder_name" class="form-label">Account Holder Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="account_holder_name_{$index}" name="account_holder_name[{$index}]" placeholder="Enter Account Holder Name" />
            </div>
        </div>
    </div>
</div>

{else}
    {foreach from=$bank_data key=key_val item=bank_data_val}
        <div class="form-contain stitch-bank-card mb-3">
            <div class="stitch-bank-card-header action-box">
                <input type="hidden" name="bank_id[{$key_val}]" value="{$bank_data_val['id']}">
                <div class="stitch-bank-card-title">
                    <span class="stitch-bank-icon"><i class="ti ti-building-bank"></i></span>
                    <span>Bank Account {$key_val + 1}</span>
                </div>
                <div class="stitch-bank-card-actions">
                    <label class="stitch-default-toggle" for="default_bank_check_{$key_val}">
                        <input class="form-check-input" id="default_bank_check_{$key_val}" type="checkbox" value="Yes" aria-label="Default Account" name="defaul_bank[{$key_val}]" {if $bank_data_val['default_bank'] == 'Yes'}checked{/if}/>
                        <span>Default Account</span>
                    </label>
                    <i class="ti ti-trash cursor delete-bank stitch-delete-bank" data-id="{$bank_data_val['id']}" title="Remove Bank Account"></i>
                </div>
            </div>
            <div class="stitch-bank-card-body">
                <div class="row mb-3">
                    <div class="col-md-6 col">
                        <label for="bank_name" class="form-label">Bank Name <span class="star_required">*</span></label>
                        <input type="text" class="form-control" id="bank_name_{$key_val}" name="bank_name[{$key_val}]" value="{$bank_data_val['bank_name']}" placeholder="Enter Bank Name" />
                    </div>
                    <div class="col-md-6 col">
                        <label for="branch_address" class="form-label">Branch Name <span class="star_required">*</span></label>
                        <input type="text" class="form-control" id="branch_address_{$key_val}" name="branch_address[{$key_val}]" value="{$bank_data_val['branch_address']}" placeholder="Enter Branch Name" />
                    </div>
                </div>
                <div class="row mb-3">
                    <div class="col-md-6 col">
                        <label for="ifsc_code" class="form-label">IFSC Code <span class="star_required">*</span></label>
                        <input type="text" class="form-control" id="ifsc_code_{$key_val}" name="ifsc_code[{$key_val}]" value="{$bank_data_val['ifsc_code']}" placeholder="Enter IFSC Code" />
                    </div>
                    <div class="col-md-6 col">
                        <label for="account_type" class="form-label">Account Type <span class="star_required">*</span></label>
                        <select class="form-select form-control" name="account_type[{$key_val}]" id="account_type_{$key_val}">
                            <option value="">Select Account Type</option>
                            <option value="Saving" {if $bank_data_val['account_type'] == 'Saving'}selected{/if}>Saving</option>
                            <option value="Current" {if $bank_data_val['account_type'] == 'Current'}selected{/if}>Current</option>
                            <option value="Domestic" {if $bank_data_val['account_type'] == 'Domestic'}selected{/if}>Domestic</option>
                        </select>
                    </div>
                </div>
                <div class="row mb-0">
                    <div class="col-md-6 col">
                        <label for="account_number" class="form-label">Account Number <span class="star_required">*</span></label>
                        <input type="text" class="form-control" id="account_number_{$key_val}" name="account_number[{$key_val}]" value="{$bank_data_val['account_no']}" placeholder="Enter Account Number" />
                    </div>
                    <div class="col-md-6 col">
                        <label for="account_holder_name" class="form-label">Account Holder Name <span class="star_required">*</span></label>
                        <input type="text" class="form-control" id="account_holder_name_{$key_val}" name="account_holder_name[{$key_val}]" value="{$bank_data_val['account_holder_name']}" placeholder="Enter Account Holder Name" />
                    </div>
                </div>
            </div>
        </div>
    {/foreach}

{/if}