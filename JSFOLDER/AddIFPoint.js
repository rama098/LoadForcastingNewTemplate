var id;
var test;
var AllFields = [];
var ChildMtrField = [];
var MtrSlno;
$(document).ready(function () {
    $(".modal").modal({
        backdrop: 'static',
        keyboard: false
    })
    $("#AnotherTwoOption,#updateRRNO").addClass('hide');

    $("#ChangeLabel").html('Entity/IF Point: <span class="SpColor">*</span>');

    $('.panel-body').css('display', 'none');

    bindDropdowns_New('BindEHTTypeDrop', '#ddlEHTType', {}, '-- Select EHT Type --')
        .then(() => bindDropdowns_New('BindEscom', '#ddlEscom', {}, '-- Select Escoms --'))
        .then(() => bindDropdowns_New('BindConsumer', '#ddlConsumer', {}, '-- Select Consumer Type --'))
        .then(() => bindDropdowns_New('BindGenType', '#ddlGenerationType', {}, '-- Select Generation Type --'))
        .then(() => bindDropdowns_New('BindVoltage', '#ddlVoltage', {}, '-- Select Voltage --'))
        .catch(error => {

        });

    bindDropdowns_New('BindGNames', '#ddlGName', {}, "-- Select Generation Name's--")
        .then(() => bindDropdowns_New('BindGenType', '#ddlGType', {}, '-- Select Generation Type --'))
        .catch(error => {

        });

    bindDropdowns_New('BindGNames', "#ddlGenName", {}, '-- Select Generation Name --')
        .then(() => bindDropdowns_New('BindVoltage', '#ddlVol', {}, '-- Select Voltage --'))
        .then(() => bindDropdowns_New('BindUnitType', '#ddlType', {}, '-- Select Unit Type --'))
        .catch(error => {

        });

    bindDropdowns_New('BindGNames', '#ddlGenerationName', {}, '-- Select Generation Name --')
        .then(() => bindDropdowns_New('BindVoltage', '#ddlVoltageGen', {}, '-- Select Voltage --'))
        .then(() => bindDropdowns_New('BindCtRatio', '#ddlCtRation', {}, '-- Select CT Ration --'))
        .then(() => bindDropdowns_New('BindPtRation', "#ddlPtRatio", {}, '-- Select PT Ration --'))
        .then(() => bindDropdowns_New('BindMeterMake', '#ddlMeterMake', {}, '-- Select Meter Make --'))
        .then(() => bindDropdowns_New('BindMeterMake', '#ddlMeterCheckCM', {}, '-- Select Meter Make --'))
        .then(() => bindDropdowns_New('BindZoneGen', '#ddlZoneGen', {}, '-- Select Zone --'))
        .catch(error => {
        });
    /*check meter*/
    bindDropdowns_New('BindZoneGen', '#ddlZonechkmtr', {}, '-- Select Zone --')
        .then(() => bindDropdowns_New('BindConsumer', '#ddlconsumerchkmeter', {}, '-- Select Consumer --'))
        .then(() => bindDropdowns_New('BindCtRatio', '#ddlctratiochkmetr', {}, '-- Select CT Ratio --'))
        .then(() => bindDropdowns_New('BindPtRation', '#ddlptratiochkmetr', {}, '-- Select PT Ratio --'))
        .catch(error => {

        });

    bindDropdowns_New('BindZoneGen', '#ddlZone_meter_Details', {}, '-- Select Zone --')
        .then(() => bindDropdowns_New('BindConsumer', '#ddlTypeConscm', {}, '-- Select Consumer Type --'))
        .catch(error => {
            console.error('Error in binding dropdowns:', error);
        });

    //new
    bindDropdowns_New('BindCtRatio', '#ddlCtRationMeter', {}, '-- Select CT Ratio --')
        .then(() => bindDropdowns_New('BindPtRation', '#ddlPtRatioMeter', {}, '-- Select PT Ratio --'))
        .then(() => bindDropdowns_New('BindMeterMake', '#ddlMeterMakeType', {}, '-- Select Meter Make --'))
        .then(() => bindDropdowns_New('BindGenType', '#ddlGenTyper', {}, '-- Select Generation Name --'))
        .then(() => bindDropdowns_New('BindCtRatio', '#ddlCTr', {}, '-- Select CT Ratio --'))
        .then(() => bindDropdowns_New('BindPtRation', '#ddlPtR', {}, '-- Select PT Ratio --'))
        .then(() => bindDropdowns_New('BindMeterMake', '#ddlMtrMake', {}, '-- Select Meter Make --'))
        .catch(error => {
            console.error('Error in binding dropdowns:', error);
        });
    $("#reload").on('click', function () {
        location.href = location.href;
    });
    resetSaveButtons();
    function resetSaveButtons() {
        const buttonIds = ["btnSave", "btnSave2", "btnSave3", "btnSave4", "btnSave5", "btnSave6", "btnSave7", "btnSave8", "btnSave9", "btnSave_PT_Ratio", "btnSave_CT_Ratio", "btnSave_Type_of_meter_make", "btnSave10"];

        buttonIds.forEach(id => {
            document.getElementById(id).innerText = "Save";
        });
    }
    $("#tblConsumer,#btnClear,#btnClear2,#tblGtype,#tblGname,#btnClear3,#btnClear4,#tblGenStation,#btnClear5,#tblUnitType,#btnClear6,#divCGSFile,#tblUnits,#btnClear7,#tblEHt,#tblEntity,#btnClear8,#tblGenerator,#btnClear9,#btnClear_PT_Ratio,#btnClear_Type_of_meter_make,#btnClear_CT_Ratio,#tbl_CT_Ratio,#tbl_PT_Ratio,#tbl_Type_of_Meter_Make,#btnClear10,#tbl_Meter_details").hide();

    $("#chk").on('click', function () {
        UnitsCheck();
    });

    $(".remove-Validation").on('change', function () {
        debugger;
        var dd = $(this);
        var ff = dd.closest(".validation");
        var val = $(`#${this.id}`).val();
        if (val != "") {

        }
    });
    $(".nospace").on("keydown", function (e) {
        if (e.which === 32) {
            alert('No spaces Allowed  Instead of space Place UnderScore');
            return false;
        }
    });
    $('a[data-bs-toggle="tab"]').on('show.bs.tab', function (e) {
        var targetTab = $(e.target).attr('href');
        var tabToTableMap = {
            '#AddEntity-tab': "#idTblEntity",
            '#AddMeter_Details_tab': '#div_meter_Details',
            '#AddGenerator': ['#idTblGenerator', '#idTblGenerator1'],
        };

        var targetTable = tabToTableMap[targetTab];
        $("#idTblCon, #idTblGtype, #idTblGname, #idTblUnit, #idTblGenStation,#idTblMstUnits,#idTblEht,#idTblEntity,#div_CT_Ratio,#div_PT_Ratio,#div_Type_of_Meter_Make,#idTblGenerator,#idTblGenerator1,#div_meter_Details").addClass('hide');
        if (targetTable) {
            $(targetTable).removeClass('hide');
        }
    });
    $("#ddlRRNo").on('change', function () {
        AddDivs();
    });
});
//
const CalculateCap = (element, type) => {
    debugger;
    var totalCapacity = 0;

    var ifid = $("#ddlIfPointscm").val();

    $.ajax({
        type: 'POST',
        dataType: 'JSON',
        contentType: 'application/json;charset-utf-8',
        url: 'AddIFPointEntityDetails_Changed.aspx/CalculateCap',
        data: JSON.stringify({ ifid: ifid, cap: totalCapacity }),
        async: true,
        success: function (responds) {
            if (responds.d != null) {
                if (responds.d != "0") {
                    $(".capp").each(function () {
                        var value = parseFloat($(this).val()) || 0;
                        totalCapacity += value;
                    });
                    if (totalCapacity > responds.d) {
                        SweetAlert("Entered capacity is exceded...!", "warning", 'btn btn-warning').then(() => {
                            $(`#${element.id}`).val('');
                        });
                    }
                } else {
                }
            } else {
            }
        },
        error: function (error) {
            alert(error);
        }
    });
}
const CheckMainChild = (element) => {
    debugger;
    //var val = $(`#${element.id}`).val();

    var MtrNumSet = new Set();

    $('.mtr').each(function () {
        var mtrVal = $(this).val();

        if (mtrVal != "") {
            if (MtrNumSet.has(mtrVal)) {
                SweetAlert('Mtr Number Cannot be Same', 'warning', 'btn btn-warning').then(() => {
                    $(this).val('');
                });
            } else {
                MtrNumSet.add(mtrVal);
            }
        }
    });
}
//
const Binding_IP_POINT_Entity_MD = () => {

    $("#StnDetails").addClass('hide');
    $("#ddlIfPointscm").empty();

    var zoness = $("#ddlZone_meter_Details").val();
    var circless = $("#ddlCircle_meter_Details").val();
    var divisionss = $("#ddlDivision_meter_Details").val();

    $("#ddlRRNo,#ddlSubIdcm").val('0').trigger('change');
    if (zoness != '0' && circless != '0' && circless != null && divisionss != '0' && divisionss != null) {
        var consumers = $("#ddlTypeConscm").val();
        var consumers_text = $("#ddlTypeConscm option:selected").text().trim();
        var substationss = $("#ddlSubIdcm").val();

        if (consumers_text == "NCEP" || consumers_text == "EHT") {
            bindDropdowns_New('Bind_ENTITY', '#ddlIfPointscm', {
                zone: zoness, circle: $("#ddlCircle_meter_Details").val(), division: $("#ddlDivision_meter_Details").val(),
                consumer: consumers
            }, '-- Select Entity Name --')
                .then(() => {
                    $("#idRRNODrop,#remarks").removeClass('hide');
                    $("#AnotherTwoOption").addClass('hide');
                    $('#divSubStation').addClass('hide');
                    $("#exitsDetail").addClass('hide')
                });
        } else {
            $("#AnotherTwoOption,#MainMeter,#CheckMeter").removeClass('hide');
            $("#idRRNODrop,#remarks,#exitsDetail").addClass('hide');
            $('#divSubStation').removeClass('hide');
            $('#ddlIfPointscm,#repeaterscells').empty();
        }
    }
    else {
        $("#exitsDetail").addClass('hide')
        $("#ddlIfPointscm").empty();
        SweetAlert("Please Select All Required Fields", 'warning', 'btn btn-warning').then((value) => {
            if (value) {
                bindDropdowns_New('BindConsumer', '#ddlTypeConscm', {}, '-- Select Consumer Type --').then(() => {
                    $("#idRRNODrop,#remarks").addClass('hide');
                });
            }
        });
    }
}
const ChangeDropDowns = (dropDown) => {
    var val = $(dropDown).val();

    bindDropdowns_New('BindConsumer', '#ddlTypeConscm', {}, '-- Select Consumer Type --').then(() => {
        $("#idRRNODrop,#remarks").addClass('hide');

    }).then(() => {
        if (dropDown.id == 'ddlZone_meter_Details') {
            if (val != '0') {
                bindDropdowns_New('BindCircle', '#ddlCircle_meter_Details', { zone: $("#ddlZone_meter_Details").val() }, '-- Select Circle --');
                $("#ddlCircle_meter_Details").empty();
                $("#ddlDivision_meter_Details").empty();
            } else {
                $("#ddlCircle_meter_Details,#ddlDivision_meter_Details").empty();
                $("#ddlTypeConscm").val('0').trigger('change');
            }
        }
        else if (dropDown.id == 'ddlCircle_meter_Details') {
            if (val != '0') {
                bindDropdowns_New('BindDivision', '#ddlDivision_meter_Details', { circle: $("#ddlCircle_meter_Details").val() }, '-- Select Division --');
                $("#ddlDivision_meter_Details").empty();
            } else {
                $("#ddlDivision_meter_Details").empty();
                $("#ddlTypeConscm").val('0').trigger('change');
            }
        }
        else if (dropDown.id == 'ddlDivision_meter_Details') {
            if (val != '0') {
                bindDropdowns_New('BindStation', '#ddlSubIdcm', { division: $("#ddlDivision_meter_Details").val() }, '-- Select Sub-Station --');
            } else {
                $("#ddlSubIdcm").empty();
                $("#ddlTypeConscm").val('0').trigger('change');
            }
        }
    });
}
const change_substation = () => {
    var consumers = $("#ddlTypeConscm").val();
    var substationss = $("#ddlSubIdcm").val();

    if (consumers != '0' && substationss != '0') {
        bindDropdowns('Bind_IF_POINT', '#ddlIfPointscm', {
            substation: substationss, division: $("#ddlDivision_meter_Details").val(),
            consumer: consumers
        }, '-- Select IF POINT Name --');
    } else {
        $("#ddlIfPointscm").empty();
    }

}
async function AddDivs() {
    $("#repeaterscells").removeClass('hide');
    AllFields = [];
    var selectedValue = $("#ddlRRNo").val();
    var repeaterContainer = $('#repeaterscells');

    repeaterContainer.empty();

    if (selectedValue > 0) {
        for (var i = 1; i <= selectedValue; i++) {
            var cardDiv = $('<div>', { class: 'panel panel-inverse' });


            var cardHeader = $('<div>', { class: 'panel-heading' });
            var panelTitle = $('<h4>', { class: 'panel-title text-center', text: `RRNO - ${i}` });
            cardHeader.append(panelTitle);
            cardDiv.append(cardHeader);


            var alertDiv = $('<div>', { class: 'alert alert-info rounded-0 mb-0' });
            var fieldset = $('<fieldset>');
            var rowDiv = $('<div>', { class: 'row' });


            var inputs = [
                { label: `RRNO:`, placeholder: 'Enter RR Number', id: 'txtRRNO-' + i, class: 'form-control', isRequired: true, msg: 'Enter RR Number', onch: 'onchangeRRno(this);' },
                { label: 'Meter Date of Commission:', id: 'txtMeterDate' + i, class: 'form-control datepicker-autoClose_future', isRequired: true, extraAttributes: { 'onkeypress': 'return false', 'data-date-format': 'dd-mm-yyyy' }, msg: 'Choose Date of Commission' },
                { label: 'Select Types:', id: 'ddlRepType' + i, class: 'form-select', isRequired: true, msg: 'Select Type' },
                { label: 'Main Meter No:', id: 'txtMainMeterNO' + i, class: 'form-control', isRequired: true, msg: 'Enter Main Meter Number', onch: 'onChangeMainMtr(this);' },
                { label: 'Check Meter No:', id: 'txtCheckMeterNO' + i, class: 'form-control', isRequired: true, msg: 'Enter Check Meter Number', onch: 'onchangeChkMtr(this);' },
                { label: 'Select CT Ratio:', id: 'ddlCtRatio' + i, class: 'default-select2', isRequired: true, msg: 'Select CT Ratio' },
                { label: 'Main Meter MF:', id: 'txtMainMeterMF' + i, class: 'form-control', isRequired: true, onkeypress: 'return isNumberKey(event)', msg: 'Enter Main Meter MF' },
                { label: 'Check Meter MF:', id: 'txtCheckMeterMF' + i, class: 'form-control', isRequired: true, onkeypress: 'return isNumberKey(event)', msg: 'Enter Check Meter MF' },
                { label: 'Select PT Ratio:', id: 'ddlPtRatio' + i, class: 'default-select2', isRequired: true, msg: 'Select PT Ration' },
                { label: 'Imp', id: 'inlineRadio3-M' + i, class: 'form-check-input', isRequired: false, type: 'checkbox' },
                { label: 'Imp', id: 'inlineRadio4-C' + i, class: 'form-check-input', isRequired: false, type: 'checkbox' },
                { label: 'Meter Type(Make):', id: 'ddlMeterTypeRep' + i, class: 'default-select2', isRequired: true, msg: 'Select Meter Make Type' }
            ];

            inputs.forEach(function (input) {
                var colDiv = $('<div>', { class: 'col-4' });
                var label = $('<label>', { class: 'form-label' });


                if (input.isRequired) {
                    label.html(input.label + ' <span class="SpColor">*</span>');
                } else {
                    label.text(input.label);
                }

                var inputField;
                if (input.id.includes('ddl')) {

                    inputField = $('<select>', { id: input.id, class: input.class });

                    colDiv.append(label).append(inputField);


                    if (input.isRequired) {
                        var validationSpan = $('<span>', { class: 'validation' });
                        colDiv.append(validationSpan);
                    }

                    rowDiv.append(colDiv);
                    inputField.select2();

                } else if (input.type === 'checkbox') {

                    var checkboxContainer = $('<div>', { class: 'form-check mt-4' });
                    inputField = $('<input>', { id: input.id, class: input.class, type: input.type, name: 'rdoStatus', value: 'R' });
                    var checkboxLabel = $('<label>', { class: 'form-label', for: input.id, html: `${input.label} <i class="bi bi-arrow-right"></i> Exp` });

                    checkboxContainer.append(inputField).append(checkboxLabel);
                    colDiv.append(checkboxContainer);
                    rowDiv.append(colDiv);
                }
                else {

                    inputField = $('<input>', { id: input.id, class: input.class, placeholder: input.placeholder, onchange: input.onch });


                    if (input.extraAttributes) {
                        $.each(input.extraAttributes, function (key, value) {
                            inputField.attr(key, value);
                        });
                    }

                    if (input.class.includes('datepicker-autoClose_future')) {
                        inputField.datepicker({
                            autoclose: true,
                            format: 'dd-mm-yyyy',
                            todayHighlight: true,
                            endDate: new Date()
                        }).datepicker('update', new Date());
                    }
                    if (input.id.includes('txt')) {
                        $(inputField).on("keydown", function (e) {
                            if (e.which === 32) {
                                e.preventDefault();
                                alert('No spaces allowed. Use an underscore (_) instead.');
                            }
                        });
                    }
                    if (input.onkeypress) {
                        inputField.attr('onkeypress', input.onkeypress);
                    }

                    colDiv.append(label).append(inputField);

                    if (input.isRequired) {
                        var validationSpan = $('<span>', { class: 'validation' });
                        colDiv.append(validationSpan);
                    }

                    rowDiv.append(colDiv);
                }

                AllFields.push({ label: input.label, id: input.id, req: input.isRequired, msg: input.msg, types: input.type });
            });
            fieldset.append(rowDiv);
            alertDiv.append(fieldset);
            cardDiv.append(alertDiv);
            repeaterContainer.append(cardDiv);
            $("#remarks").removeClass('hide');
        }
        if (AllFields.length > 0) {

            for (let field of AllFields) {
                if (field.id.includes('ddlRepType')) {
                    await bindDropdowns_New('BindUnitType', `#${field.id}`, {}, '-- Select Unit Type --');
                } else if (field.id.includes('ddlCtRatio')) {
                    await bindDropdowns_New('BindCtRatio', `#${field.id}`, {}, '-- Select CT Ratio --');
                } else if (field.id.includes('ddlPtRatio')) {
                    await bindDropdowns_New('BindPtRation', `#${field.id}`, {}, '-- Select PT Ratio --');
                } else if (field.id.includes('ddlMeterTypeRep')) {
                    await bindDropdowns_New('BindMeterMake', `#${field.id}`, {}, '-- Select Meter Make --')
                }
            }
        }
    }
    else {
        $("#repeaterscells").addClass('hide');
    }
}
const onchangeChkMtr1 = (element) => {
    var val = $(`#${element.id}`).val();
    if (val != "") {
        $.ajax({
            type: "Post",
            dataType: 'json',
            contentType: "application/json;charset-utf-8",
            url: 'AddIFPointEntityDetails_Changed.aspx/CheckMeter',
            data: JSON.stringify({ meterNum: val }),
            async: true,
            success: function (responds) {
                if (responds.d != null) {
                    var data = responds.d;
                    if (data = "exits") {
                        SweetAlert('Check Meter Number Already Exists', 'warning', 'btn btn-warning').then(() => {
                            $(`#${element.id}`).val('');
                        });
                    }
                }
            },
            error: function (error) {
            }
        });
    }

    var chkVal = $(`#${element.id}`).val();
    var mainVal = $('#txtMainMeterNum').val();

    if (chkVal != "" && mainVal == chkVal) {
        SweetAlert('Main & Check Meter cannot be same', 'warning', 'btn btn-warning').then(() => {
            $(`#${element.id}`).val('');
        })
    }
}
const onchangeMainMtr = (element) => {
    var val = $(`#${element.id}`).val();
    if (val != "") {
        $.ajax({
            type: "Post",
            dataType: 'json',
            contentType: "application/json;charset-utf-8",
            url: 'AddIFPointEntityDetails_Changed.aspx/CheckMeter',
            data: JSON.stringify({ meterNum: val }),
            async: true,
            success: function (responds) {
                if (responds.d != null) {
                    var data = responds.d;
                    if (data = "exits") {
                        SweetAlert('Main Meter Number Already Exists', 'warning', 'btn btn-warning').then(() => {
                            $(`#${element.id}`).val('');
                        });
                    }
                }
            },
            error: function (error) {
                alert(error);
            }
        });
    }

    var mainVal = $(`#${element.id}`).val();
    var chkVal = $("#txtCheckMeterNum").val();
    if (mainVal != "" && mainVal == chkVal) {
        SweetAlert('Main & Check Meter cannot be same', 'warning', 'btn btn-warning').then(() => {
            $(`#${element.id}`).val('');
        });
    }
}
const onchangeRRno = (element) => {
    var RRNo = $(`#${element.id}`).val();
    if (RRNo != "") {
        $.ajax({
            type: "POST",
            dataType: "json",
            contentType: "application/json;charset=utf-8",
            url: "AddIFPointEntityDetails_Changed.aspx/CheckRRNo",
            data: JSON.stringify({ RRNo: RRNo }),
            async: true,
            success: function (responds) {
                if (responds.d != null) {
                    if (responds.d == "exits") {
                        SweetAlert('RRNo Already Exists', 'warning', 'btn btn-warning').then(() => {
                            $(`#${element.id}`).val('');
                        });
                    }
                }
            },
            error: function (errorText) {
                alert(errorText);
            }
        });
    }
    var filteredFields = AllFields.filter((field) => field.label === "RRNO:");
    var seenValues = new Set();
    filteredFields.forEach((field) => {
        var value = $(`#${field.id}`).val();
        if (value !== "") {
            if (seenValues.has(value)) {
                SweetAlert('RRNO Cannot be Same', 'warning', 'btn btn-warning').then(() => {
                    $(`#${field.id}`).val('');
                });
            } else {
                seenValues.add(value);
            }
        }
    });
}
const onchangeChkMtr = (element) => {
    var val = $(`#${element.id}`).val();
    if (val != "") {
        $.ajax({
            type: "Post",
            dataType: 'json',
            contentType: "application/json;charset-utf-8",
            url: 'AddIFPointEntityDetails_Changed.aspx/CheckMeter',
            data: JSON.stringify({ meterNum: val }),
            async: true,
            success: function (responds) {
                if (responds.d != null) {
                    var data = responds.d;
                    if (data = "exits") {
                        SweetAlert('Check Meter Already Exists', 'warning', 'btn btn-warning').then(() => {
                            $(`#${element.id}`).val('');
                        });
                    }
                }
            },
            error: function (error) {
                alert(error);
            }
        });

        var filteredFields = AllFields.filter((field) => field.label == "Check Meter No:" || field.label == "Main Meter No:");

        var seenValues = new Set();
        filteredFields.filter((field) => {
            var value = $(`#${field.id}`).val();
            if (value != "") {
                if (seenValues.has(value)) {
                    SweetAlert('Check Mtr Number Cannot be Same', 'warning', 'btn btn-warning').then(() => {
                        $(`#${element.id}`).val('');
                    });
                } else {
                    seenValues.add(value);
                }
            }
        });
    }
    var Chkval = $(`#${element.id}`).val();

    let numberPart = element.id.replace(/\D/g, "");

    var MainVal = $(`#txtMainMeterNO${numberPart}`).val();
    if (Chkval == MainVal) {
        SweetAlert('Main Meter & Check Meter Number Cannot be Same', 'warning', 'btn btn-warning').then(() => {
            $(`#${element.id}`).val('');
        });
    }
}
const onChangeMainMtr = (element) => {
    var val = $(`#${element.id}`).val();
    if (val != "") {
        $.ajax({
            type: "Post",
            dataType: 'json',
            contentType: "application/json;charset-utf-8",
            url: 'AddIFPointEntityDetails_Changed.aspx/CheckMeter',
            data: JSON.stringify({ meterNum: val }),
            async: true,
            success: function (responds) {
                if (responds.d != null) {
                    var data = responds.d;
                    if (data = "exits") {
                        SweetAlert('Main Meter Already Exists', 'warning', 'btn btn-warning').then(() => {
                            $(`#${element.id}`).val('');
                        });
                    }
                }
            },
            error: function (error) {
                alert(error);
            }
        });
    }

    var MainMtr = $(`#${element.id}`).val();
    let numberPart = element.id.replace(/\D/g, "");
    var Chkval = $(`#txtCheckMeterNO${numberPart}`).val();
    if (Chkval == MainMtr) {
        SweetAlert('Main Meter & Check Meter Number Cannot be Same', 'warning', 'btn btn-warning').then(() => {
            $(`#${element.id}`).val('');
        });
    }

    var filterFields = AllFields.filter((field) => field.label == "Main Meter No:" || field.label == "Check Meter No:");

    var sett = new Set();

    filterFields.filter((field) => {
        var value = $(`#${field.id}`).val();
        if (value != "") {
            if (sett.has(value)) {
                SweetAlert('Main Meter  Number Cannot be Same', 'warning', 'btn btn-warning').then(() => {
                    $(`#${element.id}`).val('');
                });
            } else {
                sett.add(value);
            }
        }
    });
}
//new
const ValidateSavePluse = (element) => {
    if (validateModal("validate-Modal", '')) {
        Save_Update_delete_Data("#AddMeter_Details_tab_new");
    }
}
const ValidatePluse = (element) => {
    if (validateModal("validate-Modal", element)) {
        ClickPluse(element);
    }
}
var rowCount = 1;
var trashId = "#btnDeleteMtr";
const ClickPluse = (element) => {
    $(trashId).removeClass('hide');

    var tbody = $(element).closest("tbody");
    var newRow = `<tr>
                            <td><input id="txtGenName_${rowCount}" class="form-control" /><span class="validation"></span></td>
                            <td><input id="txtRRNUMBER_${rowCount}" class="form-control rrnoValid" onchange="onChangeChildRRNO(this);"/><span class="validation"></span></td>
                            <td><input id="txtCapa_${rowCount}" class="form-control capp" onkeypress="return isFloatNumber(this,event);" onchange="CalculateCap(this,'');"/><span class="validation"></span></td>
                            <td><input id="txtMainMtr_${rowCount}" class="form-control mtr" onchange="CheckMainChild(this);" /><span class="validation"></span></td>
                            <td><input id="txtMainMF_${rowCount}" class="form-control" onkeypress="return isFloatNumber(this,event);"/><span class="validation"></span></td>
                            <td>
                             <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="inlineRadiotMainImp_${rowCount}" name="rdoStatus_${rowCount}" value="R">
                                <label class="form-label" for="inlineRadiotMainImp_${rowCount}">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                             </div>
                            </td>
                            <td><input id="txtCheckMtr_${rowCount}" class="form-control mtr" onchange="CheckMainChild(this);"/><span class="validation"></span></td>
                            <td><input id="txtCHkMf_${rowCount}" class="form-control" onkeypress="return isFloatNumber(this,event);"/><span class="validation"></span></td>
                            <td>
                              <div class="form-check">
                                 <input class="form-check-input" type="checkbox" id="inlineRadiotChkImp_${rowCount}" name="rdoStatus_${rowCount}" value="R">
                                 <label class="form-label" for="inlineRadiotChkImp_${rowCount}">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                              </div>
                            </td>
                            <td><select id="ddlGenTyper_${rowCount}" class="form-select"></select><span class="validation"></span></td>
                            <td><select id="ddlMtrMake_${rowCount}" class="form-select"></select><span class="validation"></span></td>
                            <td><select id="ddlCTr_${rowCount}" class="form-select"></select><span class="validation"></span></td>
                            <td><select id="ddlPtR_${rowCount}" class="form-select"></select><span class="validation"></span></td>
                            <td>
                       <i class="fa fa-circle-plus ms-2 fs-20px text-primary" id='btnMtr_${rowCount}' onclick="ValidatePluse(this);" type="button"></i>
                       <i id="btnDeleteMtr_${rowCount}" class="bi bi-trash3-fill ms-2 fs-20px text-primary hide" onclick="RemoveRow(this);" type="button"></i>
                            </td>
                   </tr>`;
    var fields = [
        { field: `txtGenName_${rowCount}`, msg: 'Enter Generation', label: 'Generation' },
        { field: `txtRRNUMBER_${rowCount}`, msg: 'Enter RRNo', label: 'RRNo' },
        { field: `txtCapa_${rowCount}`, msg: 'Enter Capacity', label: 'Capacity' },
        { field: `txtMainMtr_${rowCount}`, msg: 'Enter Main Meter Number', label: 'MainMtr' },
        { field: `txtMainMF_${rowCount}`, msg: 'Enter Main Meter MF', label: 'MainMF' },
        { field: `txtCheckMtr_${rowCount}`, msg: 'Enter Check Meter Number', label: 'ChkMtr' },
        { field: `txtCHkMf_${rowCount}`, msg: 'Enter Check Meter MF', label: 'ChkMF' },
        { field: `ddlGenTyper_${rowCount}`, msg: 'Enter Gen Type', label: 'Gentype' },
        { field: `ddlMtrMake_${rowCount}`, msg: 'Enter Mtr Make', label: 'MtrMake' },
        { field: `ddlCTr_${rowCount}`, msg: 'Select CT', label: 'ct' },
        { field: `ddlPtR_${rowCount}`, msg: 'Select PT', label: 'pt' },
        { field: `inlineRadiotMainImp_${rowCount}`, msg: '', label: 'MainCheckBox' },
        { field: `inlineRadiotChkImp_${rowCount}`, msg: '', label: 'ChkBox' }
    ];

    ChildMtrField.push(...fields);

    trashId = `#btnDeleteMtr_${rowCount}`;
    BindModalDropDowns(`ddlGenTyper_${rowCount}`, `ddlCTr_${rowCount}`, `ddlPtR_${rowCount}`, `ddlMtrMake_${rowCount}`);
    rowCount++;
    tbody.append(newRow);
}
const RemoveRow = (btn) => {

    var row = $(btn).closest("tr");
    var rowId = row.find("input, select").first().attr("id");
    var rowIndex = rowId ? rowId.match(/_[A-Za-z0-9]+/)[0] : null;

    if (rowIndex !== null) {
        ChildMtrField = ChildMtrField.filter(field => !field.field.includes(`${rowIndex}`));
    }
    $(btn).closest("tr").remove();

    row.remove();

}
const BindModalDropDowns = (gen, ct, pt, mtrMake) => {
    return bindDropdowns_New('BindGenType', `#${gen}`, {}, '-- Select Generation Name --')
        .then(() => bindDropdowns_New('BindCtRatio', `#${ct}`, {}, '-- Select CT Ratio --'))
        .then(() => bindDropdowns_New('BindPtRation', `#${pt}`, {}, '-- Select PT Ratio --'))
        .then(() => bindDropdowns_New('BindMeterMake', `#${mtrMake}`, {}, '-- Select Meter Make --'))
}
const CheckMeterOnchange = (element) => {
    debugger;
    var val = $(`input[id=${element.id}]:checked`).val();



    $("#CheckMeterDiv").toggleClass('hide', val !== "R");

}
const IFPointOnchange = (element, flag) => {
    $("#loaderShow").show();
    var IFPoint = $(`#${element}`).val();
    if (IFPoint != '0') {
        $.ajax({
            type: 'Post',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: 'AddIFPointEntityDetails_Changed.aspx/BindStnData',
            data: JSON.stringify({ IFPoint: IFPoint }),
            async: true,
            success: function (response) {
                debugger;
                if (response.d != null) {
                    var data = response.d;
                    $("#lblCapacity").text(data[0][3]);
                    $("#lblStnDate").text(data[0][2]);
                    $("#lblStationName").text(data[0][1]);
                    $("#lblVol").text(data[0][0]);
                    $("#StnDetails").removeClass('hide');
                } else {
                    $("#StnDetails").addClass('hide');
                }
            },
            error: function (error) {

            }
        });
        if (!flag) {
            $.ajax({
                type: 'Post',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: 'AddIFPointEntityDetails_Changed.aspx/BindExitsMeterDetails',
                data: JSON.stringify({ IFPoint: IFPoint }),
                async: true,
                success: function (responds) {
                    if (responds.d != null) {
                        BindExitsDetails(responds.d, responds.d.length);
                    } else {
                        $("#loaderShow").hide();
                    }
                },
                error: function (error) {

                }
            })
        }
    }
    else {
        $("#StnDetails,#exitsDetail").addClass('hide');
    }
}
const BindExitsDetails = (data, length) => {

    $("#exitsDetail").removeClass('hide');
    AllFields = [];
    var selectedValue = length;
    var ExitsDetailsContainer = $('#exitsDetail');

    ExitsDetailsContainer.empty();

    if (selectedValue > 0) {
        for (var i = 1; i <= selectedValue; i++) {
            var cardDiv = $('<div>', { class: 'panel panel-inverse' });


            var cardHeader = $('<div>', { class: 'panel-heading' });
            var panelTitle = $('<h4>', { class: 'panel-title text-center', text: `RRNO - ${i}` });
            cardHeader.append(panelTitle);
            cardDiv.append(cardHeader);


            var alertDiv = $('<div>', { class: 'alert alert-info rounded-0 mb-0' });

            var cardRow = $('<div>', { class: 'row p-2 border border-dark rounded-4 mt-1' });


            var inputs = [
                { label: `RRNO: `, placeholder: 'Enter RR Number', id: 'lblRRNO-' + i, class: '' },
                { label: 'Meter Date of Commission: ', id: 'lblMeterDate' + i, class: '' },
                { label: 'Types: ', id: 'lblRepType' + i, class: '', },
                { label: 'Main Meter No: ', id: 'lblMainMeterNO' + i, class: '' },
                { label: 'Check Meter No: ', id: 'lblCheckMeterNO' + i, class: '' },
                { label: 'CT Ratio: ', id: 'lblCtRatio' + i, class: '' },
                { label: 'Main Meter MF: ', id: 'lblMainMeterMF' + i, class: '' },
                { label: 'Check Meter MF: ', id: 'lblCheckMeterMF' + i, class: '' },
                { label: 'PT Ratio: ', id: 'lblPtRatio' + i, class: '' },
                { label: 'Main Meter Generation: ', id: 'lblinlineRadio3-M' + i, class: '' },
                { label: 'Check Meter Generation: ', id: 'lblinlineRadio4-C' + i, class: '' },
                { label: 'Meter Type(Make): ', id: 'lblMeterTypeRep' + i, class: '' }
            ];

            inputs.forEach(function (tag, index) {
                var colDiv = $('<div>', { class: 'col-4 mt-2' });


                var label = $('<label>', { for: tag.id, class: tag.class }).text(tag.label);

                var badgeSpan = "";

                if (tag.id.includes('lblMainMeterNO')) {
                    badgeSpan = $('<span>', { id: tag.id, class: 'fw-800', text: data[i - 1][3] });
                    var pulseButton = $('<i>', {
                        type: 'button',
                        class: 'fa fa-circle-plus ms-2 fs-20px text-primary',
                        onclick: `onclickPluse(this,'${data[i - 1][3]}');`
                    });

                    label.append(badgeSpan);
                    label.append(pulseButton);
                    colDiv.append(label);


                } else {
                    badgeSpan = $('<span>', { id: tag.id, class: 'fw-800', text: data[i - 1][index] });

                    label.append(badgeSpan);
                    colDiv.append(label);
                }

                cardRow.append(colDiv);
            });
            cardDiv.append(cardRow);

            ExitsDetailsContainer.append(cardDiv);

            $('#exitsDetail').removeClass('hide');
        }

    }
    else {
        $("#exitsDetail").addClass('hide');
    }
    $("#loaderShow").hide();

}
const onclickPluse = (element, MainMtr) => {
    debugger;
    MtrSlno = MainMtr;

    $.ajax({
        type: 'POST',
        dataType: 'JSON',
        contentType: 'application/json;charset-utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/Bind_ChildMeter_Details',
        data: JSON.stringify({ MtrSlno: MtrSlno }),
        success: function (respondse) {
            if (respondse.d != null) {
                AssingExistChildMtr_Details(JSON.parse(respondse.d), element);
            } else {
                AssingExistChildMtr_Details(respondse.d);
            }
        }, error: function (error) {

        }

    });
    $("#MeterDetails_Config_modal").modal('show');
}
const AssingExistChildMtr_Details = (data, element) => {
    debugger;
    ChildMtrField = [];
    var tbody = $("#bodyyy").closest("tbody");
    tbody.empty();
    var newRow;
    if (data != null) {
        data.forEach((content, rowCount_up) => {
            newRow += `<tr>
         <td><input id="txtGenName_UP${rowCount_up}" class="form-control" value="${content.GENERATOR_NAME}" disabled/><span class="validation"></span></td>
         <td><input id="txtRRNUMBER_UP${rowCount_up}" class="form-control rrnoValid" value="${content.RRNO}" onchange="onChangeChildRRNO(this);" disabled/><span class="validation"></span></td>
         <td><input id="txtCapa_UP${rowCount_up}" class="form-control capp" onkeypress="return isFloatNumber(this,event);" onchange="CalculateCap(this,'edit');" value="${content.CAPACITY}" disabled/><span class="validation"></span></td>
         <td><input id="txtMainMtr_UP${rowCount_up}" class="form-control mtr" onchange="CheckMainChild(this);" value="${content.MAIN_MTRSLNO}" disabled/><span class="validation"></span></td>
         <td><input id="txtMainMF_UP${rowCount_up}" class="form-control" onkeypress="return isFloatNumber(this,event);" value="${content.MAIN_MF}" disabled/><span class="validation"></span></td>
         <td>
             <div class="form-check">
         <input class="form-check-input" type="checkbox" id="inlineRadiotMainImp_UP${rowCount_up}" name="rdoStatus_UP${rowCount_up}" value="R" 
              ${content.MAIN_IMP === "REVERSE" ? "checked" : ""} disabled>
              <label class="form-label" for="inlineRadiotMainImp_UP${rowCount_up}">Imp <i class="bi bi-arrow-right"></i>Exp</label>
          </div>
          </td>
         <td><input id="txtCheckMtr_UP${rowCount_up}" class="form-control mtr" onchange="CheckMainChild(this);" value='${content.CHK_MTRSLNO}' disabled/><span class="validation"></span></td>
         <td><input id="txtCHkMf_UP${rowCount_up}" class="form-control" onkeypress="return isFloatNumber(this,event);" value='${content.CHK_MF}' disabled/><span class="validation"></span></td>
         <td>
          <div class="form-check">
           <input class="form-check-input" type="checkbox" id="inlineRadiotChkImp_UP${rowCount_up}" name="rdoStatus_UP${rowCount_up}" value="R" 
            ${content.CHK_IMP === "REVERSE" ? "checked" : ""} disabled>
           <label class="form-label" for="inlineRadiotChkImp_UP${rowCount_up}">Imp <i class="bi bi-arrow-right"></i>Exp</label>
           </div>
        </td>

         <td><select id="ddlGenTyper_UP${rowCount_up}" class="form-select" disabled></select><span class="validation"></span></td>
         <td><select id="ddlMtrMake_UP${rowCount_up}" class="form-select" disabled></select><span class="validation"></span></td>
         <td><select id="ddlCTr_UP${rowCount_up}" class="form-select" disabled></select><span class="validation"></span></td>
         <td><select id="ddlPtR_UP${rowCount_up}" class="form-select" disabled></select><span class="validation"></span></td>
         <td>

         <button id="btnUpdate_UP${rowCount_up}_${content.Main_Id}','${content.chk_ID}" class="btn btn-primary bi bi-save btnUpdate" type="button" onclick="UpdateChildRow(this);" style="display:none;"></button>
         <button id="btnCancel_UP${rowCount_up}"  class="bi bi-x-circle btn btn-danger btnCancel" type="button" onclick="CancelChildRow(this);" style="display:none;"></button>
         <button id="btnEdit_UP${rowCount_up}" class="btn btn-primary bi bi-pencil-square btnEdit"  onclick="EditChildRow(this);" type="button"></button>
         </td>
</tr>`;
            BindModalDropDowns(`ddlGenTyper_UP${rowCount_up}`, `ddlCTr_UP${rowCount_up}`, `ddlPtR_UP${rowCount_up}`, `ddlMtrMake_UP${rowCount_up}`).then(() => {
                $(`#ddlGenTyper_UP${rowCount_up}`).val(content.GENID);
                $(`#ddlCTr_UP${rowCount_up}`).val(content.CTID);
                $(`#ddlPtR_UP${rowCount_up}`).val(content.PTID);
                $(`#ddlMtrMake_UP${rowCount_up}`).val(content.Mtr_Make_Id);
            });
        });
    }

    newRow += `<tr>
                            <td><input id="txtGenName_C" class="form-control" /><span class="validation"></span></td>
                            <td><input id="txtRRNUMBER_C" class="form-control rrnoValid" onchange="onChangeChildRRNO(this);" /><span class="validation"></span></td>
                            <td><input id="txtCapa_C" class="form-control capp" onkeypress="return isFloatNumber(this,event);" onchange="CalculateCap(this,'');"/><span class="validation"></span></td>
                            <td><input id="txtMainMtr_C" class="form-control mtr" onchange="CheckMainChild(this);" /><span class="validation"></span></td>
                            <td><input id="txtMainMF_C" class="form-control" onkeypress="return isFloatNumber(this,event);"/><span class="validation"></span></td>
                            <td>
                             <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="inlineRadiotMainImp_C" name="rdoStatus" value="R">
                                <label class="form-label" for="inlineRadiotMainImp">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                             </div>
                            </td>
                            <td><input id="txtCheckMtr_C" class="form-control mtr" onchange="CheckMainChild(this);"/><span class="validation"></span></td>
                            <td><input id="txtCHkMf_C" class="form-control" onkeypress="return isFloatNumber(this,event);"/><span class="validation"></span></td>
                            <td>
                              <div class="form-check">
                                 <input class="form-check-input" type="checkbox" id="inlineRadiotChkImp_C" name="rdoStatus" value="R">
                                 <label class="form-label" for="inlineRadiotChkImp">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                              </div>
                            </td>
                            <td><select id="ddlGenTyper_C" class="form-select"></select><span class="validation"></span></td>
                            <td><select id="ddlMtrMake_C" class="form-select"></select><span class="validation"></span></td>
                            <td><select id="ddlCTr_C" class="form-select"></select><span class="validation"></span></td>
                            <td><select id="ddlPtR_C" class="form-select"></select><span class="validation"></span></td>
                            <td>
                       <i class="fa fa-circle-plus ms-2 fs-20px text-primary" id='btnMtr' onclick="ValidatePluse(this);" type="button"></i>
                       <i id="btnDeleteMtr" class="bi bi-trash3-fill ms-2 fs-20px text-primary hide" onclick="RemoveRow(this);" type="button"></i>
                            </td>
                   </tr>`
    var fields = [
        { field: `txtGenName_C`, msg: 'Enter Generation', label: 'Generation' },
        { field: `txtRRNUMBER_C`, msg: 'Enter RRNo', label: 'RRNo' },
        { field: `txtCapa_C`, msg: 'Enter Capacity', label: 'Capacity' },
        { field: `txtMainMtr_C`, msg: 'Enter Main Meter Number', label: 'MainMtr' },
        { field: `txtMainMF_C`, msg: 'Enter Main Meter MF', label: 'MainMF' },
        { field: `txtCheckMtr_C`, msg: 'Enter Check Meter Number', label: 'ChkMtr' },
        { field: `txtCHkMf_C`, msg: 'Enter Check Meter MF', label: 'ChkMF' },
        { field: `ddlGenTyper_C`, msg: 'Enter Gen Type', label: 'Gentype' },
        { field: `ddlMtrMake_C`, msg: 'Enter Mtr Make', label: 'MtrMake' },
        { field: `ddlCTr_C`, msg: 'Select CT', label: 'ct' },
        { field: `ddlPtR_C`, msg: 'Select PT', label: 'pt' },
        { field: `inlineRadiotMainImp_C`, msg: '', label: 'MainCheckBox' },
        { field: `inlineRadiotChkImp_C`, msg: '', label: 'ChkBox' }
    ];

    ChildMtrField.push(...fields);
    BindModalDropDowns('ddlGenTyper_C', 'ddlCTr_C', 'ddlPtR_C', 'ddlMtrMake_C');

    tbody.append(newRow);
}
const EditChildRow = (elements) => {
    debugger;

    var row = elements.closest('tr');
    const parentTd = elements.parentElement;

    parentTd.querySelector('.btnUpdate').style.display = 'inline-block';
    parentTd.querySelector('.btnCancel').style.display = 'inline-block';
    elements.style.display = 'none';


    row.querySelectorAll('input, select').forEach(el => el.disabled = false);
}
const UpdateChildRow = (element) => {
    SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
        if (value) {
            var MainMtrId = (element.id || '').split('_').slice(2).join('_').split(',')[0].replace(/'/g, '');
            var ChkMtrId = (element.id || '').split('_').slice(2).join('_').split(',')[1].replace(/'/g, '');

            var row = element.closest('tr');
            var ChildFieldsUpdate = [{
                genName: row.querySelector('input[id^="txtGenName_UP"]').value,
                rrNumber: row.querySelector('input[id^="txtRRNUMBER_UP"]').value,
                capacity: row.querySelector('input[id^="txtCapa_UP"]').value,
                mainMtr: row.querySelector('input[id^="txtMainMtr_UP"]').value,
                mainMf: row.querySelector('input[id^="txtMainMF_UP"]').value,
                mainImpChecked: row.querySelector('input[id^="inlineRadiotMainImp_UP"]').checked,
                chkMtr: row.querySelector('input[id^="txtCheckMtr_UP"]').value,
                chkMf: row.querySelector('input[id^="txtCHkMf_UP"]').value,
                chkImpChecked: row.querySelector('input[id^="inlineRadiotChkImp_UP"]').checked,
                genType: row.querySelector('select[id^="ddlGenTyper_UP"]').value,
                mtrMake: row.querySelector('select[id^="ddlMtrMake_UP"]').value,
                mtrMake_Text: row.querySelector('select[id^="ddlMtrMake_UP"]').selectedOptions[0].text,
                ctr: row.querySelector('select[id^="ddlCTr_UP"]').value,
                ptr: row.querySelector('select[id^="ddlPtR_UP"]').value
            }];

            $.ajax({
                type: 'POST',
                dataType: 'JSON',
                contentType: 'application/json; charset-utf-8',
                url: '/AddIFPointEntityDetails_Changed.aspx/UpdateChildMeter',
                data: JSON.stringify({ ChildFieldsUpdate: ChildFieldsUpdate, MainMtrId: MainMtrId, ChkMtrId: ChkMtrId }),
                success: function (respondse) {
                    if (respondse.d != null) {
                        if (respondse.d == "Update") {

                            SweetAlert("Data Updated Successfully", 'success', 'btn btn-primary').
                                then(() => {
                                    row.querySelectorAll('input, select').forEach(el => el.disabled = true);

                                    row.querySelector('.btnEdit').style.display = 'inline-block';
                                    row.querySelector('.btnUpdate').style.display = 'none';
                                    row.querySelector('.btnCancel').style.display = 'none';
                                });

                        } else {

                        }
                    }
                },
                error: function (error) {

                }
            });
        }

    });
}
function CancelChildRow(button) {
    const row = button.closest('tr');

    row.querySelectorAll('input, select').forEach(el => el.disabled = true);

    row.querySelector('.btnEdit').style.display = 'inline-block';
    row.querySelector('.btnUpdate').style.display = 'none';
    row.querySelector('.btnCancel').style.display = 'none';
}
const BindMeterDetails = () => {
    if (validationAll('validate-MeterView')) {
        var zone = $("#ddlZone_meter_Details").val();
        var cir = $("#ddlCircle_meter_Details").val();
        var div = $("#ddlDivision_meter_Details").val();
        var consumer = $("#ddlTypeConscm").val();
        $.ajax({
            type: "Post",
            dataType: 'json',
            contentType: "application/json;charset=utf-8",
            url: '/AddIFPointEntityDetails_Changed.aspx/Bind_Meter_Details',
            data: JSON.stringify({ zone: zone, cir: cir, div: div, consumer: consumer }),
            async: true,
            success: function (respond) {
                if (respond.d != null) {
                    $('.panel-body').css('display', 'block');
                    $("#div_meter_Details").removeClass('hide');
                    var clean_Data = cleanData(respond.d);
                    addRowsToTable(clean_Data, '#tbl_Meter_details', 'tblBody_Meter_Details', [1, 3, 5, 7, 9, 11, 13, 15, 20]);
                } else {
                    $('.panel-body').css('display', 'block');
                    $("#div_meter_Details").removeClass('hide');
                    HandleNoData("#tbl_Meter_details", [1, 3, 5, 7, 9, 11, 13, 15, 20]);
                }
            },
            error: function (errorThrown) {
                //alert(errorThrown);
            }
        });
    }
}
const lastClickedRows = {};
const TableRowStyle = (row, tableID, isChecked) => {
    var $row = $(row);
    const lastRowForTable = lastClickedRows[tableID];
    if (lastRowForTable && lastRowForTable !== row) {
        $(lastRowForTable).css({
            "background-color": "",
            "--bs-table-color": "black"
        });
    }
    if (isChecked) {
        $row.css({
            "background-color": "rgb(98, 135, 161)",
            "--bs-table-color": "white"
        });
        lastClickedRows[tableID] = row;
    } else {
        $row.css({
            "background-color": "",
            "--bs-table-color": "black",
        });
    }
}
const clearRowColors = (tableID) => {
    const table = $(tableID).DataTable();
    const rows = table.rows().nodes();
    $(rows).each(function () {
        $(this).css({
            "background-color": "",
            "--bs-table-color": "black"
        });
    });

    lastClickedRows[tableID] = null;
}
const SaveAll = (content) => {
    const tabMapping = {
        btnSave: { validation: 'first-tab', action: () => Save_Update_delete_Data("#Consumer-tab") },
        btnSave2: { validation: 'second-tab', action: () => Save_Update_delete_Data("#Generation-tab") },
        btnSave3: { validation: 'third-tab', action: () => Save_Update_delete_Data("#GenerationName-tab") },
        btnSave4: { validation: 'fourth-tab', action: () => Save_Update_delete_Data("#generationStation-tab") },
        btnSave5: { validation: 'fifth-tab', action: () => Save_Update_delete_Data("#AddMasterUnits-tab") },
        btnSave6: { validation: 'sixth-tab', action: () => Save_Update_delete_Data("#UNITS_LINES-tab") },
        btnSave7: { validation: 'seventh-tab', action: () => Save_Update_delete_Data("#AddEHTType-tab") },
        btnSave8: {
            validation: 'eighth-tab', action: () => {
                AssingModalDetails('#IF_modal');
                $('#IF_modal').modal('show');
            }
        },
        btnSave9: {
            validation: 'tenth-tab', action: () => {
                AssingModalDetails('#Generator_modal');
                $('#Generator_modal').modal('show');
            }
        },
        btnSavechkmeter: {
            validation: 'Check-metertab', action: () => {
                AssingModalDetails('#Checkmeter-tab');
                $('#Checkmeter_modal').modal('show');
            }
        },
        btnSave_CT_Ratio: { validation: 'validate_for_CT_tabs', action: () => Save_Update_delete_Data("#AddCT_Ratio_tab") },
        btnSave_PT_Ratio: { validation: 'validate_for_PT_tabs', action: () => Save_Update_delete_Data("#AddPT_Ratio_tab") },
        btnSave_Type_of_meter_make: { validation: 'validate_Type_of_meter_make_tabs', action: () => Save_Update_delete_Data("#AddType_of_Meter_Make_tab") },

        btnSave10: {
            validation: 'validateNew-1', action: () => {
                AssingModalDetails('#MeterDetails-tab');
                $('#MeterDetails_modal').modal('show');
            }
        }
    };
    const mapping = tabMapping[content.id];
    if (mapping && validationAll(mapping.validation)) {
        mapping.action();
    }
}
const View9 = () => {
    if ($("#ddlGenerationName option:selected").text().trim() == 'IST-LINES') {
        if (validationAll('view-table1')) {
            $("#idTblGenerator").addClass('hide');
            $("#tblGenerator").hide();
            BindGenISTLine();
        }
    } else {
        if (validationAll('view-table')) {
            BindGenerator_Details();

            $("#idTblGenerator1").addClass('hide');
            $("#tblGenerator1").hide();
        }
    }
}
const OnChnageUnits = () => {
    if ($("#ddlUnits").val() != '0') {
        $.ajax({
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: '/AddIFPointEntityDetails_Changed.aspx/BindVoltageDrop',
            data: JSON.stringify({ gen_name: $("#ddlGenerationName").val(), genType: $("#ddlGeneType").val(), stn: $("#ddlGenerationStn").val(), type: $("#ddlUnitType").val(), unit: $("#ddlUnits").val() }),
            async: true,
            success: function (response) {
                if (response.d != null) {
                    if (response.d.length != 0) {
                        $("#ddlVoltageGen").val(response.d).trigger('change');
                        $("#ddlVoltageGen").prop('disabled', true);
                    }
                    else {
                        $("#ddlVoltageGen").val('0').trigger('change');
                        $("#ddlVoltageGen").prop('disabled', false);
                    }
                }
                else {
                }
            },
        });
    } else {
        $("#ddlVoltageGen").val('0').trigger('change');
        $("#ddlVoltageGen").prop('disabled', false);
    }
}
const onChangeUnit = () => {
    var unitType = $("#ddlUnitType").val();
    var stn = $("#ddlGenerationStn").val();
    var genType = $("#ddlGeneType").val();
    var genName = $("#ddlGenerationName").val();

    if (unitType == '1') {
        $("#idCap").removeClass('hide');
    } else {
        $("#idCap").addClass('hide');
    }

    if (unitType != null && unitType != '0' && stn != '0' && genType != '0' && genName != '0') {
        bindDropdowns_New('BindUnits', '#ddlUnits', { genName: genName, genType: genType, stn: stn, unitType: unitType }, '-- Select Units --');
    } else {
        $("#ddlUnits").empty();
    }
}
const onChnageGenerationName = () => {
    var GeneType = $("#ddlGenerationName").val();
    if (GeneType != '0') {
        bindDropdowns_New('BindGenType', '#ddlGeneType', {}, '-- Select Generation Type --')
            .then(() => {
                $("#ddlGenerationStn,#ddlUnits,#ddlUnitType").empty();
            });
    } else {
        $("#ddlGeneType,#ddlGenerationStn,#ddlUnits,#ddlUnitType").empty();
    }

    if (GeneType == '4') {
        $("#idZone,#idCircle,#idDiv,#idStn,#idLineName,#idLineCode").removeClass('hide');
        $("#idCap,#idUnits,#idType,#GenStn,#idGenetype").addClass('hide');
        $("#idImp").addClass('hide');
    } else {
        $("#idZone,#idCircle,#idDiv,#idStn,#idLineName,#idLineCode").addClass('hide');
        $("#idCap,#idUnits,#idType,#GenStn,#idGenetype").removeClass('hide');
        $("#idImp").removeClass('hide');
    }
}
const onChangeGenerationType = () => {
    var GeneType = $("#ddlGeneType").val();
    var GenVal = $("#ddlGenerationName").val();
    if (GeneType != '0' && GenVal != '0') {
        bindDropdowns_New('BindStationDrop', '#ddlGenerationStn', { GenName: $("#ddlGenerationName").val(), GenType: GeneType }, '-- Select Station  --')
            .then(() => {
                $("#ddlUnitType").val('0').trigger('change');
            });
    } else {
        $("#ddlGenerationStn,#ddlUnits").empty();
        $("#ddlUnitType").val('0').trigger('change');
    }
}
const onChangeGenType = () => {
    var genType = $("#ddlGenType").val();
    var genVal = $("#ddlGenName").val();
    if (genType != "0" && genVal != "0") {
        bindDropdowns_New('BindStationDrop', '#ddlGenStation', { GenName: $("#ddlGenName").val(), GenType: $("#ddlGenType").val() }, '-- Select Station  --')
    } else {
        $("#ddlGenStation").empty();
    }
}
const onChangeGenName = () => {
    var val = $("#ddlGenName option:selected").text().trim();
    if (val == "CGS SOURCES") {
        $("#divCGSFile").show();
        $("#ddlType").val("1").trigger('change');
        $('#ddlType').prop('disabled', true);
    } else {
        $('input[id="ddlType"]').prop('checked', false);
        $('#ddlType').prop('disabled', false);
        $("#divCGSFile").hide();
    }

    var genVal = $("#ddlGenName").val();
    if (genVal != "0") {
        bindDropdowns_New('BindGenType', '#ddlGenType', {}, '-- Select Generation Type --')
    } else {
        $("#ddlGenType,#ddlGenStation").empty();
    }
}
const CheckMainMeter = () => {
    let MainMeter = $("#txtMainMeter").val().trim();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/CheckMainMeter',
        data: JSON.stringify({ MainMeter: MainMeter }),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    if (response.d == 'exits') {
                        SweetAlert("This MainMeter Number Already Exists", "warning", "btn btn-warning").then((value) => {
                            if (value) {
                                $("#txtMainMeter").val('');
                            }
                        });
                    }
                }
                else {
                }
            }
            else {
            }
        },
    });
}
const CheckMTR = () => {
    let MainMeter = $("#txtMainMeter").val().trim();
    let ChildMeter = $("#txtChkMeter").val().trim();

    if (MainMeter == ChildMeter) {
        SweetAlert("Main/Check Meter Number Cannot be same", 'warning', 'btn btn-warning').then((value) => {
            if (value) {
                $("#txtChkMeter").val('')
            }
        });
    } else {
        $.ajax({
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: '/AddIFPointEntityDetails_Changed.aspx/CheckMainMeter',
            data: JSON.stringify({ MainMeter: ChildMeter }),
            async: true,
            success: function (response) {
                if (response.d != null) {
                    if (response.d.length != 0) {
                        if (response.d == 'exits') {
                            SweetAlert("This CheckMeter Number Already Exists", "warning", "btn btn-warning").then((value) => {
                                if (value) {
                                    $("#txtChkMeter").val('');
                                }
                            });
                        }
                    }
                    else {
                    }
                }
                else {

                }
            },
        });
    }
}
const BindEnityDetails = () => {
    if (validationAll('ninth-tab')) {
        var allVal = $("#ddlEscom,#ddlZone,#ddlCircle,#ddlDivision,#ddlSubStation,#ddlConsumer").map(function () {
            return $(this).val()
        }).get();
        $("#loaderShow").show();
        $.ajax({
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: '/AddIFPointEntityDetails_Changed.aspx/BindEnityDetails',
            data: JSON.stringify({ allVal: allVal }),
            async: true,
            success: function (response) {
                if (response.d != null) {
                    if (response.d.length != 0) {
                        $('.panel-body').css('display', 'block');
                        $("#idTblEntity").removeClass('hide');
                        const cleanedData = cleanData(response.d);
                        addRowsToTable(cleanedData, '#tblEntity', 'tblBody7', [1, 2, 4, 6, 8, 10, 12, 14, 18, 20, 22]);
                    }
                    else {
                        $('.panel-body').css('display', 'block');
                        $("#idTblEntity").removeClass('hide');
                        HandleNoData("#tblEntity", [1, 2, 4, 6, 8, 10, 12, 14, 18, 20, 22]);
                    }
                }
                else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblEntity").removeClass('hide');
                    HandleNoData("#tblEntity", [1, 2, 4, 6, 8, 10, 12, 14, 18, 20, 22]);
                }
            },
        });
    }
}
const AssingModalDetails = (content) => {
    if (content == '#IF_modal') {
        const elements = [
            { id: "#spEscom", value: "#ddlEscom option:selected", isText: true },
            { id: "#spZone", value: "#ddlZone option:selected", isText: true },
            { id: "#spCircle", value: "#ddlCircle option:selected", isText: true },
            { id: "#spDivision", value: "#ddlDivision option:selected", isText: true },
            { id: "#spStation", value: "#ddlSubStation option:selected", isText: true },
            { id: "#spVoltage", value: "#ddlVoltage option:selected", isText: true },
            { id: "#spConsumer", value: "#ddlConsumer option:selected", isText: true },
            { id: "#spEntity", value: "#txtEntity", isText: false },
            { id: "#spDate", value: "#txtDate", isText: false },
            { id: "#spGenType", value: "#ddlGenerationType option:selected", isText: true },
            { id: "#spCapacity", value: "#txtCapcity", isText: false },
            { id: "#spWOPR", value: "#ss option:selected", isText: true, isMultiSelect: true },
            { id: "#spPPA", value: "#PPASelect option:selected", isText: true, isMultiSelect: true },
            { id: "#spEHT", value: "#ddlEHTType option:selected", isText: true },
            { id: "#spContact", value: "#txtContact", isText: false },
            { id: "#spEmail", value: "#txtEmail", isText: false },
            { id: "#spLat", value: "#txtLatitude", isText: false },
            { id: "#spLong", value: "#txtLongitudes", isText: false },
            { id: "#spAddress", value: "#txtAddress", isText: false },
            { id: "#spRemarks", value: "#txtRemarks", isText: false }
        ];
        elements.forEach(item => {
            const value = item.isMultiSelect
                ? $(item.value).map(function () { return $(this).text(); }).get().join(',')
                : (item.isText ? $(item.value).text() : $(item.value).val());
            $(item.id).text(value);
        });
    }
    else if (content == '#Generator_modal') {

        const elements = [
            { id: "#spGen", value: "#ddlGenerationName option:selected", isText: true },
            { id: "#spGeneType", value: "#ddlGeneType option:selected", isText: true },
            { id: "#spGenStation", value: "#ddlGenerationStn option:selected", isText: true },
            { id: "#spType", value: "#ddlUnitType option:selected", isText: true },
            { id: "#spUnit", value: "#ddlUnits option:selected", isText: true },
            { id: "#spGenZone", value: "#ddlZoneGen option:selected", isText: true },
            { id: "#spGenCircle", value: "#ddlCircleGen option:selected", isText: true },
            { id: "#spGenDivision", value: "#ddlDivisionGen option:selected", isText: true },
            { id: "#spgStation1", value: "#ddlStationGen option:selected", isText: true },
            { id: "#spLineName", value: "#txtLineName", isText: false },
            { id: "#spLineCode", value: "#txtLineCode", isText: false },
            { id: "#spGenCapacity", value: "#txtCapacity", isText: false },
            { id: "#spGenVoltage", value: "#ddlVoltageGen option:selected", isText: true },
            { id: "#spMDate", value: "#txtMDate", isText: false },
            { id: "#spMainMeter", value: "#txtMainMeter", isText: false },
            { id: "#spMainMeterMF", value: "#txtMf", isText: false },
            { id: "#spAbt", value: "#txtAbt", isText: false },
            { id: "#spMeterMake", value: "#ddlMeterMake option:selected", isText: true },
            { id: "#spCheckMeter", value: "#txtChkMeter", isText: false },
            { id: "#spMF", value: "#txtMfCM", isText: false },
            { id: "#spAbtCM", value: "#txtAbtCM", isText: false },
            { id: "#spMeterMakeCM", value: "#ddlMeterCheckCM option:selected", isText: true },
            { id: "#spCTRatio", value: "#ddlCtRation option:selected", isText: true },
            { id: "#spPTRatio", value: "#ddlPtRatio option:selected", isText: true }
        ];

        elements.forEach(item => {
            const value = item.isText ? $(item.value).text() : $(item.value).val();
            $(item.id).text(value);
        });


        if ($("#ddlGenerationName option:selected").text() == 'IST-LINES') {
            $("#idGeneType,#idGeneStn,#idGenType,#idGenUnits,#idGenCap").addClass('hide');

            $("#idGeneZone,#idGeneCir,#idGeneDiv,#idGenStn,#idLine,#idGenLineCode").removeClass('hide');

        } else {

            $("#idGeneType,#idGeneStn,#idGenType,#idGenUnits,#idGenCap").removeClass('hide');

            $("#idGeneZone,#idGeneCir,#idGeneDiv,#idGenStn,#idLine,#idGenLineCode").addClass('hide');

        }
    }
    else if (content == '#Checkmeter-tab') {
        var isIfPoint = $("#ddlconsumerchkmeter option:selected").val() == '3';
        if (isIfPoint) {
            $("#substation_ifpoint").show();
            $("#spchkstation").text($("#ddlSubStationchkmtr option:selected").text());
        } else {
            $("#substation_ifpoint").hide();
        }


        $("#spchkzone").text($("#ddlZonechkmtr option:selected").text());
        $("#spchkcircle").text($("#ddlCirclechkmetr option:selected").text());
        $("#spchkDivision").text($("#ddlDivisionchkmtr option:selected").text());
        $("#spchkConsumer").text($("#ddlconsumerchkmeter option:selected").text());


        $("#spchkentity").text($("#ddlentitychkmtr option:selected").text());


        $("#spchkmainmtr").text($("#ddlmaincheck option:selected").text());
        $("#spchkmtr").text($("#txtcheckmeter").val());
        $("#spchkmtrcons").text($("#txtmf").val());
        $("#spchkctratio").text($("#ddlctratiochkmetr option:selected").text());

        $("#spchkptratio").text($("#ddlptratiochkmetr option:selected").text());
        $("#spchkdoc").text($("#txtDatecomchkmetr").val());
        $("#spchkremark").text($("#txtremarkchkmeter").val());
    }
    else if (content == "#MeterDetails-tab") {

        $("#lblMeterZone").text($('#ddlZone_meter_Details option:selected').text());
        $("#lblMeterCircle").text($('#ddlCircle_meter_Details option:selected').text());
        $("#lblMeterDivision").text($('#ddlDivision_meter_Details option:selected').text());
        $("#lblMeterConsumer").text($('#ddlTypeConscm option:selected').text());
        $("#lblMeterStn").text($('#ddlSubIdcm option:selected').text());
        $("#lblMeterEnIF").text($('#ddlIfPointscm option:selected').text());
        if (document.getElementById("btnSave10").innerText == "Update") {
            $("#Another").removeClass('hide');
            $("#lblRRNO").text($("#txtRRNOEdit").val());
            $("#lblMainMeter").text($("#txtMainMeterNum").val());
            $("#lblMainMF").text($("#txtMfMeter").val());
            // $("#").text($("#checMainmeter1").val());
            $("#lblChkMtrNum").text($("#txtCheckMeterNum").val());
            $("#lblChkMF").text($("#txtCheckMf").val());
            //$("#").text($("#checkckmeter1").val());
            $("#lblCt").text($("#ddlCtRationMeter option:selected").text());
            $("#lblPt").text($("#ddlPtRatioMeter option:selected").text());
            $("#lblDateComm").text($("#txtMeterDateCom").val());
            $("#lblMeterMakeType").text($("#ddlMeterMakeType option:selected").text());
            $("#lblRemarks").text($("#txtRemakrsRep1").val());
        } else {
            if ($('#ddlTypeConscm option:selected').text() == "NCEP" || $('#ddlTypeConscm option:selected').text() == "EHT") {
                $("#Another").addClass('hide');
                $("#lblRemarks").text($('#txtRemarksRep').val());

                var contentBody = $("#mBody3");
                var inner_Body = contentBody.find(".innerBody");
                inner_Body.empty();
                var reptCount = parseInt($("#ddlRRNo").val());

                if (reptCount > 0) {
                    var count = 0;
                    for (var j = 0; j < reptCount; j++) {

                        var cardRow = $('<div>', { class: 'row p-2 border border-dark rounded-4 mt-3' });
                        var panelTitle = $('<h4>', { class: 'text-center', text: `RRNO - ${j + 1}` }).css({ 'background-color': '#2f4f6f', 'color': 'white' });
                        cardRow.append(panelTitle);

                        var inputs = [
                            { label: `RRNO:`, id: 'lblRRNO-' + j, class: 'form-label' },
                            { label: 'Meter Date of Commission:', id: 'lblMeterDate' + j, class: 'form-label' },
                            { label: 'Select Types:', id: 'lblRepType' + j, class: 'form-label' },
                            { label: 'Main Meter No:', id: 'lblMainMeterNO' + j, class: 'form-label' },
                            { label: 'Check Meter No:', id: 'lblCheckMeterNO' + j, class: 'form-label' },
                            { label: 'Select CT Ratio:', id: 'lblCtRatio' + j, class: 'form-label' },
                            { label: 'Main Meter MF:', id: 'lblMainMeterMF' + j, class: 'form-label' },
                            { label: 'Check Meter MF:', id: 'lblCheckMeterMF' + j, class: 'form-label' },
                            { label: 'Select PT Ratio:', id: 'lblPtRatio' + j, class: 'form-label' },
                            { label: 'Main Meter Generation', id: 'lblMainMeter' + j, class: 'form-label' },
                            { label: 'Check Meter Generation', id: 'lblChkMeter' + j, class: 'form-label' },
                            { label: 'Meter Type(Make):', id: 'lblMeterTypeRep' + j, class: 'form-label' }
                        ];

                        inputs.forEach((item, index) => {
                            var colDiv = $('<div>', { class: 'col-4 mt-3' });
                            var label = $('<label>', { class: item.class });

                            var Textval;
                            if (AllFields[count]['id'].includes('ddl')) {
                                Textval = $(`#${AllFields[count]['id']} option:selected`).text();
                            } else if (AllFields[count]['id'].includes('inlineRadio')) {
                                if ($(`input[id='${AllFields[count]['id']}']:checked`).val() == "R") {
                                    Textval = "Reverse";
                                } else {
                                    Textval = "Forward";
                                }
                            }
                            else {
                                Textval = $(`#${AllFields[count]['id']}`).val();
                            }
                            label.html(item.label + ` <span id='${item.id}' class='badge bg-blue-700'>${Textval}</span>`);

                            colDiv.append(label);
                            cardRow.append(colDiv);
                            count++;
                        });


                        inner_Body.append(cardRow);
                    }
                }
            }
            else {
                $("#Another").removeClass('hide');

                $("#lblMainMeter").text($("#txtMainMeterNum").val());
                $("#lblMainMF").text($("#txtMfMeter").val());
                // $("#").text($("#checMainmeter1").val());
                $("#lblChkMtrNum").text($("#txtCheckMeterNum").val());
                $("#lblChkMF").text($("#txtCheckMf").val());
                //$("#").text($("#checkckmeter1").val());
                $("#lblCt").text($("#ddlCtRationMeter option:selected").text());
                $("#lblPt").text($("#ddlPtRatioMeter option:selected").text());
                $("#lblDateComm").text($("#txtMeterDateCom").val());
                $("#lblMeterMakeType").text($("#ddlMeterMakeType option:selected").text());
                $("#lblRemarks").text($("#txtRemakrsRep1").val());
            }
        }

    }
    else if (content == '#MeterConstant') {

        if ($("#idGeneNameMC").hasClass('hide')) {
            $('#ifpointMC').removeClass('hide');
            $('#kpclcMC').addClass('hide');
        }
        else {
            $('#ifpointMC').addClass('hide');
            $('#kpclcMC').removeClass('hide');
        }
        $("#lbzone").text($('#ddlZoneGenMC option:selected').text());
        $('#lbcircle').text($('#ddlCircleGenMC option:selected').text());
        $("#lbDivision").text($('#ddlDivisionGenMC option:selected').text());
        $("#lbConsumerType").text($('#ddlConsumerMC option:selected').text());
        $("#lbSubStation").text($('#ddlStationGenMC option:selected').text());
        $("#lbentity").text($('#ddlIfPointsMC option:selected').text());
        $("#lbmaincheck").text($('#ddlmmcmMC option:selected').text());
        $("#lbfinalai").text($('#txtfinalai').val());
        $("#lbfinalae").text($('#txtfinalae').val());
        $("#lbmetercont").text($('#txtMfMC').val());
        $("#lbctratio").text($('#ddlCtRationMC option:selected').text());
        $("#lbptratio").text($('#ddlPtRatioMC option:selected').text());
        $("#lbintialai").text($('#txtinitialai').val());
        $("#lbinitialae").text($('#txtinitialae').val());
        $("#lbdate").text($('#txtMDateMC').val());
        $("#lbblock").text($('#ddlblock option:selected').text());
        $("#lbgenname").text($("#ddlGenerationNameMC option:selected").text());
        $("#lbgentype").text($("#ddlGeneTypeMC option:selected").text());
        $("#lbgensta").text($("#ddlGenerationStnMC option:selected").text());
        $('#lbtype').text($("#ddlUnitTypeMC option:selected").text());
        $("#lbunits").text($('#ddlUnitsMC option:selected').text());
    }

    else if (content == '#MeterConstantRP') {
        if ($("#idGeneNameMCRP").hasClass('hide')) {
            $('#ifpointMCRP').removeClass('hide');
            $('#kpclcMCRP').addClass('hide');
        }
        else {
            $('#ifpointMCRP').addClass('hide');
            $('#kpclcMCRP').removeClass('hide');
        }
        $("#lbzoneRP").text($('#ddlZoneGenMCRP option:selected').text());
        $('#lbcircleRP').text($('#ddlCircleGenMCRP option:selected').text());
        $("#lbDivisionRP").text($('#ddlDivisionGenMCRP option:selected').text());
        $("#lbConsumerTypeRP").text($('#ddlConsumerMCRP option:selected').text());
        $("#lbSubStationRP").text($('#ddlStationGenMCRP option:selected').text());
        $("#lbentityRP").text($('#ddlIfPointsMCRP option:selected').text());
        $("#lbmaincheckRP").text($('#ddlmmcmMCRP option:selected').text());
        $("#lbfinalaiRP").text($('#txtfinalaiRP').val());
        $("#lbfinalaeRP").text($('#txtfinalaeRP').val());
        $("#lblrepmeterno").text($('#txtmeternoRP').val());
        $("#lbmetercontRP").text($('#txtMfMCRP').val());
        $("#lbctratioRP").text($('#ddlCtRationMCRP option:selected').text());
        $("#lbptratioRP").text($('#ddlPtRatioMCRP option:selected').text());
        $("#lbintialaiRP").text($('#txtinitialaiRP').val());
        $("#lbinitialaeRP").text($('#txtinitialaeRP').val());
        $("#lbdateRP").text($('#txtMDateMCRP').val());
        $("#lbblockRP").text($('#ddlblockRP option:selected').text());
        $("#lbgennameRP").text($("#ddlGenerationNameMCRP option:selected").text());
        $("#lbgentypeRP").text($("#ddlGeneTypeMCRP option:selected").text());
        $("#lbgenstaRP").text($("#ddlGenerationStnMCRP option:selected").text());
        $('#lbtypeRP').text($("#ddlUnitTypeMCRP option:selected").text());
        $("#lbunitsRP").text($('#ddlUnitsMCRP option:selected').text());
    }
}
const onChangeVol = (content) => {
    var stn = $("#ddlSubStation").val();
    if (stn != '0' && stn != null) {
        var pastVol = $("#vol").text();
        var SelectedVol = $("#ddlVoltage option:selected").text();
        if (pastVol.includes(SelectedVol)) {

        } else {
            SweetAlert("Please Select Correct Voltage Based on Selected Station", 'warning', 'btn btn-warning').then((value) => {
                if (value) {
                    bindDropdowns_New('BindVoltage', '#ddlVoltage', {}, '-- Select Voltage --');
                }
            });
        }
    }
}
const onChangeGenStn = () => {
    if ($("#ddlGenerationStn").val() != '0') {
        bindDropdowns_New('BindUnitType', '#ddlUnitType', {}, '-- Select Unit Type --')
            .then(() => {
                $("#ddlUnits").empty();
            });
    } else {
        $("#ddlUnits,#ddlUnitType").empty();
    }
}
const ChangeStation = (content) => {
    if (content.value != '0') {
        BindStationDetails();
        $("#ddlVoltage").val('0');
    } else {
        hideFields();
    }
}
const OnChangeSelect = (content) => {

    var all = $(".selected").val().join(',');
    //var all = $("#ss")[0].sumo.getSelStr(); 
    if (all.includes("PPA")) {
        $("#PPA").show();
    } else {
        $("#PPA").hide();
    }
    if (content) {
    } else {
        $("#loaderShow").hide();
    }
};

