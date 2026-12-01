$(document).ready(function(){

	$("#company_logo_input").on("change", function(){
		var file = this.files && this.files[0];
		if (file) {
			var reader = new FileReader();
			reader.onload = function(e) {
				$("#companyLogoPreview").attr("src", e.target.result);
			};
			reader.readAsDataURL(file);
		}
	});

	$(".submit-config").on("click",function(){
		var flag  = 0;
		var config_arr = [];
		loader()
		var company_id = $("#company_id").val()
		$(".setting-block .config-box .value-box").each(function (i) {
			var value = '';
			if($(this).find("input")[0]['type'] == "checkbox"){
				 value =  $(this).find("input").is(":checked") ? "Yes" : "No";
			}else{
				value =  $(this).find("input").val();
			}
			var id = $(this).attr("data-id");
			var name = $(this).attr("data-name");
			if(value == ""){
				flag = 1;
			}else{
				config_arr.push({"id":id,"value":value,"company_id":company_id,"name":name})
			}
			
		})

		var logoInput = document.getElementById("company_logo_input");
		var logoFile = logoInput && logoInput.files && logoInput.files[0] ? logoInput.files[0] : null;

		function saveConfigs() {
			if(flag == 0 && config_arr.length > 0){
				var data = {config_arr:config_arr}
				$.ajax({
			        type: "POST",
			        url: "master/update_company_config",
			        data: data,
			        success: function (response) {
			          var responseObject = JSON.parse(response);
			          var msg = responseObject.message;
			          var success = responseObject.success;
			          setTimeout(function(){
			            hide_loader();
			            if (parseInt(success) == 1) {
			              toaster("success",msg);
			              setTimeout(function () {
			                window.location.reload();
			              }, 1500);
			            } else {
			              toaster("fails",msg);
			            }
			           },500)
			        },
			        error: function (error) {
			          hide_loader();
			        },
			      });
			}else if (logoFile) {
				hide_loader();
				setTimeout(function () {
					window.location.reload();
				}, 1000);
			}else{
				hide_loader();
				toaster("warning","Please Enter all value.")
			}
		}

		if (logoFile) {
			var formData = new FormData();
			formData.append("company_id", company_id);
			formData.append("company_logo", logoFile);
			$.ajax({
				type: "POST",
				url: "master/update_company_logo",
				data: formData,
				processData: false,
				contentType: false,
				success: function(res) {
					var resObj = typeof res === "string" ? JSON.parse(res) : res;
					if (parseInt(resObj.success) == 1) {
						toaster("success", resObj.message);
						saveConfigs();
					} else {
						hide_loader();
						toaster("fails", resObj.message || "Failed to upload logo.");
					}
				},
				error: function() {
					hide_loader();
					toaster("fails", "Failed to upload logo.");
				}
			});
		} else {
			saveConfigs();
		}
	})
	
})