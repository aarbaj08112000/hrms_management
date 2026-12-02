{if count($bank_data) == 0}
<div class="address-sub-block form-contain stitch-bank-card mb-3">
    <div class="stitch-bank-card-header action-box">
        <div class="stitch-bank-card-title">
            <span class="stitch-bank-icon"><i class="ti ti-building-bank"></i></span>
            <span>Bank Account</span>
        </div>
        <div class="stitch-bank-card-actions">
            <label class="stitch-default-toggle" for="mark_as_default_{{$index}}">
                <input type="checkbox" id="mark_as_default_{{$index}}" name="mark_as_default[{$index}]" class="default-check form-check-input" value="Yes" />
                <span>Default Account</span>
            </label>
            <i class="ti ti-trash cursor remove-address stitch-delete-bank" title="Remove Bank Account"></i>
        </div>
    </div>
    <div class="stitch-bank-card-body">
        <div class="row mb-3">
            <div class="col-md-6 col">
                <label for="bank_name" class="form-label">Bank Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="bank_name_{{$index}}" name="bank_name[{$index}]" placeholder="Enter Bank Name">
            </div>
            <div class="col-md-6 col">
                <label for="bank_address" class="form-label">Branch Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="bank_address_{{$index}}" name="bank_address[{$index}]" placeholder="Enter Branch Name">
            </div>
        </div>
        <div class="row mb-3">
            <div class="col-md-6 col">
                <label for="ifsc_code" class="form-label">IFSC Code <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="ifsc_code_{{$index}}" name="ifsc_code[{$index}]" placeholder="Enter IFSC code">
            </div>
            <div class="col-md-6 col">
                <label for="acc_type" class="form-label">Account Type <span class="star_required">*</span></label>
                <select class="form-select form-control acc_type" name="acc_type[{$index}]" id="acc_type_{{$index}}">
                    <option value="">Select Account Type</option>
                    <option value="Current">Current</option>
                    <option value="Domestic">Domestic</option>
                    <option value="Saving">Saving</option>
                </select>
            </div>
        </div>
        <div class="row mb-0">
            <div class="col-md-6 col">
                <label for="acc_numner" class="form-label">Account Number <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="acc_numner_{{$index}}" name="acc_numner[{$index}]" placeholder="Enter Account Number">
            </div>
            <div class="col-md-6 col">
                <label for="acc_holder" class="form-label">Account Holder Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="acc_holder_{{$index}}" name="acc_holder[{$index}]" placeholder="Enter Account Holder Name">
            </div>
        </div>
    </div>
</div>
{else}
{foreach from=$bank_data key=index item=item_val}
<div class="address-sub-block form-contain stitch-bank-card mb-3">
    <input type="hidden" id="bank_id_{{$index}}" value="{$item_val['id']}" name="bank_id[{$index}]">
    <div class="stitch-bank-card-header action-box">
        <div class="stitch-bank-card-title">
            <span class="stitch-bank-icon"><i class="ti ti-building-bank"></i></span>
            <span>Bank Account {$index + 1}</span>
        </div>
        <div class="stitch-bank-card-actions">
            <label class="stitch-default-toggle" for="mark_as_default_{{$index}}">
                <input type="checkbox" id="mark_as_default_{{$index}}" name="mark_as_default[{$index}]" class="default-check form-check-input" value="Yes" {if $item_val['default_bank'] == 'Yes'} checked {/if}/>
                <span>Default Account</span>
            </label>
            <i class="ti ti-trash cursor remove-address stitch-delete-bank" data-id="{$item_val['id']}" title="Remove Bank Account"></i>
        </div>
    </div>
    <div class="stitch-bank-card-body">
        <div class="row mb-3">
            <div class="col-md-6 col">
                <label for="bank_name" class="form-label">Bank Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="bank_name_{{$index}}" name="bank_name[{$index}]" placeholder="Enter Bank Name" value="{$item_val['bank_name']}">
            </div>
            <div class="col-md-6 col">
                <label for="bank_address" class="form-label">Branch Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="bank_address_{{$index}}" name="bank_address[{$index}]" placeholder="Enter Branch Name" value="{$item_val['branch_address']}">
            </div>
        </div>
        <div class="row mb-3">
            <div class="col-md-6 col">
                <label for="ifsc_code" class="form-label">IFSC Code <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="ifsc_code_{{$index}}" name="ifsc_code[{$index}]" placeholder="Enter IFSC code" value="{$item_val['ifsc_code']}">
            </div>
            <div class="col-md-6 col">
                <label for="acc_type" class="form-label">Account Type <span class="star_required">*</span></label>
                <select class="form-select form-control acc_type" name="acc_type[{$index}]" id="acc_type_{{$index}}">
                    <option value="">Select Account Type</option>
                    <option value="Current" {if $item_val['account_type'] == 'Current'} selected {/if}>Current</option>
                    <option value="Domestic" {if $item_val['account_type'] == 'Domestic'} selected {/if}>Domestic</option>
                    <option value="Saving" {if $item_val['account_type'] == 'Saving'} selected {/if}>Saving</option>
                </select>
            </div>
        </div>
        <div class="row mb-0">
            <div class="col-md-6 col">
                <label for="acc_numner" class="form-label">Account Number <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="acc_numner_{{$index}}" name="acc_numner[{$index}]" placeholder="Enter Account Number" value="{$item_val['account_no']}">
            </div>
            <div class="col-md-6 col">
                <label for="acc_holder" class="form-label">Account Holder Name <span class="star_required">*</span></label>
                <input type="text" class="form-control" id="acc_holder_{{$index}}" name="acc_holder[{$index}]" placeholder="Enter Account Holder Name" value="{$item_val['account_holder_name']}">
            </div>
        </div>
    </div>
</div>
{/foreach}
{/if}