const OnchangeConsumer = (content, id) => {
    var val;
    if (id) {
        val = $(`#${id} option:selected`).text().trim();
    } else {
        val = $(`#${content.id} option:selected`).text().trim();
        $('#ss').val([]).trigger('change');
        $('#ss')[0].sumo.unSelectAll();

        $('#PPASelect').val([]).trigger('change');
        $('#PPASelect')[0].sumo.unSelectAll();
    }
    if (val == "NCEP") {
        $("#ChangeLabel").html('Entity Name: <span class="SpColor">*</span>');
        $("#Generation,#WOPR,#Capacity,#Long,#Lati").removeClass('hide');
        $("#EHTType").addClass('hide');
        $("#PPA").hide();
    } else if (val == "EHT") {
        $("#ChangeLabel").html('Entity Name: <span class="SpColor">*</span>');
        $("#Generation,#Capacity,#WOPR").addClass('hide');
        $("#Long,#Lati,#EHTType").removeClass('hide');

    } else if (val == "IF POINT") {
        $("#ChangeLabel").html('IF Point: <span class="SpColor">*</span>');
        $("#Generation,#WOPR,#EHTType,#Capacity,#Long,#Lati").addClass('hide');

    } else if (val == "TRANSMISSION") {
        $("#ChangeLabel").html('Entity Name: <span class="SpColor">*</span>');
        $("#Generation,#WOPR,#EHTType,#Capacity,#Long,#Lati").addClass('hide');


    } else {
        $("#Generation,#WOPR,#EHTType,#Capacity,#Long,#Lati").addClass('hide');

    }
    if (id) {
        OnChangeSelect();
    }

}

//const onChangeEntity = (content) => {
//    var val = $(`#${content}`).val()
//    if (content == 'ddlZoneGen') {
//        if (val != '0') {
//            bindDropdowns_New('BindCircle', '#ddlCircleGen', { zone: $("#ddlZoneGen").val() }, '-- Select Circle --');
//            $("#ddlDivisionGen,#ddlStationGen").empty();

//        } else {
//            $("#ddlCircleGen,#ddlDivisionGen,#ddlStationGen").empty();

//        }
//    } else if (content == 'ddlCircleGen') {
//        if (val != '0') {
//            bindDropdowns_New('BindDivision', '#ddlDivisionGen', { circle: $("#ddlCircleGen").val() }, '-- Select Division --');

//            $("#ddlStationGen").empty();
//        } else {

//            $("#ddlDivisionGen,#ddlStationGen").empty();

//        }
//    } else if (content == 'ddlDivisionGen') {
//        if (val != '0') {
//            bindDropdowns_New('BindStation', '#ddlStationGen', { division: $("#ddlDivisionGen").val() }, '-- Select Sub-Station --');
//            $("#ddlStationGen").empty();
//        } else {
//            $("#ddlStationGen").empty();

//        }
//    }
//}

const onChangeEntity = (content) => {
    var val = $(`#${content}`).val();
    const config = {
        "ddlZoneGen": { next: "#ddlCircleGen", param: "zone", selector: "#ddlZoneGen", label: "-- Select Circle --", clear: ["#ddlDivisionGen", "#ddlStationGen"] },
        "ddlCircleGen": { next: "#ddlDivisionGen", param: "circle", selector: "#ddlCircleGen", label: "-- Select Division --", clear: ["#ddlStationGen"] },
        "ddlDivisionGen": { next: "#ddlStationGen", param: "division", selector: "#ddlDivisionGen", label: "-- Select Sub-Station --", clear: [] }
    };

    if (config[content]) {
        const { next, param, selector, label, clear } = config[content];
        if (val !== '0') {
            bindDropdowns_New(`Bind${param.charAt(0).toUpperCase() + param.slice(1)}`, next, { [param]: $(selector).val() }, label);
        }
        $(clear.join(",")).empty();
    }
};
const ChangeEscom = (dropDown) => {
    var val = $(dropDown).val();
    if (dropDown.id == 'ddlEscom') {
        if (val != "0") {
            bindDropdowns_New('BindZone', '#ddlZone', { Escom: $("#ddlEscom").val() }, '-- Select Zone --')
                .then(() => {
                    $("#ddlCircle,#ddlDivision,#ddlSubStation").empty();
                    hideFields();
                });
        } else {
            $("#ddlZone,#ddlCircle,#ddlDivision,#ddlSubStation").empty();
            hideFields();
        }
    }
    else if (dropDown.id == 'ddlZone') {
        if (val != '0') {
            bindDropdowns_New('BindCircle', '#ddlCircle', { zone: $("#ddlZone").val() }, '-- Select Circle --')
                .then(() => {
                    $("#ddlDivision,#ddlSubStation").empty();
                    hideFields();
                });

        } else {
            $("#ddlCircle,#ddlDivision,#ddlSubStation").empty();
            hideFields();
        }
    }
    else if (dropDown.id == 'ddlCircle') {
        if (val != '0') {
            bindDropdowns_New('BindDivision', '#ddlDivision', { circle: $("#ddlCircle").val() }, '-- Select Division --')
                .then(() => {
                    $("#ddlSubStation").empty();
                    hideFields();
                });

        } else {
            $("#ddlDivision,#ddlSubStation").empty();
            hideFields();
        }
    }
    else if (dropDown.id == "ddlDivision") {
        if (val !== '0') {
            bindDropdowns_New('BindStation', '#ddlSubStation', { division: $("#ddlDivision").val() }, '-- Select Sub-Station --');
        } else {
            $("#ddlSubStation").empty();
            hideFields();
        }
    }
    else if (dropDown.id == 'ddlZonechkmtr') {
        if (val != '0') {
            bindDropdowns_New('BindCircle', '#ddlCirclechkmetr', { zone: $("#ddlZonechkmtr").val() }, '-- Select Circle --')
                .then(() => {
                    $("#ddlCirclechkmetr,#ddlDivisionchkmtr,#ddlSubStationchkmtr,#ddlentitychkmtr").empty();

                    $("#ddlmaincheck").empty();
                })
                .then(() => bindDropdowns_New('BindConsumer', '#ddlconsumerchkmeter', {}, '-- Select Consumer --'))
        } else {

            bindDropdowns_New('BindConsumer', '#ddlconsumerchkmeter', {}, '-- Select Consumer --')
                .then(() => {
                    $("#ddlCirclechkmetr,#ddlDivisionchkmtr,#ddlSubStationchkmtr,#ddlentitychkmtr").empty();

                    $("#ddlmaincheck").empty();
                })

        }
    }
    else if (dropDown.id == 'ddlCirclechkmetr') {
        if (val != '0') {
            bindDropdowns_New('BindDivision', '#ddlDivisionchkmtr', { circle: $("#ddlCirclechkmetr").val() }, '-- Select Division --')
                .then(() => {
                    $("#ddlDivisionchkmtr,#ddlSubStationchkmtr,#ddlentitychkmtr").empty();

                    $("#ddlmaincheck").empty();
                })
                .then(() => bindDropdowns_New('BindConsumer', '#ddlconsumerchkmeter', {}, '-- Select Consumer --'));

        } else {

            bindDropdowns_New('BindConsumer', '#ddlconsumerchkmeter', {}, '-- Select Consumer --')
                .then(() => {
                    $("#ddlDivisionchkmtr,#ddlSubStationchkmtr,#ddlentitychkmtr").empty();

                    $("#ddlmaincheck").empty();
                })
        }
    }
    else if (dropDown.id == "ddlDivisionchkmtr") {
        if (val !== '0') {
            bindDropdowns_New('BindStation', '#ddlSubStationchkmtr', { division: $("#ddlDivisionchkmtr").val() }, '-- Select Sub-Station --')
                .then(() => {
                    $("#ddlSubStationchkmtr,#ddlentitychkmtr,#ddlmaincheck").empty();
                })
                .then(() => bindDropdowns_New('BindConsumer', '#ddlconsumerchkmeter', {}, '-- Select Consumer --'));
        } else {

            bindDropdowns_New('BindConsumer', '#ddlconsumerchkmeter', {}, '-- Select Consumer --')
                .then(() => {
                    $("#ddlSubStationchkmtr,#ddlentitychkmtr,#ddlmaincheck").empty();
                });
        }
    }
    else if (dropDown.id == "ddlconsumerchkmeter") {

        if ($("#ddlZonechkmtr").val() === '0' ||
            $("#ddlCirclechkmetr").val() === '0' ||
            $("#ddlDivisionchkmtr").val() === '0') {

            SweetAlert("Please select All fields..", "warning", "btn btn-warning").then((value) => {
                if (value) {

                }
            });
        }
        else {
            if (val !== '0') {
                if (val == '3') {


                    bindDropdowns_New('BindStation', '#ddlSubStationchkmtr', { division: $("#ddlDivisionchkmtr").val() }, '-- Select Sub-Station --')
                        .then(() =>
                            bindDropdowns('Bindifpointchkmtr', '#ddlentitychkmtr', { division: $("#ddlDivisionchkmtr").val(), substation: $("#ddlSubStationchkmtr").val(), consumer: $("#ddlconsumerchkmeter").val() }, '-- Select IF Point --'))
                        .then(() => {
                            $("#idsubstion,#ddlmaincheck").show();
                        })
                }
                else {
                    bindDropdowns('BindEntitychkmtr', '#ddlentitychkmtr', { zone: $("#ddlZonechkmtr").val(), circle: $("#ddlCirclechkmetr").val(), division: $("#ddlDivisionchkmtr").val(), consumer: $("#ddlconsumerchkmeter").val() }, '-- Select Entity --')
                        .then(() => {
                            $("#ddlSubStationchkmtr").val('0').trigger('change')
                            $("#idsubstion").hide();
                            $("#ddlmaincheck").empty();
                        });
                }
            }

            else {
                $("#ddlentitychkmtr,#ddlmaincheck").empty();
            }
        }
    }
    else if (dropDown.id == "ddlSubStationchkmtr") {

        var consumer = $("#ddlconsumerchkmeter").val()
        if (consumer !== '0') {
            bindDropdowns('Bindifpointchkmtr', '#ddlentitychkmtr', { division: $("#ddlDivisionchkmtr").val(), substation: $("#ddlSubStationchkmtr").val(), consumer: $("#ddlconsumerchkmeter").val() }, '-- Select IF Point --');
        }
        else if (consumer == '0') {

            SweetAlert("Please Select Consumer", "warning", "btn btn-warning").then((value) => {
                if (value) {
                    $("#ddlconsumerchkmeter").val('0');
                }
            });
        }
        else {
            $("#ddlentitychkmtr").empty();
        }
    }
    else if (dropDown.id == "ddlentitychkmtr") {

        var ifpoint = $("#ddlentitychkmtr").val()
        if (ifpoint !== '0') {
            if ($("#ddlconsumerchkmeter").val() == '3') {
                bindDropdowns('Bindmainchkmeter', '#ddlmaincheck', { substation: $("#ddlSubStationchkmtr").val(), ifpoint: $("#ddlentitychkmtr").val() }, '-- Select Main Meter --');
            }
            else {
                bindDropdowns('Bindmainchkmeter1', '#ddlmaincheck', { ifpoint: $("#ddlentitychkmtr").val() }, '-- Select Main Meter --');
            }
        }
        else {
            $("#ddlmaincheck").empty();
        }
    }
};

const BindStationDetails = () => {
    var stn = $("#ddlSubStation").val();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindStationDetails',
        data: JSON.stringify({ stn: stn }),
        async: true,
        success: function (response) {
            if (response.d != null) {
                var cleanedData = cleanData(response.d);

                var first = cleanedData[0]['VOLTAGE_CLASS_NAME'];
                var second = cleanedData[0]['STATION_DATE_OF_COMMISSION'];
                var third = cleanedData[0]['TRANSFORMER_CAPACITY_IN_MVA'];

                $("#StnCode").text('0');
                $("#vol").text(first);
                $("#StnDate").text(second);
                $("#StnMVA").text(third);

                $("#idStnDate,#idvol,#idStnCode,#idStnMVA").removeClass('hide');

            } else {
                hideFields();
            }
        },
    });
};
const hideFields = () => {
    $("#StnCode,#vol,#StnDate,#StnMVA").text('');
    $("#idStnDate,#idvol,#idStnCode,#idStnMVA").addClass('hide');

};
const UnitsCheck = () => {
    if ($("#chk").prop('checked') == true) {
        $("#stn").hide();
    } else if ($("#chk").prop('checked') == false) {
        $("#stn").show();
    }
}
const Save_Update_delete_Data = (tab, deletid, tableID) => {

    $("#loaderShow").show();
    if (tab == "#Consumer-tab" || tableID == "#tblConsumer") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        BindData();
                                        clearFields('btnClear');
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var consumerName = $("#txtConsumer").val();
            var GenType = $("#ddlGeneration").val();
            var BtnType = document.getElementById("btnSave").innerText;
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData',
                    data: JSON.stringify({ consumerName: consumerName, GenType: GenType, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {

                        if (response.d == 'save') {

                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    clearFields('btnClear');
                                    BindData();
                                }
                            });
                        }
                        else if (response.d == 'exits') {
                            SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                        else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();

                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                    }
                });
            }
            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData',
                            data: JSON.stringify({ consumerName: consumerName, GenType: GenType, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields('btnClear');
                                            BindData();
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }
    }
    else if (tab == "#Generation-tab" || tableID == "#tblGtype") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData2',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {

                                        bindDropdowns_New('BindGenType', '#ddlGType', {}, '-- Select Generation Type --')
                                            .then(() =>
                                                bindDropdowns_New('BindGenType', '#ddlGenType', {}, '-- Select Generation Type --'))
                                            .then(() =>
                                                bindDropdowns_New('BindGenType', '#ddlGenerationType', {}, '-- Select Generation Type --'))
                                            .then(() => {
                                                BindGTypeData();
                                                clearFields('btnClear2');
                                            })
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var BtnType = document.getElementById("btnSave2").innerText;
            var generation = $("#txtGeneration").val();
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData1',
                    data: JSON.stringify({ generation: generation, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    bindDropdowns_New('BindGenType', '#ddlGType', {}, '-- Select Generation Type --')
                                        .then(() =>
                                            bindDropdowns_New('BindGenType', '#ddlGenType', {}, '-- Select Generation Type --'))
                                        .then(() =>
                                            bindDropdowns_New('BindGenType', '#ddlGenerationType', {}, '-- Select Generation Type --'))
                                        .then(() => {
                                            clearFields('btnClear2');
                                            BindGTypeData();
                                        });
                                }
                            });
                        }
                        else if (response.d == 'exits') {
                            SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        } else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                        $("#loaderShow").hide();
                    }
                });
            }
            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData1',
                            data: JSON.stringify({ generation: generation, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            bindDropdowns_New('BindGenType', '#ddlGType', {}, '-- Select Generation Type --')
                                                .then(() =>
                                                    bindDropdowns_New('BindGenType', '#ddlGenType', {}, '-- Select Generation Type --'))
                                                .then(() =>
                                                    bindDropdowns_New('BindGenType', '#ddlGenerationType', {}, '-- Select Generation Type --'))
                                                .then(() => {
                                                    clearFields('btnClear2');
                                                    BindGTypeData();
                                                });
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }

    }
    else if (tab == "#GenerationName-tab" || tableID == "#tblGname") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData3',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {

                                        bindDropdowns_New('BindGNames', '#ddlGName', {}, "-- Select Generation Name's--")
                                            .then(() =>
                                                bindDropdowns_New('BindGNames', "#ddlGenName", {}, '-- Select Generation Name --'))
                                            .then(() => {
                                                BindGnameData();
                                                clearFields('btnClear3');
                                            })
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var GenName = $("#txtGenerationName").val();
            var BtnType = document.getElementById("btnSave3").innerText;
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData2',
                    data: JSON.stringify({ GenName: GenName, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {

                                    bindDropdowns_New('BindGNames', '#ddlGName', {}, "-- Select Generation Name's--").
                                        then(() =>
                                            bindDropdowns_New('BindGNames', "#ddlGenName", {}, '-- Select Generation Name --'))
                                        .then(() => {
                                            BindGnameData();
                                            clearFields('btnClear3');
                                        })
                                }
                            });
                        }
                        else if (response.d == 'exits') {
                            SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        } else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                        $("#loaderShow").hide();
                    }
                });
            }

            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData2',
                            data: JSON.stringify({ GenName: GenName, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {

                                            bindDropdowns_New('BindGNames', '#ddlGName', {}, "-- Select Generation Name's--")
                                                .then(() =>
                                                    bindDropdowns_New('BindGNames', "#ddlGenName", {}, '-- Select Generation Name --'))
                                                .then(() => {
                                                    BindGnameData();
                                                    clearFields('btnClear3');
                                                })
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }

    }
    else if (tab == "#generationStation-tab" || tableID == "#tblGenStation") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData4',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        BindGStationData();
                                        clearFields('btnClear4');
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var GenName = $("#ddlGName").val();
            var GType = $("#ddlGType").val();
            var GStation = $("#txtGStation").val();
            var BtnType = document.getElementById("btnSave4").innerText;
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData3',
                    data: JSON.stringify({ GenName: GenName, GType: GType, GStation: GStation, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    BindGStationData();
                                    clearFields('btnClear4');
                                }
                            });
                        }
                        else if (response.d.includes('exits')) {
                            var ss = response.d.split('exits');
                            SweetAlert(`This ${ss[1]} Data Already Exist ...!`, 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        } else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                        $("#loaderShow").hide();
                    }
                });
            }

            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData3',
                            data: JSON.stringify({ GenName: GenName, GType: GType, GStation: GStation, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            BindGStationData();
                                            clearFields('btnClear4');
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }
    }
    else if (tab == "#AddMasterUnits-tab" || tableID == "#tblUnitType") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData5',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        BindUnitTypeData();
                                        clearFields('btnClear5');
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var unitType = $("#txtUnitType").val();
            var BtnType = document.getElementById("btnSave5").innerText;
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData4',
                    data: JSON.stringify({ unitType: unitType, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    clearFields('btnClear5');
                                    BindUnitTypeData();
                                }
                            });
                        }
                        else if (response.d.includes('exits')) {
                            var ss = response.d.split('exits');
                            SweetAlert(`This ${ss[1]} Data Already Exist ...!`, 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        } else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                        $("#loaderShow").hide();
                    }
                });
            }

            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData4',
                            data: JSON.stringify({ unitType: unitType, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields('btnClear5');
                                            BindUnitTypeData();
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }
    }
    else if (tab == "#UNITS_LINES-tab" || tableID == "#tblUnits") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData6',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        clearFields('btnClear6');

                                        BindUnitsData();
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var GenName = $("#ddlGenName").val();
            var GenType = $("#ddlGenType").val();

            var UnitType = $("#ddlType").val();
            var check = $("#chk").prop('checked');
            var UnitName = $("#txtUnit").val();
            var vol = $("#ddlVol").val();
            var GenTypeName = $("#ddlGenType option:selected").text();
            var GenNameText = $("#ddlGenName option:selected").text();
            var BtnType = document.getElementById("btnSave6").innerText;

            var Stn;
            if (check == true) {
                Stn = "0";
            } else {
                Stn = $("#ddlGenStation").val();
            }
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData5',
                    data: JSON.stringify({ GenName: GenName, GenType: GenType, Stn: Stn, UnitType: UnitType, check: check, UnitName: UnitName, vol: vol, BtnType: BtnType, GenTypeName: GenTypeName, GenNameText: GenNameText, id: id }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    clearFields('btnClear6');

                                    BindUnitsData();

                                }
                            });
                        }
                        else if (response.d.includes('exits')) {
                            var ss = response.d.split('exits');
                            SweetAlert(`This ${ss[1]} Data Already Exist ...!`, 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        } else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                        $("#loaderShow").hide();
                    }
                });
            }

            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData5',
                            data: JSON.stringify({ GenName: GenName, GenType: GenType, Stn: Stn, UnitType: UnitType, check: check, UnitName: UnitName, vol: vol, BtnType: BtnType, GenTypeName: GenTypeName, GenNameText: GenNameText, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields('btnClear6');

                                            BindUnitsData();
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }


    }
    else if (tab == "#AddEHTType-tab" || tableID == "#tblEHt") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData7',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {

                                        bindDropdowns_New('BindEHTTypeDrop', '#ddlEHTType', {}, '-- Select EHT Type --')
                                            .then(() => {
                                                clearFields('btnClear7');
                                                BindEHTType();
                                            });
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var Eht = $("#txtEht").val();
            var BtnType = document.getElementById("btnSave7").innerText;

            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData6',
                    data: JSON.stringify({ Eht: Eht, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    bindDropdowns_New('BindEHTTypeDrop', '#ddlEHTType', {}, '-- Select EHT Type --')
                                        .then(() => {
                                            clearFields('btnClear7');
                                            BindEHTType();
                                        })

                                }
                            });
                        }
                        else if (response.d.includes('exits')) {
                            var ss = response.d.split('exits');
                            SweetAlert(`This ${ss[1]} Data Already Exist ...!`, 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        } else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                        $("#loaderShow").hide();
                    }
                });
            }

            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData6',
                            data: JSON.stringify({ Eht: Eht, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            bindDropdowns_New('BindEHTTypeDrop', '#ddlEHTType', {}, '-- Select EHT Type --')
                                                .then(() => {
                                                    clearFields('btnClear7');
                                                    BindEHTType();
                                                });
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }


    }
    else if (tab == '#AddEntity-tab' || tableID == '#tblEntity') {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData8',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        BindEnityDetails();
                                        clearFields('btnClear8');
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var dd = $("#ss option:selected").map(function () { return $(this).text(); }).get().join(',');
            var PPA = $("#PPASelect option:selected").map(function () { return $(this).text(); }).get().join(',');

            var fields = [{
                escom: $("#ddlEscom").val(), escomText: $("#ddlEscom option:selected").text(), zone: $("#ddlZone").val(), cir: $("#ddlCircle").val(), div: $("#ddlDivision").val(), stn: $("#ddlSubStation").val(),
                consumer: $("#ddlConsumer").val(), consumerText: $("#ddlConsumer option:selected").text(), GenType: $("#ddlGenerationType").val(), GenTypeText: $("#ddlGenerationType option:selected").text(), Eht: $("#ddlEHTType").val(), entity: $("#txtEntity").val(), date: $("#txtDate").val(),
                vol: $("#ddlVoltage").val(), capacity: $("#txtCapcity").val(), WOPR: dd, PPADetails: PPA, address: $("#txtAddress").val(), contact: $("#txtContact").val(),
                email: $("#txtEmail").val(), lat: $("#txtLatitude").val(), long: $("#txtLongitudes").val(), remark: $("#txtRemarks").val()
            }];
            var BtnType = document.getElementById("btnSave8").innerText;

            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData7',

                    data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    clearFields('btnClear8');
                                    //BindEnityDetails();
                                }
                            });
                        }
                        else if (response.d.includes('exits')) {
                            var ss = response.d.split('exits');
                            SweetAlert(`This ${ss[1]} Data Already Exist ...!`, 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        } else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                        $("#loaderShow").hide();
                    }
                });
            }
            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData7',
                            data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            //BindEnityDetails();
                                            clearFields('btnClear8');
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }

    }
    else if (tab == '#AddGenerator' || (tableID == "#tblGenerator" || tableID == "#tblGenerator1")) {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/deleteData9',
                        data: JSON.stringify({ deletid: deletid, test: test }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        clearFields('btnClear9');
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var fields = [{
                Gen_Name: $("#ddlGenerationName").val(), Gen_Name_Text: $("#ddlGenerationName option:selected").text(), Gen_Type: $("#ddlGeneType").val(), Gen_Stn: $("#ddlGenerationStn").val(), Type: $("#ddlUnitType").val(), unit: $("#ddlUnits").val(),
                unitText: $("#ddlUnits option:selected").text(), cap: $("#txtCapacity").val(), vol: $("#ddlVoltageGen").val(), date: $("#txtMDate").val(), zone: $("#ddlZoneGen").val(), cir: $("#ddlCircleGen").val(), div: $("#ddlDivisionGen").val(),
                stn: $("#ddlStationGen").val(), lineName: $("#txtLineName").val(), lineCode: $("#txtLineCode").val(), MainMeterSlno: $("#txtMainMeter").val(), mf: $("#txtMf").val(), abt: $("#txtAbt").val(),
                MeterMake: $("#ddlMeterMake option:selected").text(), MeterMake_id: $("#ddlMeterMake").val(), ChkMeter: $("#txtChkMeter").val(), mff1: $("#txtMfCM").val(), abtt1: $("#txtAbtCM").val(), MeterMake11: $("#ddlMeterCheckCM").val(), Expp1: $('input[name="rdoStatus1"]:checked').val() || 'F',
                Exp: $('input[name="rdoStatus"]:checked').val() || 'F', Ct: $("#ddlCtRation").val(), pt: $("#ddlPtRatio").val(), MeterMake11Text: $("#ddlMeterCheckCM option:selected").text()
            }];
            var BtnType = document.getElementById("btnSave9").innerText;
            var hideStatus = [
                $("#mainMeterDiv").hasClass('hide'),
                $("#checkMeterDiv").hasClass('hide'),

            ];
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData8',

                    data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id, hideStatus: hideStatus }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    clearFields('btnClear9');
                                    //BindEnityDetails();
                                }
                            });
                        }
                        else if (response.d.includes('exits')) {
                            var ss = response.d.split('exits');
                            SweetAlert(`This ${ss[1]} Data Already Exist ...!`, 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        } else if (response.d.includes("login")) {
                            window.location.href = 'login.aspx';
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                        $("#loaderShow").hide();
                    }
                });
            }
            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData8',
                            data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id, hideStatus: hideStatus }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            //BindEnityDetails();
                                            clearFields('btnClear9');
                                        }
                                    });
                                } else if (response.d.includes("login")) {
                                    window.location.href = 'login.aspx';
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }

    }
    else if (tab == "#Checkmeter-tab") {
        var fields = [{
            zonechkmtr: $("#ddlZonechkmtr option:selected").val(), circlechkmtr: $("#ddlCirclechkmetr option:selected").val(), divchkmtr: $("#ddlDivisionchkmtr option:selected").val(), consuchkmtr: $("#ddlconsumerchkmeter option:selected").val(), stationchkmtr: $("#ddlSubStationchkmtr option:selected").val(), entitynames: $("#ddlentitychkmtr option:selected").val(),
            mainchkmtr: $("#ddlmaincheck option:selected").val(), txtchkmtr: $("#txtcheckmeter").val(), txtmfchkmtr: $("#txtmf").val(), ctratiochkmtr: $("#ddlctratiochkmetr option:selected").val(), ptratiochkmtr: $("#ddlptratiochkmetr  option:selected").val(), checkmeter: $('input[name="rdoStatuschkmtr"]:checked').val() || 'F',
            dateofcommisschkmtr: $("#txtDatecomchkmetr").val(), txtremarkchkmtr: $("#txtremarkchkmeter").val()
        }];

        var BtnType = 'Save'


        id = "";
        $.ajax({
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: '/AddIFPointEntityDetails_Changed.aspx/Savecheckmeter',

            data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id }),
            async: true,
            success: function (response) {
                if (response.d == 'save') {
                    $('#Checkmeter_modal').modal('hide');
                    SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                        if (value) {
                            clearFields('btnclearchkmeter');
                            $("#loaderShow").hide();
                        }
                    });
                }
                else if (response.d.includes('exits')) {
                    $('#Checkmeter_modal').modal('hide');
                    SweetAlert(`Meter Data Already Exist..!`, 'warning', 'btn btn-warning').then((value) => {
                        if (value) {
                            $("#txtcheckmeter").val('');
                            $("#loaderShow").hide();
                        }
                    });
                } else if (response.d.includes("login")) {
                    window.location.href = 'login.aspx';
                }
                else {
                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                        if (value) {
                            $("#loaderShow").hide();
                            $('#Checkmeter_modal').modal('hide');
                        }
                    });
                }
            },
            error: function (xhr, status, error) {
                $("#loaderShow").hide();
            }
        });
    }
    if (tab == "#AddCT_Ratio_tab" || tableID == "#tbl_CT_Ratio") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/delete_CT_Ratio',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        clearFields('btnClear_CT_Ratio');
                                        BindCT_Ratio_Details();
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var CT_ratio = $("#txtCTRatio").val();
            var BtnType = document.getElementById("btnSave_CT_Ratio").innerText;
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData_CT_ratio',
                    data: JSON.stringify({ CT_ratio: CT_ratio, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {
                        if (response.d == 'save') {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    clearFields('btnClear_CT_Ratio');
                                    BindCT_Ratio_Details();
                                }
                                $("#loaderShow").hide();
                            });
                        }
                        else if (response.d == 'exits') {
                            SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();

                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                    }
                });
            }
            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData_CT_ratio',
                            data: JSON.stringify({ CT_ratio: CT_ratio, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields('btnClear_CT_Ratio');

                                            BindCT_Ratio_Details();
                                        }
                                    });
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }
    }
    else if (tab == "#AddPT_Ratio_tab" || tableID == "#tbl_PT_Ratio") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/delete_PT_Ratio',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        clearFields('btnClear_PT_Ratio');
                                        BindPT_Ratio_Details();
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var PT_ratio = $("#txtPTRatio").val();
            var BtnType = document.getElementById("btnSave_PT_Ratio").innerText;
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData_PT_ratio',
                    data: JSON.stringify({ PT_ratio: PT_ratio, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {

                        if (response.d == 'save') {

                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    clearFields('btnClear_PT_Ratio');
                                    BindPT_Ratio_Details();
                                }

                                $("#loaderShow").hide();
                            });
                        }
                        else if (response.d == 'exits') {
                            SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();

                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                    }
                });
            }
            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData_PT_ratio',
                            data: JSON.stringify({ PT_ratio: PT_ratio, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields('btnClear_PT_Ratio');

                                            BindPT_Ratio_Details();
                                        }
                                    });
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }
    }
    else if (tab == "#AddType_of_Meter_Make_tab" || tableID == "#tbl_Type_of_Meter_Make") {
        if (deletid) {
            SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/delete_Type_of_Meter_Make',
                        data: JSON.stringify({ deletid: deletid }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'delete') {
                                SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        clearFields('btnClear_Type_of_meter_make');
                                        Bind_Type_of_meter_make();
                                    }
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                    if (value) {
                                        $("#loaderShow").hide();
                                    }
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
        else {
            var Type_of_meter_make = $("#txtType_of_meter_make").val();
            var BtnType = document.getElementById("btnSave_Type_of_meter_make").innerText;
            if (BtnType == "Save") {
                id = "";
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddIFPointEntityDetails_Changed.aspx/SaveData_Type_of_meter_make',
                    data: JSON.stringify({ Type_of_meter_make: Type_of_meter_make, BtnType: BtnType, id: id }),
                    async: true,
                    success: function (response) {

                        if (response.d == 'save') {

                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                if (value) {
                                    clearFields('btnClear_Type_of_meter_make');

                                    Bind_Type_of_meter_make();
                                }

                                $("#loaderShow").hide();
                            });
                        }
                        else if (response.d == 'exits') {
                            SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();
                                }
                            });
                        }
                        else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                                if (value) {
                                    $("#loaderShow").hide();

                                }
                            });
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                    }
                });
            }
            else if (BtnType == "Update") {
                SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData_Type_of_meter_make',
                            data: JSON.stringify({ Type_of_meter_make: Type_of_meter_make, BtnType: BtnType, id: id }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'Update') {
                                    SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields('btnClear_Type_of_meter_make');

                                            Bind_Type_of_meter_make();
                                        }
                                    });
                                }
                                else if (response.d == 'exits') {
                                    SweetAlert('Data Already Exist ...!', 'warning', 'btn btn-warning').then((value) => {
                                        if (value) {
                                            $("#loaderShow").hide();
                                        }
                                    });
                                }
                                else {
                                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                            }
                        });
                    }
                    else {
                        $("#loaderShow").hide();
                    }
                });
            }
        }
    }
    //new code
    else if (tab == "#AddMeter_Details_tab") {
        debugger;
        var BtnType = document.getElementById("btnSave10").innerText;

        var fields = [{
            zone_id: $('#ddlZone_meter_Details').val(), zone: $("#ddlZone_meter_Details option:selected").text(), circle_id: $("#ddlCircle_meter_Details").val(), circle: $("#ddlCircle_meter_Details option:selected").text(),
            div_id: $("#ddlDivision_meter_Details").val(), div: $("#ddlDivision_meter_Details option:selected").text(), consumer_id: $("#ddlTypeConscm").val(), consumer: $("#ddlTypeConscm option:selected").text(),
            enity: $("#ddlIfPointscm").val(), enity_id: $("#ddlIfPointscm option:selected").text(), stn: $("#ddlSubIdcm option:selected").text(), stn_id: $("#ddlSubIdcm").val()
        }];
        var reapterFileds = {};
        if ((fields[0]["consumer"] == "NCEP" || fields[0]["consumer"] == "EHT") && BtnType != "Update") {
            for (var val of AllFields) {
                const key = val.label.replace(/ /g, '_').replace(/:/g, '');

                if (val.id.includes('ddl')) {

                    if (reapterFileds[`${key}_id`]) {
                        reapterFileds[`${key}_id`] += ',' + $(`#${val.id}`).val();
                    } else {
                        reapterFileds[`${key}_id`] = $(`#${val.id}`).val();
                    }
                    if (reapterFileds[`${key}`]) {
                        reapterFileds[`${key}`] += ',' + $(`#${val.id} option:selected`).text();
                    } else {
                        reapterFileds[`${key}`] = $(`#${val.id} option:selected`).text();
                    }
                }
                else if (val.types != undefined && val.types.includes('checkbox')) {
                    var flag;
                    if (val.id.includes('inlineRadio3-M')) {
                        flag = 'mm';
                    } else {
                        flag = 'ch';
                    }
                    if (reapterFileds[`${key}_${flag}`]) {
                        reapterFileds[`${key}_${flag}`] += ',' + ($(`input[id='${val.id}']:checked`).val() || "F");
                    } else {
                        reapterFileds[`${key}_${flag}`] = $(`input[id='${val.id}']:checked`).val() || "F";
                    }
                }
                else {
                    if (reapterFileds[key]) {
                        reapterFileds[key] += ',' + $(`#${val.id}`).val();
                    } else {
                        reapterFileds[key] = $(`#${val.id}`).val();
                    }
                }
            }
        }
        else if (fields[0]["consumer"] != "NCEP" || fields[0]["consumer"] != "EHT") {
            let chkImp = $(`input[id='checkckmeter1']:checked`).val();
            let mainImp = ($(`input[id='checMainmeter1']:checked`).val());
            if (mainImp == undefined) {
                mainImp = "F";
            }
            if (chkImp == undefined) {
                chkImp = "F";
            }
            reapterFileds['MainMeterNum'] = $("#txtMainMeterNum").val();
            reapterFileds['MfMeter'] = $("#txtMfMeter").val();
            reapterFileds['MchkImp'] = mainImp;
            reapterFileds['CheckMeterNum'] = $("#txtCheckMeterNum").val();
            reapterFileds['CheckMf'] = $("#txtCheckMf").val();
            reapterFileds['ChImp'] = chkImp;
            reapterFileds['Ct'] = $("#ddlCtRationMeter").val();
            reapterFileds['pt'] = $("#ddlPtRatioMeter").val();
            reapterFileds['meterDate'] = $("#txtMeterDateCom").val();
            reapterFileds['MeterMake'] = $("#ddlMeterMakeType").val();
            reapterFileds['MeterMake_text'] = $("#ddlMeterMakeType option:selected").text();
            reapterFileds['remarks'] = $("#txtRemakrsRep1").val();

            reapterFileds['UpdateRRNo'] = $("#txtRRNOEdit").val();
        }

        var fields_rep = [reapterFileds];

        var remark = $("#txtRemarksRep").val();
        if (BtnType == "Save") {
            id = "";
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddIFPointEntityDetails_Changed.aspx/SaveData9',

                data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id, fields_rep: fields_rep, remark: remark, consumer: fields[0]["consumer"] }),
                async: true,
                success: function (response) {
                    if (response.d == 'save') {
                        SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                            if (value) {
                                clearFields('btnClear10');
                                //BindEnityDetails();
                            }
                        });
                    }
                    else if (response.d.includes('exits')) {
                        var ss = response.d.split('exits');
                        SweetAlert(`This ${ss[1]} Data Already Exist ...!`, 'warning', 'btn btn-warning').then((value) => {
                            if (value) {
                                $("#loaderShow").hide();
                            }
                        });
                    } else if (response.d.includes("login")) {
                        SweetAlert('Login Session Out Please Login Again', 'warning', 'btn btn-warning').then(() => {
                            window.location.href = 'login.aspx';
                        })
                    }
                    else {
                        SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                            if (value) {
                                $("#loaderShow").hide();
                            }
                        });
                    }
                },
                error: function (xhr, status, error) {
                    console.error('Error saving data:', error);
                    $("#loaderShow").hide();
                }
            });
        }
        else if (BtnType == "Update") {
            SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                if (value) {
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddIFPointEntityDetails_Changed.aspx/SaveData9',
                        data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id, fields_rep: fields_rep, remark: remark, consumer: fields[0]["consumer"] }),
                        async: true,
                        success: function (response) {
                            if (response.d == 'Update') {
                                SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                    if (value) {
                                        //BindEnityDetails();
                                        clearFields('btnClear10');
                                    }
                                });
                            } else if (response.d.includes("login")) {
                                SweetAlert('Login Session Out Please Login Again', 'warning', 'btn btn-warning').then(() => {
                                    window.location.href = 'login.aspx';
                                });
                            }
                            else {
                                SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                                $("#loaderShow").hide();
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error('Error saving data:', error);
                        }
                    });
                }
                else {
                    $("#loaderShow").hide();
                }
            });
        }
    }
    else if (tab == "#AddMeter_Details_tab_new") {
        debugger;
        var BtnType = document.getElementById("btnSave10").innerText;
        var ifPoint = $("#ddlIfPointscm").val();
        //var fields = [{
        //    genName: $("#txtGenName").val(), rrno: $("#txtRRNUMBER").val(), cap: $("#txtCapa").val(), mainMtr: $("#txtMainMtr").val(), mainMF: $("#txtMainMF").val(),
        //    checkMtr: $("#txtCheckMtr").val(), checkMF: $("#txtCHkMf").val(), genType: $("#ddlGenTyper").val(), mtrMake: $("#ddlMtrMake").val(), ct: $("#ddlCTr").val(),
        //    pt: $("#ddlPtR").val(), ExpMain: $('input[id="inlineRadiotMainImp"]:checked').val() || 'F', ExpChk: $('input[id="inlineRadiotChkImp"]:checked').val() || 'F',
        //    mtrMake_text: $("#ddlMtrMake option:selected").text()
        //}];
        let repeated = {};
        if (ChildMtrField.length > 0) {
            for (let element of ChildMtrField) {
                if (element.field.includes('ddl')) {
                    if (!repeated[element.label]) {
                        repeated[element.label] = '';
                        repeated[element.label + '_id'] = '';
                    }
                    repeated[element.label + '_id'] += (repeated[element.label + '_id'] ? '@' : '') + $(`#${element.field}`).val();
                    repeated[element.label] += (repeated[element.label] ? '@' : '') + $(`#${element.field} option:selected`).text();
                } else if (element.field.includes('inlineRadio')) {
                    let flag = element.field.includes('inlineRadiotMainImp') ? 'mm' : 'ch';
                    let key = `${element.label}_${flag}`;

                    if (!repeated[key]) {
                        repeated[key] = '';
                    }
                    repeated[key] += (repeated[key] ? '@' : '') + ($(`input[id='${element.field}']:checked`).val() || "F");
                } else {
                    if (!repeated[element.label]) {
                        repeated[element.label] = '';
                    }
                    repeated[element.label] += (repeated[element.label] ? '@' : '') + $(`#${element.field}`).val();
                }
            }
        }
        var Final_fields = [repeated];
        $.ajax({
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: '/AddIFPointEntityDetails_Changed.aspx/SaveData10',
            data: JSON.stringify({ repeatedFields: Final_fields, BtnType: BtnType, ifPoint: ifPoint, MtrNo: MtrSlno }),
            async: true,
            success: function (responds) {
                if (responds.d == 'save') {
                    SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                        if (value) {
                            clearFields('btnClear11');
                            //BindEnityDetails();
                        }
                    });
                }
                else if (responds.d.includes('exits')) {
                    var ss = responds.d.split('exits');
                    SweetAlert(`This ${ss[1]} Data Already Exist ...!`, 'warning', 'btn btn-warning').then((value) => {
                        if (value) {
                            $("#loaderShow").hide();
                        }
                    });
                } else if (responds.d.includes("login")) {
                    SweetAlert('Login Session Out Please Login Again', 'warning', 'btn btn-warning').then(() => {
                        window.location.href = 'login.aspx';
                    });
                }
                else {
                    SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                        if (value) {
                            $("#loaderShow").hide();
                        }
                    });
                }
            },
            error: function (xhr, status, error) {
                alert(error);
            }
        });
    }
    else if (tab == '#AddMeterConstant') {

        var fields = [{
            Gen_Name: $("#ddlGenerationNameMC").val(), Gen_Name_Text: $("#ddlGenerationNameMC option:selected").text(), Gen_Type: $("#ddlGeneTypeMC").val(), Gen_Stn: $("#ddlGenerationStnMC").val(), Type: $("#ddlUnitTypeMC").val(), unit: $("#ddlUnitsMC").val(),
            unitText: $("#ddlUnitsMC option:selected").text(), date: $("#txtMDateMC").val(), zone: $("#ddlZoneGenMC").val(), cir: $("#ddlCircleGenMC").val(), div: $("#ddlDivisionGenMC").val(),
            stn: $("#ddlStationGenMC").val(), Consumer: $("#ddlConsumerMC").val(), Entity: $("#ddlIfPointsMC").val(), meterno: $("#ddlmmcmMC").val(), finalai: $("#txtfinalai").val(), finalae: $("#txtfinalae").val()
            , mf: $("#txtMfMC").val(), Ct: $("#ddlCtRationMC").val(), pt: $("#ddlPtRatioMC").val(), initialai: $("#txtinitialai").val(), initialae: $("#txtinitialae").val()
            , block: $("#ddlblock option:selected").text(), remarks: $("#txtRemarksMC").val(), Exp: $('input[name="rdoStatusMC"]:checked').val() || 'F'
        }];
        var BtnType = document.getElementById("btnSaveMC").innerText;
        if (BtnType == "Save") {
            id = "";
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddIFPointEntityDetails_Changed.aspx/savemc',

                data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id }),
                async: true,
                success: function (response) {
                    if (response.d == 'save') {
                        $("#loaderShow").hide();

                        SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                            if (value) {
                                //BindEnityDetails();
                                clearFields('btnClearMC');
                            }

                        });
                    } else if (response.d.includes("login")) {
                        window.location.href = 'login.aspx';
                    }
                    else {
                        SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                            if (value) {
                                $("#loaderShow").hide();
                            }
                        });
                    }
                },
                error: function (xhr, status, error) {
                    console.error('Error saving data:', error);
                    $("#loaderShow").hide();
                }
            });
        }
    }
    else if (tab == '#AddReplacementMeter') {

        var fields = [{
            Gen_Name: $("#ddlGenerationNameMCRP").val(), Gen_Name_Text: $("#ddlGenerationNameMCRP option:selected").text(), Gen_Type: $("#ddlGeneTypeMCRP").val(), Gen_Stn: $("#ddlGenerationStnMCRP").val(), Type: $("#ddlUnitTypeMCRP").val(), unit: $("#ddlUnitsMCRP").val(),
            unitText: $("#ddlUnitsMCRP option:selected").text(), date: $("#txtMDateMCRP").val(), dateexp: $("#txtMDateMCRPexp").val(), zone: $("#ddlZoneGenMCRP").val(), cir: $("#ddlCircleGenMCRP").val(), div: $("#ddlDivisionGenMCRP").val(),
            stn: $("#ddlStationGenMCRP").val(), Consumer: $("#ddlConsumerMCRP").val(), Entity: $("#ddlIfPointsMCRP").val(), meterno: $("#ddlmmcmMCRP").val(), finalai: $("#txtfinalaiRP").val(), finalae: $("#txtfinalaeRP").val()
            , mf: $("#txtMfMCRP").val(), Ct: $("#ddlCtRationMCRP").val(), pt: $("#ddlPtRatioMCRP").val(), initialai: $("#txtinitialaiRP").val(), initialae: $("#txtinitialaeRP").val()
            , block: $("#ddlblockRP option:selected").text(), blockexp: $("#ddlblockRPexp option:selected").text(), remarksexp: $("#txtRemarksMCRPexp").val(), remarks: $("#txtRemarksMCRP").val(), Exp: $('input[name="rdoStatusMCRP"]:checked').val() || 'F'
            , Repmeterno: $("#txtmeternoRP").val(), metermake: $("#ddlMeterMakeRP option:selected").text(), meterfaulty: $("#ddlmeterfaultyRP").val(), meterfaultyreason: $("#txtmeterfaultyRP").val()
        }];
        var BtnType = document.getElementById("btnSaveMCRP").innerText;
        if (BtnType == "Save") {
            id = "";
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddIFPointEntityDetails_Changed.aspx/savemcRP',

                data: JSON.stringify({ fields: fields, BtnType: BtnType, id: id }),
                async: true,
                success: function (response) {
                    if (response.d == 'save') {
                        $("#loaderShow").hide();

                        SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                            if (value) {
                                //BindEnityDetails();
                                clearFields('btnClearMCRP');
                            }

                        });
                    } else if (response.d.includes("login")) {
                        window.location.href = 'login.aspx';
                    }
                    else {
                        SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
                            if (value) {
                                $("#loaderShow").hide();
                            }
                        });
                    }
                },
                error: function (xhr, status, error) {
                    console.error('Error saving data:', error);
                    $("#loaderShow").hide();
                }
            });
        }
    }
}
const BindCT_Ratio_Details = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindCT_Ratio_Details',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#div_CT_Ratio").removeClass('hide');
                    const cleanedData = cleanData(response.d);
                    addRowsToTable(cleanedData, '#tbl_CT_Ratio', 'tblBody_CT_Ratio');
                }
                else {
                    $('.panel-body').css('display', 'block');
                    $("#div_CT_Ratio").removeClass('hide');
                    HandleNoData("#tbl_CT_Ratio");
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#div_CT_Ratio").removeClass('hide');
                HandleNoData("#tbl_CT_Ratio");
            }
        },
    });
}
const BindPT_Ratio_Details = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindPT_Ratio_Details',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#div_PT_Ratio").removeClass('hide');
                    const cleanedData = cleanData(response.d);

                    addRowsToTable(cleanedData, '#tbl_PT_Ratio', 'tblBody_PT_Ratio');
                }
                else {
                    $('.panel-body').css('display', 'block');
                    $("#div_PT_Ratio").removeClass('hide');
                    HandleNoData("#tbl_PT_Ratio");
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#div_PT_Ratio").removeClass('hide');
                HandleNoData("#tbl_PT_Ratio");
            }
        },
    });
}
const Bind_Type_of_meter_make = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/Bind_Type_of_meter_make',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#div_Type_of_Meter_Make").removeClass('hide');
                    const cleanedData = cleanData(response.d);

                    addRowsToTable(cleanedData, '#tbl_Type_of_Meter_Make', 'tblBody_Type_of_Meter_Make');
                }
                else {
                    $('.panel-body').css('display', 'block');
                    $("#div_Type_of_Meter_Make").removeClass('hide');
                    HandleNoData("#tbl_Type_of_Meter_Make");
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#div_Type_of_Meter_Make").removeClass('hide');
                HandleNoData("#tbl_Type_of_Meter_Make");
            }
        },
    });
}
const BindData = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindData',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblCon").removeClass('hide');
                    const cleanedData = cleanData(response.d);

                    addRowsToTable(cleanedData, '#tblConsumer', 'tblBody', [1]);
                }
                else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblCon").removeClass('hide');
                    HandleNoData("#tblConsumer", [1]);
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#idTblCon").removeClass('hide');
                HandleNoData("#tblConsumer", [1]);
            }
        },
    });
}
const cleanData = (data) => {
    return data.map(row => {
        const { __type, ...cleanRow } = row;
        return cleanRow;
    });
}
const BindGTypeData = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindGTypeData',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGtype").removeClass('hide');
                    var cleanedData = cleanData(response.d);

                    addRowsToTable(cleanedData, '#tblGtype', 'tblBody1', [1]);
                }
                else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGtype").removeClass('hide');
                    HandleNoData("#tblGtype", [1]);
                }
            }
            else {
                $('.panel-body').css('display', 'block');

                $("#idTblGtype").removeClass('hide');
                HandleNoData("#tblGtype", [1]);
            }
        },
    });
}
const BindGnameData = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindGnameData',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGname").removeClass('hide');
                    var cleanedData = cleanData(response.d);
                    addRowsToTable(cleanedData, '#tblGname', 'tblBody2', [1]);
                } else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGname").removeClass('hide');
                    HandleNoData("#tblGname", [1]);
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#idTblGname").removeClass('hide');
                HandleNoData("#tblGname", [1]);
            }
        }
    });
}
const BindUnitsData = () => {

    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindUnitsData_Detail',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblMstUnits").removeClass('hide');
                    var cleanedData = cleanData(response.d);
                    addRowsToTable(cleanedData, '#tblUnits', 'tblBody5', [1, 2, 3, 4, 6, 8, 10, 14]);
                } else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblMstUnits").removeClass('hide');
                    HandleNoData("#tblUnits", [1, 2, 3, 4, 6, 8, 10, 14]);
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#idTblMstUnits").removeClass('hide');
                HandleNoData("#tblUnits", [1, 2, 3, 4, 6, 8, 10, 14]);
            }
        }, error: function (error) {

        }
    });
}
const BindGStationData = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindGStationData',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGenStation").removeClass('hide');
                    var cleanedData = cleanData(response.d);
                    addRowsToTable(cleanedData, '#tblGenStation', 'tblBody3', [1, 4, 6]);
                } else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGenStation").removeClass('hide');
                    HandleNoData("#tblGenStation", [1, 4, 6]);
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#idTblGenStation").removeClass('hide');
                HandleNoData("#tblGenStation", [1, 4, 6]);
            }
        },
    });
}
const BindUnitTypeData = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindUnitTypeData',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblUnit").removeClass('hide');
                    var cleanedData = cleanData(response.d);
                    addRowsToTable(cleanedData, "#tblUnitType", "tblBody4", [1]);
                } else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblUnit").removeClass('hide');
                    HandleNoData("#tblUnitType", [1]);
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#idTblUnit").removeClass('hide');
                HandleNoData("#tblUnitType", [1]);
            }
        }, error: function (error) {

        }
    });
}
const BindEHTType = () => {
    $("#loaderShow").show();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindEHTType',
        data: JSON.stringify({}),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblEht").removeClass('hide');
                    var cleanedData = cleanData(response.d);
                    addRowsToTable(cleanedData, "#tblEHt", "tblBody6", [1]);
                } else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblEht").removeClass('hide');
                    HandleNoData("#tblEHt", [1]);
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#idTblEht").removeClass('hide');
                HandleNoData("#tblEHt");
            }
        },
    });
}
const BindGenerator_Details = () => {
    $("#loaderShow").show();

    var allVal = $("#ddlGenerationName,#ddlGeneType,#ddlGenerationStn,#ddlUnitType").map(function () {
        return $(this).val()
    }).get();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindGenerator_Details',
        data: JSON.stringify({ allVal: allVal }),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGenerator").removeClass('hide');
                    const cleanedData = cleanData(response.d);

                    addRowsToTable(cleanedData, '#tblGenerator', 'tblBody8', [1, 3, 5, 7, 9, 11, 14, 17, 19, 22, 28]);
                }
                else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGenerator").removeClass('hide');
                    HandleNoData("#tblGenerator", [1, 3, 5, 7, 9, 11, 14, 17, 19, 22, 28]);
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#idTblGenerator").removeClass('hide');
                HandleNoData("#tblGenerator", [1, 3, 5, 7, 9, 11, 14, 17, 19, 22, 28]);
            }
        },
    });
}
const BindGenISTLine = () => {
    $("#loaderShow").show();

    var allVal = $("#ddlGenerationName, #ddlZoneGen, #ddlCircleGen, #ddlDivisionGen, #ddlStationGen").map(function () {
        return $(this).val();
    }).get();
    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/BindGenISTLine',
        data: JSON.stringify({ allVal: allVal }),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGenerator1").removeClass('hide');
                    const cleanedData = cleanData(response.d);
                    addRowsToTable(cleanedData, '#tblGenerator1', 'tblBody9', [1, 3, 5, , 7, 9, 11, 20, 22, 24, 26]);
                }
                else {
                    $('.panel-body').css('display', 'block');
                    $("#idTblGenerator1").removeClass('hide');
                    HandleNoData("#tblGenerator1");
                }
            }
            else {
                $('.panel-body').css('display', 'block');
                $("#idTblGenerator1").removeClass('hide');
                HandleNoData("#tblGenerator1");
            }
        },
    });
}
const addRowsToTable = (data, tableID, tableBodyID, visibleArr) => {

    if ($.fn.DataTable.isDataTable(tableID)) {
        var table = $(tableID).DataTable();
        table.clear();
        table.destroy();
    }
    const tbody = document.getElementById(tableBodyID);
    tbody.innerHTML = '';

    data.forEach(row => {
        const tr = document.createElement('tr');

        const tdActions = document.createElement('td');

        const editButton = document.createElement('button');
        editButton.classList.add('btn', 'btn-primary');
        editButton.id = 'btnEdit';
        editButton.type = 'button';
        editButton.style.marginRight = '10px';


        const editIcon = document.createElement('i');
        editIcon.classList.add('bi', 'bi-pencil-square');
        editButton.appendChild(editIcon);

        editButton.appendChild(document.createTextNode(' Edit'));

        editButton.onclick = () => editFunction(tr, tableID);


        const deleteButton = document.createElement('button');
        deleteButton.classList.add('btn', 'btn-danger');
        deleteButton.id = 'btnDelete';
        deleteButton.type = 'button';

        const deleteIcon = document.createElement('i');
        deleteIcon.classList.add('bi', 'bi-trash3-fill');
        deleteButton.appendChild(deleteIcon);

        deleteButton.appendChild(document.createTextNode(' Delete'));

        deleteButton.onclick = () => deletFunction(tr, tableID);

        tdActions.appendChild(editButton);
        tdActions.appendChild(deleteButton);

        tr.appendChild(tdActions);

        Object.values(row).forEach((cell, index) => {
            const td = document.createElement('td');
            td.textContent = cell;

            if (index === 0) {
                td.classList.add('sorting_1');
                td.setAttribute('tabindex', '0');
            }
            tr.appendChild(td);
        });
        tbody.appendChild(tr);
    });

    $(tableID).show();
    $(tableID).DataTable({
        paging: true,
        ordering: true,
        info: true,
        responsive: false,
        scrollX: true,
        scrollY: "300px",
        scrollCollapse: true,
        autoWidth: false,
        columnDefs: [
            {
                width: '100px', targets: 0,
                visible: false, targets: visibleArr
            }
        ],
        fixedColumns: {
            leftColumns: 1
        }
    });
    $("#loaderShow").hide();
}
const editFunction = (tr, tableID) => {
    debugger;
    TableRowStyle(tr, tableID, true);

    $("#loaderShow").show();

    const table = $(tableID).DataTable();
    const rowData = table.row(tr).data();

    //const rowData = Array.from(tr.children).map(td => td.textContent.trim());

    id = rowData[1];

    if (tableID == "#tblConsumer") {
        $("#ddlGeneration").val(rowData[3]).trigger('change');
        $("#txtConsumer").val(rowData[2]);
        document.getElementById("btnSave").innerText = "Update";

        $("#btnClear").show();
        $("#btnView,#loaderShow").hide();
    }
    else if (tableID == "#tblGtype") {
        $("#txtGeneration").val(rowData[2]);
        document.getElementById("btnSave2").innerText = "Update";
        $("#btnClear2").show();
        $("#btnView2,#loaderShow").hide();
    }
    else if (tableID == "#tblGname") {
        $("#txtGenerationName").val(rowData[2]);
        document.getElementById("btnSave3").innerText = "Update";

        $("#btnClear3").show();
        $("#loaderShow,#btnView3").hide();
    }
    else if (tableID == "#tblGenStation") {

        bindDropdowns_New('BindGNames', '#ddlGName', {}, "-- Select Generation Name's--", rowData[4])
            .then(() => bindDropdowns_New('BindGenType', '#ddlGType', {}, '-- Select Generation Type --', rowData[6]))
            .then(() => {
                $("#txtGStation").val(rowData[2]);
                document.getElementById("btnSave4").innerText = "Update";
                $("#btnView4,#loaderShow").hide();
                $("#btnClear4").show();
            })
            .catch(error => {

            });
    }
    else if (tableID == "#tblUnitType") {
        $("#txtUnitType").val(rowData[2]);
        document.getElementById("btnSave5").innerText = "Update";
        $("#btnView5").hide();
        $("#btnClear5").show();

        $("#loaderShow").hide();
    }
    else if (tableID == "#tblUnits") {
        bindDropdowns_New('BindGNames', "#ddlGenName", {}, '-- Select Generation Name --', rowData[3])
            .then(() => bindDropdowns_New('BindGenType', '#ddlGenType', {}, '-- Select Generation Type --', rowData[2]))
            .then(() => bindDropdowns_New('BindStationDrop', '#ddlGenStation', { GenName: $("#ddlGenName").val(), GenType: $("#ddlGenType").val() }, '-- Select Station  --', rowData[4]))
            .then(() => bindDropdowns_New('BindVoltage', '#ddlVol', {}, '-- Select Voltage --', rowData[10]))
            .then(() => bindDropdowns_New('BindUnitType', '#ddlType', {}, '-- Select Unit Type --', rowData[6]))
            .then(() => {
                $("#txtUnit").val(rowData[5]);
                var check = rowData[14];
                if (check == 'True') {
                    $("#chk").prop('checked', true);
                } else {
                    $("#chk").prop('checked', false);
                }
                UnitsCheck();
                document.getElementById("btnSave6").innerText = "Update";
                $("#btnView6").hide();
                $("#btnClear6").show();
            })
            .then(() => {
                $("#loaderShow").hide();
            })
            .catch(error => {

            });


    }
    else if (tableID == "#tblEHt") {
        $("#txtEht").val(rowData[2]);
        document.getElementById("btnSave7").innerText = "Update";
        $("#btnView7").hide();
        $("#btnClear7").show();
        $("#loaderShow").hide();

    }
    else if (tableID == "#tblEntity") {

        bindDropdowns_New('BindEscom', '#ddlEscom', {}, '-- Select Escoms --', rowData[2])
            .then(() => bindDropdowns_New('BindZone', '#ddlZone', { Escom: $("#ddlEscom").val() }, '-- Select Zone --', rowData[4]))
            .then(() => bindDropdowns_New('BindCircle', '#ddlCircle', { zone: $("#ddlZone").val() }, '-- Select Circle --', rowData[8]))
            .then(() => bindDropdowns_New('BindDivision', '#ddlDivision', { circle: $("#ddlCircle").val() }, '-- Select Division --', rowData[10]))
            .then(() => bindDropdowns_New('BindStation', '#ddlSubStation', { division: $("#ddlDivision").val() }, '-- Select Sub-Station --', rowData[12]))
            .then(() => BindStationDetails())
            .then(() => bindDropdowns_New('BindEHTTypeDrop', '#ddlEHTType', {}, '-- Select EHT Type --', rowData[20]))
            .then(() => bindDropdowns_New('BindConsumer', '#ddlConsumer', {}, '-- Select Consumer Type --', rowData[18]))
            .then(() => bindDropdowns_New('BindVoltage', '#ddlVoltage', {}, '-- Select Voltage --', rowData[14]))
            .then(() => bindDropdowns_New('BindGenType', '#ddlGenerationType', {}, '-- Select Generation Type --', rowData[22]))
            .then(() => {
                $("#txtEntity").val(rowData[16]);
                $("#txtDate").val(rowData[17]);

                $.each(rowData[24].split(","), function (index, value) {
                    $('#ss')[0].sumo.selectItem(value);
                });

                $.each(rowData[25].split(","), function (index, value) {
                    $('#PPASelect')[0].sumo.selectItem(value);
                });

                $("#txtRemarks").val(rowData[29]);
                $("#txtLongitudes").val(rowData[27]);
                $("#txtLatitude").val(rowData[26]);
                $("#txtEmail").val(rowData[32]);
                $("#txtContact").val(rowData[31]);
                $("#txtCapcity").val(rowData[28]);
                $("#txtAddress").val(rowData[30]);


                document.getElementById("btnSave8").innerText = "Update";
                $("#btnView8").hide();
                $("#btnClear8").show();
            })
            .then(() => {
                $("#loaderShow").hide();
            })
            .catch(error => {
            });
    }
    else if (tableID == "#tblGenerator" || tableID == "#tblGenerator1") {

        if (rowData[2] == "IST-LINES") {
            $("#idZone,#idCircle,#idDiv,#idStn,#idLineName,#idLineCode").removeClass('hide');
            $("#idCap,#idUnits,#idType,#GenStn,#idGenetype").addClass('hide');

            $("#idCap").addClass('hide');

            bindDropdowns_New('BindGNames', '#ddlGenerationName', {}, '-- Select Generation Name --', rowData[3])
                .then(() => bindDropdowns_New('BindZoneGen', '#ddlZoneGen', {}, '-- Select Zone --', rowData[5]))
                .then(() => bindDropdowns_New('BindCircle', '#ddlCircleGen', { zone: $("#ddlZoneGen").val() }, '-- Select Circle --', rowData[7]))
                .then(() => bindDropdowns_New('BindDivision', '#ddlDivisionGen', { circle: $("#ddlCircleGen").val() }, '-- Select Division --', rowData[9]))
                .then(() => bindDropdowns_New('BindStation', '#ddlStationGen', { division: $("#ddlDivisionGen").val() }, '-- Select Sub-Station --', rowData[11]))
                .then(() => {
                    $("#txtLineName").val(rowData[12]);
                    $("#txtLineCode").val(rowData[13]);
                    $("#txtMDate").val(rowData[14]);
                    $("#ddlVoltageGen").val(rowData[26]).trigger('change');
                    if (rowData[15] == "Main Meter") {
                        $("#checkMeterDiv").addClass('hide');
                        $("#mainMeterDiv").removeClass('hide');

                        $("#txtMainMeter").val(rowData[16]);
                        $("#txtMf").val(rowData[17]);
                        $("#txtAbt").val(rowData[18]);
                        $("#ddlMeterMake").val(rowData[20]).trigger('change');


                    } else if (rowData[15] == 'Check Meter') {
                        $("#mainMeterDiv").addClass('hide');
                        $("#checkMeterDiv").removeClass('hide');


                        $("#txtChkMeter").val(rowData[16]);
                        $("#txtMfCM").val(rowData[17]);
                        $("#txtAbtCM").val(rowData[18]);
                        $("#ddlMeterCheckCM").val(rowData[20]).trigger('change');

                    }
                    $("#ddlCtRation").val(rowData[22]).trigger('change');
                    $("#ddlPtRatio").val(rowData[24]).trigger('change');
                });
        }
        else {

            $("#ddlUnits").prop('disabled', true);
            $("#ddlUnitType").prop('disabled', true);
            $("#ddlGenerationStn").prop('disabled', true);
            $("#ddlGeneType").prop('disabled', true);
            $("#ddlGenerationName").prop('disabled', true);
            $("#ddlVoltageGen").prop('disabled', true);

            $("#idZone,#idCircle,#idDiv,#idStn,#idLineName,#idLineCode").addClass('hide');
            $("#idCap,#idUnits,#idType,#GenStn,#idGenetype").removeClass('hide');


            bindDropdowns_New('BindGNames', '#ddlGenerationName', {}, '-- Select Generation Name --', rowData[3])
                .then(() => bindDropdowns_New('BindGenType', '#ddlGeneType', {}, '-- Select Generation Type --', rowData[5]))
                .then(() => bindDropdowns_New('BindStationDrop', '#ddlGenerationStn', { GenName: $("#ddlGenerationName").val(), GenType: $("#ddlGeneType").val() }, '-- Select Station  --', rowData[7]))
                .then(() => bindDropdowns_New('BindUnitType', '#ddlUnitType', {}, '-- Select Unit Type --', rowData[9]))
                .then(() => bindDropdowns_New('BindUnits', '#ddlUnits', { genName: rowData[3], genType: rowData[5], stn: rowData[7], unitType: rowData[9] }, '-- Select Units --', rowData[11]))
                .then(() => {
                    $("#ddlVoltageGen").val(rowData[22]).trigger('change');
                    $("#txtMDate").val(rowData[25]);
                    $("#txtCapacity").val(rowData[23]);

                })
            if (rowData[13] == "MAIN METER") {
                $("#checkMeterDiv").addClass('hide');
                $("#mainMeterDiv").removeClass('hide');

                $("#txtMainMeter").val(rowData[12]);
                $("#txtMf").val(rowData[20]);
                $("#txtAbt").val(rowData[24]);
                $("#ddlMeterMake").val(rowData[14]).trigger('change');

                $("#inlineRadio1").prop('checked', rowData[28] == "R");


            }
            else if (rowData[13] == "CHECK METER") {
                $("#mainMeterDiv").addClass('hide');
                $("#checkMeterDiv").removeClass('hide');

                $("#txtChkMeter").val(rowData[12]);
                $("#txtMfCM").val(rowData[20]);
                $("#txtAbtCM").val(rowData[24]);
                $("#ddlMeterCheckCM").val(rowData[14]).trigger('change');

                $("#inlineRadio2").prop('checked', rowData[28] == "R");

            }

            $("#ddlCtRation").val(rowData[17]).trigger('change');
            $("#ddlPtRatio").val(rowData[19]).trigger('change');

        }

        document.getElementById("btnSave9").innerText = "Update";
        $("#btnView9").hide();
        $("#btnClear9").show();

        $("#loaderShow").hide();

    }
    else if (tableID == "#tbl_CT_Ratio") {
        $("#txtCTRatio").val(rowData[2]);
        document.getElementById("btnSave_CT_Ratio").innerText = "Update";
        $("#btnView_CT_Ratio").hide();
        $("#btnClear_CT_Ratio").show();
        $("#loaderShow").hide();
    }
    else if (tableID == "#tbl_PT_Ratio") {
        $("#txtPTRatio").val(rowData[2]);
        document.getElementById("btnSave_PT_Ratio").innerText = "Update";
        $("#btnView_PT_Ratio").hide();
        $("#btnClear_PT_Ratio").show();
        $("#loaderShow").hide();
    }
    else if (tableID == "#tbl_Type_of_Meter_Make") {
        $("#txtType_of_meter_make").val(rowData[2]);
        document.getElementById("btnSave_Type_of_meter_make").innerText = "Update";
        $("#btnView_Type_of_meter_make").hide();
        $("#btnClear_Type_of_meter_make").show();
        $("#loaderShow").hide();
    }
    else if (tableID == "#tbl_Meter_details") {
        debugger;


        document.getElementById("btnSave10").innerText = "Update";
        $("#btnView10").hide();
        $("#btnClear10").show();

        $("#idRRNODrop").addClass('hide');
        $("#ddlZone_meter_Details").prop('disabled', true);
        $("#ddlCircle_meter_Details").prop('disabled', true);
        $("#ddlDivision_meter_Details").prop('disabled', true);
        $("#ddlTypeConscm").prop('disabled', true);
        $("#ddlTypeConscm").val(rowData[9]).trigger('change');


        if (rowData[8] != "NCEP" && rowData[8] != "EHT") {
            $("#ddlSubIdcm").val(rowData[7]).trigger('change');
            $("#ddlSubIdcm").prop('disabled', true);

            bindDropdowns_New('Bind_ENTITY', '#ddlIfPointscm', {
                zone: $("#ddlZone_meter_Details").val(), circle: $("#ddlCircle_meter_Details").val(), division: $("#ddlDivision_meter_Details").val(), consumer: rowData[9]
            }, '-- Select Entity Name --', rowData[15])
                .then(() => {
                    $("#ddlIfPointscm").prop('disabled', true);

                    if (rowData[21] == "Check") {

                        $("#inlineRadioChkMeter").prop('disabled', true);

                        $("#CheckMeter").removeClass('hide');
                        $("#MainMeter").addClass('hide');

                        $("#ddlCtRationMeter").val(rowData[11]).trigger('change');
                        $("#ddlPtRatioMeter").val(rowData[13]).trigger('change');
                        $("#txtCheckMeterNum").val(rowData[17]);
                        $("#txtCheckMf").val(rowData[18]);
                        $("#ddlMeterMakeType").val(rowData[20]).trigger('change');
                        $("#txtRemakrsRep1").val(rowData[24]);
                        $("#txtMeterDateCom").val(rowData[23]);

                        if (rowData[22] == "Reverse") {
                            $("#checkckmeter1").prop('checked', true);
                        } else {
                            $("#checkckmeter1").prop('checked', false);
                        }

                        $("#txtMainMeterNum").val('')
                        $("#txtMfMeter").val('');

                        $("#updateRRNO").addClass('hide');
                        $("#txtRRNOEdit").val('');
                    }
                    else if (rowData[21] == "Main") {
                        $("#CheckMeter").addClass('hide');
                        $("#MainMeter").removeClass('hide');


                        $("#ddlCtRationMeter").val(rowData[11]).trigger('change');
                        $("#ddlPtRatioMeter").val(rowData[13]).trigger('change');
                        $("#txtMainMeterNum").val(rowData[17])
                        $("#txtMfMeter").val(rowData[18]);
                        $("#ddlMeterMakeType").val(rowData[20]).trigger('change');
                        $("#txtRemakrsRep1").val(rowData[24]);
                        $("#txtMeterDateCom").val(rowData[23]);


                        if (rowData[22] == "Reverse") {
                            $("#checMainmeter1").prop('checked', true);
                        } else {
                            $("#checMainmeter1").prop('checked', false);
                        }

                        $("#txtCheckMeterNum").val('');
                        $("#txtCheckMf").val('');
                    }


                }).then(() => {
                    $("#exitsDetail").addClass('hide');
                    document.querySelectorAll('#exitsDetail span').forEach(function (span) {
                        span.textContent = '';
                    });

                    $("#loaderShow").hide();

                });
        }
        else {
            $("#remarks").addClass('hide');

            $("#idRRNODrop").addClass('hide');
            $("#AnotherTwoOption").removeClass('hide');
            bindDropdowns_New('Bind_ENTITY', '#ddlIfPointscm', { zone: $("#ddlZone_meter_Details").val(), circle: $("#ddlCircle_meter_Details").val(), division: $("#ddlDivision_meter_Details").val(), consumer: rowData[9] }, '-- Select Entity Name --', rowData[15])
                .then(() => {
                    IFPointOnchange('ddlIfPointscm', 'edit');
                    $("#ddlIfPointscm").prop('disabled', true);


                    if (rowData[21] == "Check") {
                        $("#updateRRNO").addClass('hide');
                        $("#txtRRNOEdit").val('');

                        $("#inlineRadioChkMeter").prop('disabled', true);
                        $("#CheckMeter").removeClass('hide');
                        $("#MainMeter").addClass('hide');

                        $("#ddlCtRationMeter").val(rowData[11]).trigger('change');
                        $("#ddlPtRatioMeter").val(rowData[13]).trigger('change');
                        $("#txtCheckMeterNum").val(rowData[17]);
                        $("#txtCheckMf").val(rowData[18]);
                        $("#ddlMeterMakeType").val(rowData[20]).trigger('change');
                        $("#txtRemakrsRep1").val(rowData[24]);
                        $("#txtMeterDateCom").val(rowData[23]);

                        if (rowData[22] == "Reverse") {
                            $("#checkckmeter1").prop('checked', true);
                        } else {
                            $("#checkckmeter1").prop('checked', false);
                        }

                        $("#txtMainMeterNum").val('')
                        $("#txtMfMeter").val('');
                    }
                    else if (rowData[21] == "Main") {
                        $("#updateRRNO").removeClass('hide');

                        $("#txtRRNOEdit").val(rowData[16]);
                        $("#CheckMeter").addClass('hide');
                        $("#MainMeter").removeClass('hide');


                        $("#ddlCtRationMeter").val(rowData[11]).trigger('change');
                        $("#ddlPtRatioMeter").val(rowData[13]).trigger('change');
                        $("#txtMainMeterNum").val(rowData[17])
                        $("#txtMfMeter").val(rowData[18]);
                        $("#ddlMeterMakeType").val(rowData[20]).trigger('change');
                        $("#txtRemakrsRep1").val(rowData[24]);
                        $("#txtMeterDateCom").val(rowData[23]);


                        if (rowData[22] == "Reverse") {
                            $("#checMainmeter1").prop('checked', true);
                        } else {
                            $("#checMainmeter1").prop('checked', false);
                        }

                        $("#txtCheckMeterNum").val('');
                        $("#txtCheckMf").val('');
                    }
                }).then(() => {
                    $("#exitsDetail").addClass('hide');
                    document.querySelectorAll('#exitsDetail span').forEach(function (span) {
                        span.textContent = '';
                    });
                    $("#loaderShow").hide();

                });
        }

    }
    else {
        $("#loaderShow").hide();

    }
}
const bindDropdowns = (action, dropdownId, data, defaultLabel, id) => {
    return new Promise((resolve, reject) => {
        $.ajax({
            type: 'post',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: '/AddIFPointEntityDetails_Changed.aspx/' + action,
            data: JSON.stringify(data),
            async: true,
            success: function (response) {
                $(dropdownId).empty();
                if (response.d && response.d.length > 0) {
                    $(dropdownId).append($("<option value='0' selected='selected'>" + defaultLabel + "</option>"));
                    $.each(response.d, function (key, value) {
                        $(dropdownId).append($("<option value='" + value.id + "'>" + value.name + "</option>"));
                    });
                } else {
                    $(dropdownId).append($("<option value='0' selected='selected'>NO DATA</option>"));
                }
                $(dropdownId).trigger("chosen:updated");
                if (id) {
                    $(dropdownId).val(id);
                    if (dropdownId == '#ddlConsumer') {
                        OnchangeConsumer('', 'ddlConsumer');
                    }
                }
                resolve();
            },
            error: function (jqXHR, textStatus, errorThrown) {
                reject(errorThrown);
            }
        });
    });
}
const bindDropdowns_New = (action, dropdownId, data, defaultLabel, id) => {
    return new Promise((resolve, reject) => {
        $.ajax({
            type: 'post',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: '/BindMasterData.aspx/' + action,
            data: JSON.stringify(data),
            async: true,
            success: function (response) {
                $(dropdownId).empty();
                if (response.d && response.d.length > 0) {
                    $(dropdownId).append($("<option value='0' selected='selected'>" + defaultLabel + "</option>"));
                    $.each(response.d, function (key, value) {
                        $(dropdownId).append($("<option value='" + value.id + "'>" + value.name + "</option>"));
                    });
                } else {
                    $(dropdownId).append($("<option value='0' selected='selected'>NO DATA</option>"));
                }
                $(dropdownId).trigger("chosen:updated");
                if (id) {
                    $(dropdownId).val(id);
                    if (dropdownId == '#ddlConsumer') {
                        OnchangeConsumer('', 'ddlConsumer');
                    }
                }
                resolve();
            },
            error: function (jqXHR, textStatus, errorThrown) {
                reject(errorThrown);
            }
        });
    });
}
const deletFunction = (tr, tableID) => {
    //const rowData = Array.from(tr.children).slice(0, -1).map(td => td.textContent);

    const table = $(tableID).DataTable();
    const rowData = table.row(tr).data();
    test = rowData[2];
    Save_Update_delete_Data('', id = rowData[1], tableID);
}
const HandleNoData = (tableId, arrVisible) => {
    if ($.fn.DataTable.isDataTable(tableId)) {
        var table = $(tableId).DataTable();
        table.clear();
        table.destroy();
    }
    $(tableId).DataTable({
        paging: true,
        ordering: true,
        info: true,
        responsive: false,
        scrollX: true,
        scrollY: true,
        scrollCollapse: true,
        autoWidth: false,
        columnDefs: [
            {
                width: '100px', targets: 0,
                visible: false, target: arrVisible
            }
        ],
        fixedColumns: {
            leftColumns: 1
        }
    });
    $(tableId).show();
    $("#loaderShow").hide();
}
var target = '';
const validationAll = (content) => {
    debugger
    let isValid = true;
    let firstInvalidElement = null;

    const setValidation = (element, message) => {
        const parent = element.closest(".col-4");
        const spanTag = parent.querySelector(".validation");
        spanTag.textContent = message;
        spanTag.style.color = message ? "red" : "";


        const isDropdown = $(`#${element.id}`).attr('class').includes('default-select2');

        if (isDropdown) {
            target = parent.querySelector(".select2-selection");
        } else {
            target = element;
        }

        if (message) {
            target.classList.add("parsley-error");
            target.classList.remove("parsley-success");
            if (!firstInvalidElement) firstInvalidElement = element;
        } else {
            target.classList.remove("parsley-error");
            target.classList.add("parsley-success");
        }
    };

    const validateFields = (fields) => {
        fields.forEach(({ id, message, condition }) => {
            const element = document.getElementById(id);
            if (element && condition(element)) {
                isValid = false;
                setValidation(element, message);
            } else {
                setValidation(element, "");
            }
        });
    };

    const validationRules = {
        "first-tab": [
            { id: "txtConsumer", message: "Enter Type of Consumer", condition: (el) => el.value === "" },
            { id: "ddlGeneration", message: "Select Generation Type", condition: (el) => el.value === "" }
        ],
        "second-tab": [
            { id: "txtGeneration", message: "Enter Generation Name", condition: (el) => el.value === "" }
        ],
        "third-tab": [
            { id: "txtGenerationName", message: "Enter Generation Type", condition: (el) => el.value === "" }
        ],
        "fourth-tab": [
            { id: "ddlGName", message: "Select Generation Name", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlGType", message: "Select Generation Type", condition: (el) => el.value === "" || el.value === "0" },
            { id: "txtGStation", message: "Enter Generation Station", condition: (el) => el.value === "" }
        ],
        "fifth-tab": [
            { id: "txtUnitType", message: "Enter Unit Type", condition: (el) => el.value === "" }
        ],
        "sixth-tab": [
            { id: "ddlGenName", message: "Select Generation Name's", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlGenType", message: "Select Generation Type", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlGenStation", message: "Select Generation Station", condition: (el) => document.getElementById("stn").style.display !== 'none' && (el.value === "" || el.value === "0") },
            { id: "ddlType", message: "Select type", condition: (el) => el.value === "" || el.value === "0" },
            { id: "txtUnit", message: "Enter Unit", condition: (el) => el.value === "" },
            { id: "ddlVol", message: "Select Voltage Class", condition: (el) => el.value === "" || el.value === "0" }
        ],
        "seventh-tab": [
            { id: "txtEht", message: "Enter EHT Type", condition: (el) => el.value === "" }
        ],
        "eighth-tab": [
            { id: "ddlEscom", message: "Select Escom's", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlZone", message: "Select Zone", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlCircle", message: "Select Circle", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlDivision", message: "Select Division", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlConsumer", message: "Select Consumer", condition: (el) => el.value === "" || el.value === "0" },
            { id: "txtEntity", message: "Enter Entity", condition: (el) => el.value === "" },
            { id: "ddlVoltage", message: "Select Voltage", condition: (el) => el.value === "" || el.value === "0" },
            { id: "txtRemarks", message: "Enter Remarks", condition: (el) => el.value === "" },
            { id: "ddlGenerationType", message: "Select Generation Type", condition: (el) => !$("#Generation").hasClass("hide") && (el.value === "" || el.value === "0") },
            { id: 'txtCapcity', message: 'Enter Capacity', condition: (el) => !$("#Capacity").hasClass('hide') && el.value === "" },
            { id: 'ddlEHTType', message: 'Select EHT Type', condition: (el) => !$("#EHTType").hasClass('hide') && (el.value === "" || el.value === "0") }
        ],
        "ninth-tab": [
            { id: "ddlEscom", message: "Select Escom's", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlZone", message: "Select Zone", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlCircle", message: "Select Circle", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlDivision", message: "Select Division", condition: (el) => el.value === "" || el.value === "0" }
        ],
        "tenth-tab": [
            { id: "ddlGenerationName", message: "Select generation Name", condition: (el) => el.value === "" || el.value === "0" },
            { id: "ddlGeneType", message: "Select Generation Station", condition: (el) => !$("#idGenetype").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlGenerationStn', message: "Select generation Station", condition: (el) => !$("#GenStn").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlUnitType', message: 'Select Unit Type', condition: (el) => !$("#idType").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlUnits', message: 'Select Units', condition: (el) => !$("#idUnits").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlZoneGen', message: 'Select Zone', condition: (el) => !$("#idZone").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlCircleGen', message: 'Select Circle', condition: (el) => !$("#idCircle").hasClass("hide") && (el.value === "" || el.value === "0") },
            { id: 'ddlDivisionGen', message: 'Select Division', condition: (el) => !$("#idDiv").hasClass("hide") && (el.value === "" || el.value === "0") },
            { id: 'ddlStationGen', message: 'Select Station', condition: (el) => !$("#idStn").hasClass("hide") && (el.value === "" || el.value === "0") },
            { id: 'txtLineName', message: 'Enter Line Name', condition: (el) => !$("#idLineName").hasClass("hide") && el.value === "" },
            { id: 'txtLineCode', message: 'Enter Line Code', condition: (el) => !$("#idLineCode").hasClass("hide") && el.value === "" },
            { id: 'ddlVoltageGen', message: 'Select Voltage', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'txtMDate', message: 'Enter Meter Date of Commission', condition: (el) => el.value === '' },
            { id: 'txtCapacity', message: 'txtCapacity', condition: (el) => !$("#idCap").hasClass("hide") && el.value === "" },
            { id: 'txtMainMeter', message: 'Enter Main Meter(Slno)', condition: (el) => !$("#mainMeterDiv").hasClass("hide") && el.value === "" },
            { id: 'txtMf', message: 'Enter Main Meter MFn', condition: (el) => el.value === '' },
            { id: 'ddlMeterMake', message: 'Select Meter Make', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlCtRation', message: 'Select CT Ratio', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlPtRatio', message: 'Select PT Ratio', condition: (el) => el.value === '' || el.value === "0" },

        ],
        "view-table": [
            { id: 'ddlGenerationName', message: 'Select generation Name', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlGeneType', message: 'Select generation type', condition: (el) => !$("#idGenetype").hasClass("hide") && (el.value === "" || el.value === "0") },
            { id: 'ddlGenerationStn', message: 'Select generation Station', condition: (el) => !$("#GenStn").hasClass("hide") && (el.value === "" || el.value === "0") },
            { id: 'ddlUnitType', message: 'Select Unit Type', condition: (el) => !$("#idType").hasClass('hide') && (el.value === "" || el.value === "0") },

        ],
        "view-table1": [
            { id: 'ddlGenerationName', message: 'Select generation Name', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlZoneGen', message: 'Select Zone', condition: (el) => !$("#idZone").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlCircleGen', message: 'Select Circle', condition: (el) => !$("#idCircle").hasClass("hide") && (el.value === "" || el.value === "0") },
            { id: 'ddlDivisionGen', message: 'Select Division', condition: (el) => !$("#idDiv").hasClass("hide") && (el.value === "" || el.value === "0") },
            { id: 'ddlStationGen', message: 'Select Station', condition: (el) => !$("#idStn").hasClass("hide") && (el.value === "" || el.value === "0") },

        ],
        "Check-metertab": [
            { id: 'ddlZonechkmtr', message: 'Select Zone', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlCirclechkmetr', message: 'Select Circle', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlDivisionchkmtr', message: 'Select Division', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlconsumerchkmeter', message: 'Select Consumer', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlCirclechkmetr', message: 'Select Circle', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlSubStationchkmtr', message: 'Select Sub Station', condition: (el) => document.getElementById("ddlconsumerchkmeter").value == '3' && (el.value === "" || el.value === "0") },
            { id: 'ddlentitychkmtr', message: 'Select Entity', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlmaincheck', message: 'Select Main Meter', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'txtcheckmeter', message: 'Enter Check Meter', condition: (el) => el.value === '' },
            { id: 'txtmf', message: 'Enter Meter Constant', condition: (el) => el.value === '' },
            { id: 'ddlctratiochkmetr', message: 'Select CT Ratio', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'ddlptratiochkmetr', message: 'Select PT Ratio', condition: (el) => el.value === '' || el.value === "0" },
            { id: 'txtDatecomchkmetr', message: 'Choose Date of Commission', condition: (el) => el.value === '' },
            { id: 'txtremarkchkmeter', message: 'Enter Remarks', condition: (el) => el.value === '' }

        ],
        "validate_for_CT_tabs": [
            { id: 'txtCTRatio', message: 'Enter CT Ratio', condition: (el) => el.value === '' }
        ],
        "validate_for_PT_tabs": [
            { id: 'txtPTRatio', message: 'Enter PT Ratio', condition: (el) => el.value === "" }
        ],
        "validate_Type_of_meter_make_tabs": [
            { id: 'txtType_of_meter_make', message: 'Enter Type of Meter Make', condition: (el) => el.value === "" }
        ],
        "validateNew-1": [
            { id: 'ddlZone_meter_Details', message: 'Select Zone', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'ddlCircle_meter_Details', message: 'Select Circle', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'ddlDivision_meter_Details', message: 'Select Division', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'ddlTypeConscm', message: 'Select Consumer', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'ddlSubIdcm', message: 'Select Sub-Station', condition: (el) => !$("#divSubStation").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlIfPointscm', message: 'Select Enity/IFPoint', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'ddlRRNo', message: 'Select Number of RR Numbers', condition: (el) => !$("#idRRNODrop").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'txtRemarksRep', message: 'Enter Remarks', condition: (el) => !$("#remarks").hasClass('hide') && el.value === "" },
        ],
        "validate-MeterView": [
            { id: 'ddlZone_meter_Details', message: 'Select Zone', condition: (el) => el.value === "" || el.value == "0" },
            { id: 'ddlCircle_meter_Details', message: 'Select Circle', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'ddlDivision_meter_Details', message: 'Select Division', condition: (el) => el.value == "" || el.value === "0" }
        ],
        "METERMC-tab": [
            { id: 'ddlGenerationNameMC', message: 'Select generation Name', condition: (el) => !$("#idGeneNameMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlGeneTypeMC', message: 'Select generation Type', condition: (el) => !$("#idGenetypeMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlGenerationStnMC', message: 'Select generation Station', condition: (el) => !$("#GenStnMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlUnitTypeMC', message: 'Select Unit type', condition: (el) => !$("#idTypeMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlUnitsMC', message: 'Select Units', condition: (el) => !$("#idUnitsMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlZoneGenMC', message: 'Select Zone', condition: (el) => !$("#idZoneMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlCircleGenMC', message: 'Select Circle', condition: (el) => !$("#idCircleMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlDivisionGenMC', message: 'Select Division', condition: (el) => !$("#idDivMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlConsumerMC', message: 'Select Consumer Type', condition: (el) => !$("#idConMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlStationGenMC', message: 'Select Station', condition: (el) => !$("#idStnMC").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlIfPointsMC', message: 'Select Entity Name', condition: (el) => !$("#identity").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlmmcmMC', message: 'Select Main/Check Meter', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'txtfinalai', message: 'Enter Final AI', condition: (el) => el.value === "" },
            { id: 'txtfinalae', message: 'Enter Final AE', condition: (el) => el.value === "" },
            { id: 'txtMfMC', message: 'Enter Meter Constant', condition: (el) => el.value === "" },
            { id: 'ddlCtRationMC', message: 'Select CT Ratio', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'ddlPtRatioMC', message: 'Select PT Ratio', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'txtinitialai', message: 'Enter Initial AI', condition: (el) => el.value === "" },
            { id: 'txtinitialae', message: 'Enter Initial AE', condition: (el) => el.value === "" },
            { id: 'txtMDateMC', message: 'Enter Meter Date of Commission', condition: (el) => el.value === "" },
            { id: 'ddlblock', message: 'Select Block', condition: (el) => el.value === "" || el.value == "0" },
            { id: 'txtRemarksMC', message: 'Enter Remarks', condition: (el) => el.value === "" },

        ],
        "METERMCRP-tab": [
            { id: 'ddlGenerationNameMCRP', message: 'Select generation Name', condition: (el) => !$("#idGeneNameMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlGeneTypeMCRP', message: 'Select generation type', condition: (el) => !$("#idGenetypeMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlGenerationStnMCRP', message: 'Select generation Station', condition: (el) => !$("#GenStnMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlUnitTypeMCRP', message: 'Select Unit Type', condition: (el) => !$("#idTypeMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlUnitsMCRP', message: 'Select Unit', condition: (el) => !$("#idUnitsMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlZoneGenMCRP', message: 'Select Zone', condition: (el) => !$("#idZoneMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlCircleGenMCRP', message: 'Select Circle', condition: (el) => !$("#idCircleMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlDivisionGenMCRP', message: 'Select Division', condition: (el) => !$("#idDivMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlConsumerMCRP', message: 'Select Consumer Type', condition: (el) => !$("#idConMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlStationGenMCRP', message: 'Select Station', condition: (el) => !$("#idStnMCRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlIfPointsMCRP', message: 'Select Entity Name', condition: (el) => !$("#identityRP").hasClass('hide') && (el.value === "" || el.value === "0") },
            { id: 'ddlmmcmMCRP', message: 'Select Main/Check Meter', condition: (el) => (el.value === "" || el.value === "0") },
            { id: 'txtfinalaiRP', message: 'Enter Final AI', condition: (el) => el.value === "" },
            { id: 'txtfinalaeRP', message: 'Enter Final AE', condition: (el) => el.value === "" },
            { id: 'txtMDateMCRPexp', message: 'Select date of Meter Expiry', condition: (el) => el.value === "" },
            { id: 'txtRemarksMCRPexp', message: 'Enter Remarks', condition: (el) => el.value === "" },
            { id: 'ddlblockRPexp', message: 'Select Block', condition: (el) => el.value === "" || el.value == "0" },
            { id: 'txtmeternoRP', message: 'Enter Meter No', condition: (el) => el.value === "" },
            { id: 'txtMfMCRP', message: 'Enter Meter Constant', condition: (el) => el.value === "" },
            { id: 'ddlMeterMakeRP', message: 'Select Meter Make', condition: (el) => el.value === "" || el.value == "0" },
            { id: 'ddlCtRationMCRP', message: 'Select CT Ratio', condition: (el) => el.value === "" || el.value == "0" },
            { id: 'ddlPtRatioMCRP', message: 'Select PT Ratio', condition: (el) => el.value === "" || el.value == "0" },
            { id: 'txtinitialaiRP', message: 'Enter Initial AI', condition: (el) => el.value === "" },
            { id: 'txtinitialaeRP', message: 'Enter Initial AE', condition: (el) => el.value === "" },
            { id: 'txtMDateMCRP', message: 'Enter Meter Date of Commission', condition: (el) => el.value === "" },
            { id: 'ddlmeterfaultyRP', message: 'Select Meter Faulty Type', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'ddlblockRP', message: 'Select Block', condition: (el) => el.value === "" || el.value === "0" },
            { id: 'txtRemarksMCRP', message: 'Enter Remarks', condition: (el) => el.value === "" },

        ]
    };
    if (content == "validateNew-1") {

        if ($("#repeaterscells").hasClass('hide')) {

        }
        else {
            if (AllFields.length > 0) {
                for (var field of AllFields) {
                    if (!field.id.includes('ddl')) {
                        if (field.req) {
                            if (document.getElementById(field.id).value == "") {
                                isValid = false;
                                setValidation(document.getElementById(field.id), field.msg);
                            } else {
                                setValidation(document.getElementById(field.id), '');
                            }
                        }
                    } else {
                        if (field.req) {
                            if ((document.getElementById(field.id).value == "" || document.getElementById(field.id).value == "0")) {
                                isValid = false;
                                setValidation(document.getElementById(field.id), field.msg)
                            } else {
                                setValidation(document.getElementById(field.id), '')
                            }
                        } else {
                        }
                    }
                }
            }
        }

        if ($("#AnotherTwoOption").hasClass('hide')) {
        }
        else {
            if ($("#CheckMeter").hasClass('hide')) {
            } else {
            }
            if ($("#MainMeter").hasClass('hide')) {
            } else {
                if (document.getElementById("txtMainMeterNum").value == "") {
                    isValid = false;
                    setValidation(document.getElementById("txtMainMeterNum"), "Enter Main Meter Number");
                } else {
                    setValidation(document.getElementById("txtMainMeterNum"), '')
                }
                if (document.getElementById("txtMfMeter").value == "") {
                    isValid = false;
                    setValidation(document.getElementById('txtMfMeter'), 'Enter Main Meter MF');
                } else {
                    setValidation(document.getElementById('txtMfMeter'), '')
                }
            }

            if (document.getElementById("ddlCtRationMeter").value == "0" || document.getElementById("ddlCtRationMeter").value == "") {
                isValid = false;
                setValidation(document.getElementById('ddlCtRationMeter'), 'Select CT Ratio');
            } else {
                setValidation(document.getElementById('ddlCtRationMeter'), '')
            }

            if (document.getElementById("ddlPtRatioMeter").value == "" || document.getElementById("ddlPtRatioMeter").value == "0") {
                isValid = false;
                setValidation(document.getElementById('ddlPtRatioMeter'), 'Select PT Ratio');
            } else {
                setValidation(document.getElementById('ddlPtRatioMeter'), '')
            }

            if (document.getElementById("txtMeterDateCom").value == "") {
                isValid = false;
                setValidation(document.getElementById('txtMeterDateCom'), 'Choose Meter Date of Commission');
            } else {
                setValidation(document.getElementById('txtMeterDateCom'), '')
            }

            if (document.getElementById("ddlMeterMakeType").value == "" || document.getElementById("ddlMeterMakeType").value == "0") {
                isValid = false;
                setValidation(document.getElementById('ddlMeterMakeType'), 'Select Meter Make type');
            } else {
                setValidation(document.getElementById('ddlMeterMakeType'), '')
            }

            if (document.getElementById('txtRemakrsRep1').value == "") {
                isValid = false;
                setValidation(document.getElementById('txtRemakrsRep1'), 'Enter Remarks');
            } else {
                setValidation(document.getElementById('txtRemakrsRep1'), '');
            }
        }

    }


    if (validationRules[content]) {
        validateFields(validationRules[content]);
    }
    if (firstInvalidElement) {
        firstInvalidElement.focus();
    }
    return isValid;
};

const validateModal = (content, element_id) => {
    debugger;
    let firstInvalidElement = null;
    var isValid = true;
    const SetValidation_1 = (element, message) => {


        var spanTag = element.nextElementSibling;

        if (spanTag && spanTag.classList.contains("validation")) {

            spanTag.textContent = message;
            spanTag.style.color = message ? "red" : "";

            if (message) {

                element.classList.add("parsley-error");
                element.classList.remove("parsley-success");

                if (!firstInvalidElement) {
                    firstInvalidElement = element;
                }

            } else {
                element.classList.remove("parsley-error");
                element.classList.add("parsley-success");
            }
        }


    }
    if (content == "validate-Modal") {

        if (ChildMtrField.length > 0) {

            for (var element of ChildMtrField) {
                if (!element.field.includes('inlineRadiotMainImp') || !element.field.includes('inlineRadiotChkImp')) {
                    if (element.field.includes("ddl")) {
                        if (document.getElementById(element.field).value == "0" || document.getElementById(element.field).value == "") {
                            isValid = false
                            SetValidation_1(document.getElementById(element.field), element.msg);
                        } else {
                            SetValidation_1(document.getElementById(element.field), '')
                        }
                    } else {
                        if (document.getElementById(element.field).value == "") {
                            isValid = false
                            SetValidation_1(document.getElementById(element.field), element.msg);
                        } else {
                            SetValidation_1(document.getElementById(element.field), '')
                        }
                    }
                }

            }
        }
    }
    if (firstInvalidElement) {
        firstInvalidElement.focus();
    }

    return isValid;
}
const validatePhoneNumber = (phoneNumber) => {

    const phoneRegex = /^[+]?[^1-5][\d\s\-().]{9,14}$/;

    if (phoneRegex.test(phoneNumber.value)) {

    } else {
        SweetAlert("Enter Validate Contact Number", "warning", "btn btn-warning").then((value) => {
            if (value) {
                $(`#${phoneNumber.id}`).val('');
            }
        });
    }
}
const validateEmail = (email) => {

    const emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

    if (emailRegex.test(email.value)) {

    } else {
        SweetAlert("Enter Validate Email Id", "warning", "btn btn-warning").then((value) => {
            if (value) {
                $(`#${email.id}`).val('');
            }
        });
    }
}
const clearFields = (content) => {
    debugger;
    const mappings = {
        "btnClear": { table: "#tblConsumer", fields: ["#txtConsumer", "#ddlGeneration"], btnSave: "btnSave", btnView: "btnView", btnClear: "btnClear" },
        "btnClear2": { table: "#tblGtype", fields: ["#txtGeneration"], btnSave: "btnSave2", btnView: "btnView2", btnClear: "btnClear2" },
        "btnClear3": { table: "#tblGname", fields: ["#txtGenerationName"], btnSave: "btnSave3", btnView: "btnView3", btnClear: "btnClear3" },
        "btnClear4": { table: "#tblGenStation", fields: ["#txtGStation"], dropdowns: ["#ddlGType", "#ddlGName"], btnSave: "btnSave4", btnView: "btnView4", btnClear: "btnClear4" },
        "btnClear5": { table: "#tblUnitType", fields: ["#txtUnitType"], btnSave: "btnSave5", btnView: "btnView5", btnClear: "btnClear5" },
        "btnClear6": { table: "#tblUnits", fields: ["#txtUnit"], dropdowns: ["#ddlGenName", "#ddlGenStation", "#ddlGenType", "#ddlVol", "#ddlType"], btnSave: "btnSave6", btnView: "btnView6", btnClear: "btnClear6", extra: () => { $("#chk").prop("checked", false); UnitsCheck(); } },
        "btnClear7": { table: "#tblEHt", fields: ["#txtEht"], btnSave: "btnSave7", btnView: "btnView7", btnClear: "btnClear7" },
        "btnClear8": {
            table: "#tblEntity",
            fields: ["#txtEntity", "#txtDate", "#txtAddress", "#txtContact", "#txtEmail", "#txtRemarks", "#txtLongitudes", "#txtLatitude", "#txtCapcity"],
            dropdowns: ["#ddlEscom", "#ddlConsumer", "#ddlGenerationType", "#ddlVoltage", "#ddlEHTType"],
            btnSave: "btnSave8", btnView: "btnView8", btnClear: "btnClear8",
            extra: () => {
                $("#ddlZone,#ddlCircle,#ddlDivision,#ddlSubStation").empty().trigger('change');
                OnchangeConsumer('', 'ddlConsumer');
                BindStationDetails();
                $("#ss, #PPASelect").val([]).trigger('change');
                $("#ss")[0].sumo.unSelectAll();
                $("#PPASelect")[0].sumo.unSelectAll();
                document.querySelectorAll('#mBody span').forEach(span => span.textContent = '');
                $('#IF_modal').modal('hide');
            }
        },
        "btnClear9": {
            table: "#tblGenerator",
            fields: ["#txtMDate", "#txtMfCM", "#txtCapacity", "#txtAbtCM", "#txtMainMeter", "#txtMf", "#txtAbt", "#txtChkMeter", "#txtLineName", "#txtLineCode"],
            dropdowns: ["#ddlGenerationName", "#ddlVoltageGen", "#ddlMeterMake", "#ddlCtRation", "#ddlPtRatio", "#ddlMeterCheckCM", "#ddlZoneGen"],
            btnSave: "btnSave9", btnView: "btnView9", btnClear: "btnClear9",
            extra: () => {
                $("#ddlUnits, #ddlUnitType, #ddlGenerationStn, #ddlGeneType, #ddlGenerationName, #ddlVoltageGen").prop('disabled', false);
                document.querySelectorAll('#mBody1 span').forEach(span => span.textContent = '');
                $('#Generator_modal').modal('hide');
                $("#checkMeterDiv, #mainMeterDiv").removeClass('hide');
                $("#idTblGenerator, #idTblGenerator1, #loaderShow").hide();
                $("#inlineRadio1, #inlineRadio2").prop('checked', false);

            }
        },
        "btnClear_PT_Ratio": { table: "#tbl_PT_Ratio", fields: ["#txtPTRatio"], btnSave: "btnSave_PT_Ratio", btnView: "btnView_PT_Ratio", btnClear: "btnClear_PT_Ratio" },
        "btnClear_CT_Ratio": { table: "#tbl_CT_Ratio", fields: ["#txtCTRatio"], btnSave: "btnSave_CT_Ratio", btnView: "btnView_CT_Ratio", btnClear: "btnClear_CT_Ratio" },
        "btnClear_Type_of_meter_make": { table: "#tbl_Type_of_Meter_Make", fields: ["#txtType_of_meter_make"], btnSave: "btnSave_Type_of_meter_make", btnView: "btnView_Type_of_meter_make", btnClear: "btnClear_Type_of_meter_make" },
        "btnClear10": {
            table: "#tbl_Meter_details",
            fields: ["#txtMainMeterNum", "#txtMfMeter", "#txtCheckMeterNum", "#txtCheckMf", "#txtRemakrsRep1", "#txtMeterDateCom"],
            dropdowns: ["#ddlCtRationMeter", "#ddlPtRatioMeter", "#ddlMeterMakeType"],
            btnSave: "btnSave10", btnView: "btnView10", btnClear: "btnClear10",
            extra: () => {
                document.querySelectorAll('#mBody3 span').forEach(span => span.textContent = '');
                $('#MeterDetails_modal').modal('hide');
                $("#AnotherTwoOption, #divSubStation, #exitsDetail").addClass('hide');
                document.querySelectorAll('#exitsDetail span').forEach(span => span.textContent = '');
                $("#checMainmeter1, #checkckmeter1").prop('checked', false);
                $("#txtRemarksRep").val('');

                $("#idRRNODrop,#updateRRNO,#AnotherTwoOption,#div_meter_Details").addClass('hide');
                $("#ddlZone_meter_Details,#ddlIfPointscm,#ddlCircle_meter_Details,#ddlDivision_meter_Details,#ddlTypeConscm,#ddlSubIdcm").prop('disabled', false);

                $("#ddlTypeConscm").val('0').trigger('change');
                $("#txtRRNOEdit").val('');
                document.querySelectorAll('#mBody3 span').forEach(function (span) {
                    span.textContent = '';
                });
                $('#MeterDetails_modal').modal('hide');
                bindDropdowns_New('BindZoneGen', '#ddlZone_meter_Details', {}, '-- Select Zone --')
                    .then(() => {
                        $("#ddlCircle_meter_Details,#ddlDivision_meter_Details").empty();
                        $("#loaderShow").hide();
                    }).catch(error => {
                        console.error('Error in binding dropdowns:', error);
                    });

                $("#AnotherTwoOption,#divSubStation").addClass('hide');
                $("#ddlSubIdcm").empty();

                $("#exitsDetail").addClass('hide');
                document.querySelectorAll('#exitsDetail span').forEach(function (span) {
                    span.textContent = '';
                });
                $("#txtMainMeterNum,#txtMfMeter,#txtCheckMeterNum,#txtCheckMf,#txtRemakrsRep1,#txtMeterDateCom").val('');
                $("#ddlCtRationMeter,#ddlPtRatioMeter,#ddlMeterMakeType").val('0').trigg('change');
                var checkbox_1 = document.getElementById("checMainmeter1");

                checkbox_1.checked = false;

                var checkbox_2 = document.getElementById("checkckmeter1");
                checkbox_2.checked = false;

            }

        },
        //now
        "btnClearMC": {
            table: '',
            fields: ['#txtfinalai', '#txtfinalae', ' #txtMfMC', '#txtinitialai', '#txtinitialae', '#txtMDateMC', '#txtRemarksMC'],
            dropdowns: ['#ddlZoneGenMC', '#ddlConsumerMC', '#ddlCtRationMC', '#ddlPtRatioMC', '#ddlblock', '#ddlUnitTypeMC', '#ddlGenerationNameMC'],
            btnSave: 'btnSaveMC', btnView: '', btnClear: '',
            extra: () => {
                $("#ddlCircleGenMC,#ddlDivisionGenMC,#ddlIfPointsMC,#ddlmmcmMC,#ddlGeneTypeMC,#ddlGenerationStnMC,#ddlUnitsMC").empty();
                $('#MeterConstant').modal('hide');

                if ($("#idGeneNameMC").hasClass('hide')) {

                    $("#idZoneMC,#idCircleMC,#idDivMC,#idConMC,#idStnMC,#identity").removeClass('hide');
                    $("#idGeneNameMC,#idUnitsMC,#idTypeMC,#GenStnMC,#idGenetypeMC").addClass('hide');
                }
                else {
                    $("#idZoneMC,#idCircleMC,#idDivMC,#idConMC,#idStnMC,#identity").addClass('hide');
                    $("#idGeneNameMC,#idUnitsMC,#idTypeMC,#GenStnMC,#idGenetypeMC").removeClass('hide');
                }
            }
        },
        "btnclearchkmeter": {
            table: '', fields: ['#txtDatecomchkmetr', '#txtremarkchkmeter', '#txtmf', '#txtcheckmeter'],
            dropdowns: ['#ddlZonechkmtr', '#ddlctratiochkmetr', '#ddlptratiochkmetr', '#', '#', '#', '#', '#', '#', '#',],
            btnSave: 'btnSavechkmeter',
            btnView: '',
            btnClear: '',
            extra: () => {
                bindDropdowns_New('BindZonechkmtr', '#ddlZonechkmtr', {}, '-- Select Zone --')
                    .then(() => bindDropdowns_New('BindConsumer', '#ddlconsumerchkmeter', {}, '-- Select Consumer --'))
                    .then(() => bindDropdowns_New('BindCtRatio', '#ddlctratiochkmetr', {}, '-- Select CT Ratio --'))
                    .then(() => bindDropdowns_New('BindPtRation', '#ddlptratiochkmetr', {}, '-- Select PT Ratio --'))

                $("#ddlCirclechkmetr,#ddlDivisionchkmtr,#ddlSubStationchkmtr,#ddlentitychkmtr,#ddlmaincheck").empty();
                $('#Checkmeter_modal').modal('hide');

                $('#checkckmeter').prop('checked', false);
            }

        },
        "btnClearMCRP": {
            table: '', fields: ['#txtfinalaiRP', '#txtfinalaeRP', '#txtMfMCRP', '#txtinitialaiRP', '#txtinitialaeRP', '#txtMDateMCRP', '#txtMDateMCRPexp', '#txtRemarksMCRP', '#txtRemarksMCRPexp', '#txtmeterfaultyRP', '#txtmeternoRP'],
            dropdowns: ['#ddlZoneGenMCRP', '#ddlConsumerMCRP', '#ddlCtRationMCRP', '#ddlPtRatioMCRP', '#ddlblockRP', '#ddlblockRPexp', '#ddlUnitTypeMCRP', '#ddlGenerationNameMCRP', '#ddlmeterfaultyRP', '#ddlMeterMakeRP'],
            btnSave: 'btnSaveMCRP',
            btnView: '',
            btnClear: '',
            extra: () => {
                $("#ddlCircleGenMCRP,#ddlDivisionGenMCRP,#ddlIfPointsMCRP,#ddlmmcmMCRP,#ddlGeneTypeMCRP,#ddlGenerationStnMCRP,#ddlUnitsMCRP").empty();
                $('#MeterConstantRP').modal('hide');

                if ($("#idGeneNameMCRP").hasClass('hide')) {

                    $("#idZoneMCRP,#idCircleMCRP,#idDivMCRP,#idConMCRP,#idStnMCRP,#identityRP").removeClass('hide');
                    $("#idGeneNameMCRP,#idUnitsMCRP,#idTypeMCRP,#GenStnMCRP,#idGenetypeMCRP").addClass('hide');
                }
                else {
                    $("#idZoneMCRP,#idCircleMCRP,#idDivMCRP,#idConMCRP,#idStnMCRP,#identityRP").addClass('hide');
                    $("#idGeneNameMCRP,#idUnitsMCRP,#idTypeMCRP,#GenStnMCRP,#idGenetypeMCRP").removeClass('hide');
                }
            }
        },
        "btnClear11": {
            btnSave: '',
            extra: () => {
                document.querySelectorAll('#mBody4 span').forEach(function (span) {
                    span.textContent = '';
                });
                $('#MeterDetails_Config_modal').modal('hide');
            }
        }
    };

    if (mappings[content]) {
        const { table, fields, dropdowns, btnSave, btnView, btnClear, extra } = mappings[content];
        clearRowColors(table);
        fields?.forEach(field => $(field).val(''));
        dropdowns?.forEach(dropdown => $(dropdown).val('0').trigger('change'));
        btnSave && document.getElementById(btnSave).innerText == 'Save';
        btnView && $(`#${btnView}`).show();
        btnClear && $(`#${btnClear}`).hide();
        extra?.();

        $("#loaderShow").hide();
    }
}

const SweetAlert = (Usertitle, Usericon, UserclassName) => {
    return swal({ title: Usertitle, icon: Usericon, buttons: { confirm: { text: 'OK', value: true, visible: true, className: UserclassName, closeModal: true } } });
}
const SweetAlertCustom = (UserTitle, UserText, UserIcon, UserClassName) => {
    return swal({ title: UserTitle, text: UserText, icon: UserIcon, buttons: { cancel: { text: 'Cancel', value: null, visible: true, className: 'btn btn-default', closeModal: true, }, confirm: { text: 'OK', value: true, visible: true, className: UserClassName, closeModal: true } } });
}
//some other code

const onChangeChildRRNO = (element) => {
    debugger;
    var rrnoSet = new Set();

    $('.rrnoValid').each(function () {
        var value = $(this).val();

        if (value !== "") {
            if (rrnoSet.has(value)) {
                SweetAlert('RRNo Number Cannot be Same', 'warning', 'btn btn-warning').then(() => {
                    $(this).val('');
                });
            } else {
                rrnoSet.add(value);
            }
        }
    });
}
const ActiveModal = (event, active) => {
    event.preventDefault();
    switch (active) {
        case 'consumer':
            $("#Consumer_modal").modal('show');
            $("#ExtraDiv").removeClass('hide');
            break;
        case 'gen': $("#GenerationName_modal").modal('show');
            break;
        case 'genType': $("#GenerationType_modal").modal('show');
            break;
        case 'genStn': $("#GenerationStn_Modal").modal('show');
            break;
        case 'unit': $("#Unit_Modal").modal('show');
            break;
        case 'Eht': $("#Eht_Modal").modal('show');
            break;
        case 'ct': $("#CTRation_Modal").modal('show');
            break;
        case 'pt': $("#PTRation_Modal").modal('show');
            break;
        case 'mtrMake': $("#MtrMake_Modal").modal('show');
            break;
        case 'unitAux': $("#UnitAux_Modal").modal('show');
            break;
        default:
    }
}

//<%----meterconstant--%>

$(document).ready(function () {

    $("#idGeneNameMC,#idUnitsMC,#idTypeMC,#GenStnMC,#idGenetypeMC").addClass('hide');
    $("#idZoneMC,#idCircleMC,#idDivMC,#idConMC,#idStnMC,#identityMtr").removeClass('hide');
    bindDropdowns_New('BindGNames', '#ddlGenerationNameMC', {}, '-- Select Generation Name --')
        .then(() => bindDropdowns_New('BindUnitType', '#ddlUnitTypeMC', {}, '-- Select Unit Type --'))
        .then(() => bindDropdowns_New('BindZoneGen', '#ddlZoneGenMC', {}, '-- Select Zone --'))
        .then(() => bindDropdowns_New('BindConsumer', '#ddlConsumerMC', {}, '-- Select Consumer Type --'))
        .then(() => bindDropdowns_New('BindCtRatio', '#ddlCtRationMC', {}, '-- Select CT Ration --'))
        .then(() => bindDropdowns_New('BindPtRation', "#ddlPtRatioMC", {}, '-- Select PT Ration --'))
        .then(() => bindDropdowns('BindBlock', "#ddlblock", {}, '-- Select Block --'))
        .catch(error => {
        });
    resetSaveButtons();
    function resetSaveButtons() {
        const buttonIds = [
            "btnSaveMC"
        ];

        buttonIds.forEach(id => {
            document.getElementById(id).innerText = "Save";
        });
    }
    $("#btnSaveMC").click(function () {

        if (validationAll('METERMC-tab')) {
            AssingModalDetails('#MeterConstant');
            $('#MeterConstant').modal('show');
        }
    });
});

function onChnageGenerationNameMC() {
    var GeneType = $("#ddlGenerationNameMC").val();
    if (GeneType != '0') {
        bindDropdowns_New('BindGenType', '#ddlGeneTypeMC', {}, '-- Select Generation Type --');
    } else {
        $("#ddlGeneType,#ddlGenerationStnMC").empty();
    }

    if (GeneType == '4') {
        $("#idZoneMC,#idCircleMC,#idDivMC,#idConMC,#idStnMC,#identityMtr").removeClass('hide');
        $("#idUnitsMC,#idTypeMC,#GenStnMC,#idGenetypeMC").addClass('hide');
        $("#idImpMC").addClass('hide');
    } else {
        $("#idZoneMC,#idCircleMC,#idDivMC,#idConMC,#idStnMC,#identityMtr").addClass('hide');
        $("#idUnitsMC,#idTypeMC,#GenStnMC,#idGenetypeMC").removeClass('hide');
        $("#idImpMC").removeClass('hide');

    }
}
function onChangeGenerationTypeMC() {
    var GeneType = $("#ddlGeneTypeMC").val();
    var GenVal = $("#ddlGenerationNameMC").val();
    if (GeneType != '0' && GenVal != '0') {
        bindDropdowns_New('BindStationDrop', '#ddlGenerationStnMC', { GenName: $("#ddlGenerationNameMC").val(), GenType: GeneType }, '-- Select Station  --')
    } else {
        $("#ddlGenerationStnMC").empty();
    }
}
function onChangeGenstaMC() {

    bindDropdowns_New('BindUnitType', '#ddlUnitTypeMC', {}, '-- Select Unit Type --')

}
function onChangeUnitMC() {
    var unitType = $("#ddlUnitTypeMC").val();
    var stn = $("#ddlGenerationStnMC").val();
    var genType = $("#ddlGeneTypeMC").val();
    var genName = $("#ddlGenerationNameMC").val();

    if (unitType == '1') {
        $("#idCapMC").removeClass('hide');
    } else {
        $("#idCapMC").addClass('hide');
    }

    if (stn != '0' && genType != '0' && genName != '0') {
        bindDropdowns_New('BindUnits', '#ddlUnitsMC', { genName: genName, genType: genType, stn: stn, unitType: unitType }, '-- Select Units --');
    } else {

    }
}
function onChangeEntityMC(content) {
    var val = $(`#${content}`).val()
    if (content == 'ddlZoneGenMC') {
        if (val != '0') {
            bindDropdowns_New('BindCircle', '#ddlCircleGenMC', { zone: $("#ddlZoneGenMC").val() }, '-- Select Circle --');
        }
        else {
            $("#ddlCircleGenMC,#ddlDivisionGenMC,#ddlStationGenMC").empty();
        }
    } else if (content == 'ddlCircleGenMC') {
        if (val != '0') {
            bindDropdowns_New('BindDivision', '#ddlDivisionGenMC', { circle: $("#ddlCircleGenMC").val() }, '-- Select Division --');
        }
        else {
            $("#ddlDivisionGenMC,#ddlStationGenMC").empty();
        }
    } else if (content == 'ddlDivisionGenMC') {
        if (val != '0') {
            bindDropdowns_New('BindStation', '#ddlStationGenMC', { division: $("#ddlDivisionGenMC").val() }, '-- Select Sub-Station --');
        }
        else {
            $("#ddlStationGenMC").empty();
        }
    }
}
function onChangeinkpcl() {
    $("#idZoneMC,#idCircleMC,#idDivMC,#idConMC,#idStnMC,#identityMtr").addClass('hide');
    $("#idGeneNameMC,#idUnitsMC,#idTypeMC,#GenStnMC,#idGenetypeMC").removeClass('hide');
    $("#idImpMC").removeClass('hide');
    $("#ddlmmcmMC").empty();
}
function onChangeinifpoint() {
    $("#idZoneMC,#idCircleMC,#idDivMC,#idConMC,#idStnMC,#identityMtr").removeClass('hide');
    $("#idGeneNameMC,#idUnitsMC,#idTypeMC,#GenStnMC,#idGenetypeMC").addClass('hide');
    $("#idImpMC").addClass('hide');
    $("#ddlmmcmMC").empty();
}


function Binding_IP_POINT_Entity() {

    var consumers = $("#ddlConsumerMC").val();
    var substationss = $("#ddlStationGenMC").val()



    if (consumers == '3') {
        $('#idStnMC').removeClass('hide');
        $('#ddlIfPointsMC').empty();

        if (substationss == '0' || substationss == null || substationss == '') {

            return;
        }

        bindDropdowns('Bind_IF_POINT', '#ddlIfPointsMC', {
            substation: substationss, division: $("#ddlDivisionGenMC").val(),
            consumer: consumers
        }, '-- Select IF POINT Name --');
    }
    else {
        $('#ddlIfPointsMC').empty();
        $('#idStnMC').addClass('hide');

        $("#ddlStationGenMC").val(0);

        bindDropdowns_New('Bind_ENTITY', '#ddlIfPointsMC', {
            zone: $("#ddlZoneGenMC").val(), circle: $("#ddlCircleGenMC").val(), division: $("#ddlDivisionGenMC").val(),
            consumer: consumers
        }, '-- Select Entity Name --');

    }

}
function Binding_MainCheckMeter() {

    var consumers = $("#ddlConsumerMC").val();
    var substationss = $("#ddlStationGenMC").val()
    var entityid = $("#ddlIfPointsMC").val()
    if (consumers == '3') {
        bindDropdowns('Bind_Meter', '#ddlmmcmMC', {
            substation: substationss, entityid: entityid,
            consumer: consumers
        }, '-- Select Main/Check Meter --');
    }
    else {
        bindDropdowns('Bind_Meter', '#ddlmmcmMC', {
            substation: '0', entityid: entityid,
            consumer: consumers
        }, '-- Select Main/Check Meter --');
    }

}
function Binding_kpclMainCheckMeter() {
    var genname = $("#ddlGenerationNameMC").val();
    var gentype = $("#ddlGeneTypeMC").val()
    var gensta = $("#ddlGenerationStnMC").val()
    var genunittype = $("#ddlUnitTypeMC").val()
    var genunit = $("#ddlUnitsMC").val()
    bindDropdowns('Bind_KPCLMeter', '#ddlmmcmMC', {
        genname: genname, gentype: gentype,
        gensta: gensta, genunittype: genunittype, genunit: genunit
    }, '-- Select Main/Check Meter --');
}


//replacementmeter

$(document).ready(function () {

    $("#idGeneNameMCRP,#idUnitsMCRP,#idTypeMCRP,#GenStnMCRP,#idGenetypeMCRP").addClass('hide');
    $("#idZoneMCRP,#idCircleMCRP,#idDivMCRP,#idConMCRP,#idStnMCRP,#identityRP").removeClass('hide');
    bindDropdowns_New('BindGNames', '#ddlGenerationNameMCRP', {}, '-- Select Generation Name --')
        .then(() => bindDropdowns_New('BindUnitType', '#ddlUnitTypeMCRP', {}, '-- Select Unit Type --'))
        .then(() => bindDropdowns_New('BindZoneGen', '#ddlZoneGenMCRP', {}, '-- Select Zone --'))
        .then(() => bindDropdowns_New('BindConsumer', '#ddlConsumerMCRP', {}, '-- Select Consumer Type --'))
        .then(() => bindDropdowns_New('BindCtRatio', '#ddlCtRationMCRP', {}, '-- Select CT Ration --'))
        .then(() => bindDropdowns_New('BindPtRation', "#ddlPtRatioMCRP", {}, '-- Select PT Ration --'))
        .then(() => bindDropdowns('BindBlock', "#ddlblockRP", {}, '-- Select Block --'))
        .then(() => bindDropdowns('BindBlock', "#ddlblockRPexp", {}, '-- Select Block --'))
        .then(() => bindDropdowns_New('BindMeterMake', "#ddlMeterMakeRP", {}, '-- Select Meter Make --'))
        .then(() => bindDropdowns('BindMeterFaulty', "#ddlmeterfaultyRP", {}, '-- Select Meter Faulty Type --'))
        .catch(error => {
        });
    resetSaveButtons();
    function resetSaveButtons() {
        const buttonIds = [
            "btnSaveMCRP"
        ];

        buttonIds.forEach(id => {
            document.getElementById(id).innerText = "Save";
        });
    }
    $("#btnSaveMCRP").click(function () {

        if (validationAll('METERMCRP-tab')) {
            AssingModalDetails('#MeterConstantRP');
            $('#MeterConstantRP').modal('show');
        }
    });
    $("#btnSave_meterfaulty").click(function () {
        var meterfaulty = $("#id_meterfaulty").val();
        if (meterfaulty == "") {
            SweetAlert('Select Meter Faulty Type...!', 'error', 'btn btn-danger')
            return;
        }
        $.ajax({
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            url: '/AddIFPointEntityDetails_Changed.aspx/MeterFaulty',
            data: JSON.stringify({ meterfaulty: meterfaulty }),
            async: true,
            success: function (response) {
                if (response.d == 'Success') {
                    SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                        if (value) {
                            bindDropdowns('BindMeterFaulty', "#ddlmeterfaultyRP", {}, '-- Select Meter Faulty Type --');
                            $("#meterfaultyRP").hide();
                        }
                    });
                }
                else {
                    SweetAlert('Data Already Exist...!', 'error', 'btn btn-danger').then((value) => {
                        if (value) {
                            $("#id_meterfaulty").val() = "";
                        }
                    });
                }
            },
            error: function (xhr, status, error) {
                console.error('Error saving data:', error);
            }
        });
    });
});

function onChnageGenerationNameMCRP() {
    var GeneType = $("#ddlGenerationNameMCRP").val();
    if (GeneType != '0') {
        bindDropdowns_New('BindGenType', '#ddlGeneTypeMCRP', {}, '-- Select Generation Type --');
    } else {
        $("#ddlGeneTypeRP,#ddlGenerationStnMCRP").empty();
    }

    if (GeneType == '4') {
        $("#idZoneMCRP,#idCircleMCRP,#idDivMCRP,#idConMCRP,#idStnMCRP,#identityRP").removeClass('hide');
        $("#idUnitsMCRP,#idTypeMCRP,#GenStnMCRP,#idGenetypeMCRP").addClass('hide');
        $("#idImpMCRP").addClass('hide');
    } else {
        $("#idZoneMCRP,#idCircleMCRP,#idDivMCRP,#idConMCRP,#idStnMCRP,#identityRP").addClass('hide');
        $("#idUnitsMCRP,#idTypeMCRP,#GenStnMCRP,#idGenetypeMCRP").removeClass('hide');
        $("#idImpMCRP").removeClass('hide');

    }
}
function onChangeGenerationTypeMCRP() {
    var GeneType = $("#ddlGeneTypeMCRP").val();
    var GenVal = $("#ddlGenerationNameMCRP").val();
    if (GeneType != '0' && GenVal != '0') {
        bindDropdowns_New('BindStationDrop', '#ddlGenerationStnMCRP', { GenName: $("#ddlGenerationNameMCRP").val(), GenType: GeneType }, '-- Select Station  --')
    } else {
        $("#ddlGenerationStnMCRP").empty();
    }
}
function onChangeGenstaMCRP() {

    bindDropdowns_New('BindUnitType', '#ddlUnitTypeMCRP', {}, '-- Select Unit Type --')

}
function onChangeUnitMCRP() {
    var unitType = $("#ddlUnitTypeMCRP").val();
    var stn = $("#ddlGenerationStnMCRP").val();
    var genType = $("#ddlGeneTypeMCRP").val();
    var genName = $("#ddlGenerationNameMCRP").val();

    if (unitType == '1') {
        $("#idCapMCRP").removeClass('hide');
    } else {
        $("#idCapMCRP").addClass('hide');
    }

    if (stn != '0' && genType != '0' && genName != '0') {
        bindDropdowns_New('BindUnits', '#ddlUnitsMCRP', { genName: genName, genType: genType, stn: stn, unitType: unitType }, '-- Select Units --');
    } else {

    }
}
function onChangeEntityMCRP(content) {

    var val = $(`#${content}`).val()
    if (content == 'ddlZoneGenMCRP') {
        if (val != '0') {
            bindDropdowns_New('BindCircle', '#ddlCircleGenMCRP', { zone: $("#ddlZoneGenMCRP").val() }, '-- Select Circle --');

        }
        else {
            $("#ddlCircleGenMCRP,#ddlDivisionGenMCRP,#ddlStationGenMCRP").empty();
        }
    } else if (content == 'ddlCircleGenMCRP') {
        if (val != '0') {
            bindDropdowns_New('BindDivision', '#ddlDivisionGenMCRP', { circle: $("#ddlCircleGenMCRP").val() }, '-- Select Division --');

        }
        else {
            $("#ddlDivisionGenMCRP,#ddlStationGenMCRP").empty();
        }
    } else if (content == 'ddlDivisionGenMCRP') {
        if (val != '0') {
            bindDropdowns_New('BindStation', '#ddlStationGenMCRP', { division: $("#ddlDivisionGenMCRP").val() }, '-- Select Sub-Station --');

        }
        else {
            $("#ddlStationGenMCRP").empty();
        }
    }


}
function onChangeinkpclRP() {
    $("#idZoneMCRP,#idCircleMCRP,#idDivMCRP,#idConMCRP,#idStnMCRP,#identityRP").addClass('hide');
    $("#idGeneNameMCRP,#idUnitsMCRP,#idTypeMCRP,#GenStnMCRP,#idGenetypeMCRP").removeClass('hide');
    $("#idImpMCRP").removeClass('hide');
    $("#ddlmmcmMCRP").empty();
}
function onChangeinifpointRP() {
    $("#idZoneMCRP,#idCircleMCRP,#idDivMCRP,#idConMCRP,#idStnMCRP,#identityRP").removeClass('hide');
    $("#idGeneNameMCRP,#idUnitsMCRP,#idTypeMCRP,#GenStnMCRP,#idGenetypeMCRP").addClass('hide');
    $("#idImpMCRP").addClass('hide');
    $("#ddlmmcmMCRP").empty();
}


function Binding_IP_POINT_EntityRP() {

    var consumers = $("#ddlConsumerMCRP").val();
    var substationss = $("#ddlStationGenMCRP").val()



    if (consumers == '3') {
        $('#idStnMCRP').removeClass('hide');
        $('#ddlIfPointsMCRP').empty();

        if (substationss == '0' || substationss == null || substationss == '') {


            //SweetAlert("Please Select Sub_Station...!", "warning", "btn btn-warning").then((value) => {

            //});
            return;
        }

        bindDropdowns('Bind_IF_POINT', '#ddlIfPointsMCRP', {
            substation: substationss, division: $("#ddlDivisionGenMCRP").val(),
            consumer: consumers
        }, '-- Select IF POINT Name --');
    }
    else {
        $('#ddlIfPointsMCRP').empty();
        $('#idStnMCRP').addClass('hide');

        $("#ddlStationGenMCRP").val(0);

        bindDropdowns_New('Bind_ENTITY', '#ddlIfPointsMCRP', {
            zone: $("#ddlZoneGenMCRP").val(), circle: $("#ddlCircleGenMCRP").val(), division: $("#ddlDivisionGenMCRP").val(),
            consumer: consumers
        }, '-- Select Entity Name --');

    }

}
function Binding_MainCheckMeterRP() {

    var consumers = $("#ddlConsumerMCRP").val();
    var substationss = $("#ddlStationGenMCRP").val()
    var entityid = $("#ddlIfPointsMCRP").val()
    if (consumers == '3') {
        bindDropdowns('Bind_Meter', '#ddlmmcmMCRP', {
            substation: substationss, entityid: entityid,
            consumer: consumers
        }, '-- Select Main/Check Meter --');
    }
    else {
        bindDropdowns('Bind_Meter', '#ddlmmcmMCRP', {
            substation: '0', entityid: entityid,
            consumer: consumers
        }, '-- Select Main/Check Meter --');
    }


}
function Binding_kpclMainCheckMeterRP() {
    var genname = $("#ddlGenerationNameMCRP").val();
    var gentype = $("#ddlGeneTypeMCRP").val()
    var gensta = $("#ddlGenerationStnMCRP").val()
    var genunittype = $("#ddlUnitTypeMCRP").val()
    var genunit = $("#ddlUnitsMCRP").val()
    bindDropdowns('Bind_KPCLMeter', '#ddlmmcmMCRP', {
        genname: genname, gentype: gentype,
        gensta: gensta, genunittype: genunittype, genunit: genunit
    }, '-- Select Main/Check Meter --');
}
function ADDMeterFaulty() {
    $("#meterfaultyRP").show();
    $('html, body').animate({
        scrollTop: 800
    }, '1');
}
function ADDMeterFaultyClose() {
    $("#meterfaultyRP").hide();
}
function CheckMainMeterRP() {
    let MainMeter = $("#txtmeternoRP").val().trim();

    $.ajax({
        type: 'POST',
        dataType: 'json',
        contentType: 'application/json;charset=utf-8',
        url: '/AddIFPointEntityDetails_Changed.aspx/CheckMainMeterRP',
        data: JSON.stringify({ MainMeter: MainMeter }),
        async: true,
        success: function (response) {
            if (response.d != null) {
                if (response.d.length != 0) {
                    if (response.d == 'exits') {
                        SweetAlert("This Meter Number Already Exists", "warning", "btn btn-warning").then((value) => {
                            if (value) {
                                $("#txtmeternoRP").val('');
                            }
                        });
                    }
                }
                else {

                }
            }
            else {

            }
        },
    });
}
