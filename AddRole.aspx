<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="AddRole.aspx.cs" Inherits="AddRole" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="form-content">
        <div class="panel panel-inverse" data-sortable-id="ui-icons-1">
            <div class="panel-heading">
                <h4 class="panel-title">Add Roles<b class="badge d-inline-flex align-items-center p-0 ms-1">
                    <i class="fa fa-circle fa-fw fs-6px text-teal me-1"></i>
                    <i class="fa fa-circle fa-fw fs-6px text-warning me-1"></i>
                    <i class="fa fa-circle fa-fw fs-6px text-danger"></i>
                </b></h4>
                <div class="panel-heading-btn">
                    <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                    <a href="#" id="rel" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                    <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                    <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                </div>
            </div>
            <div class="alert alert-info rounded-0 mb-0">
                <div id="loaderShow" class="app-loader" style="display: none">
                    <span class="spinner"></span>
                </div>
                <fieldset>
                    <div class="row">
                        <div class="col-3">
                            <label class="form-label">Role Name</label>
                            <input id="txtName" class="form-control remove-validation" placeholder="Enter Role Name" />
                            <span class="validation"></span>

                        </div>
                        <div class="col-3">
                            <label class="form-label">Full Name</label>
                            <input id="txtFullName" class="form-control remove-validation" placeholder="Enter Full Name" />
                            <span class="validation"></span>

                        </div>
                        <div class="col-3">
                            <label class="form-label">Role Order</label>
                            <input id="txtOrder" class="form-control remove-validation" placeholder="Enter Role Order" onkeypress="return isNumberKey(event)" />
                            <span class="validation"></span>

                        </div>
                        <div class="col-3">
                            <label class="form-label">Comment</label>
                            <input id="txtCmt" class="form-control remove-validation" placeholder="Enter Comment" />
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-3" id="Status">
                            <label class="form-label">Active Status</label>
                            <div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" id="inlineRadio1" name="rdoStatus" value="Active">
                                    <label class="form-check-label" for="inlineRadio1">Active</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" id="inlineRadio2" name="rdoStatus" value="In-Active">
                                    <label class="form-check-label" for="inlineRadio1">In-Active</label>
                                </div>
                            </div>
                            <span class="validation"></span>
                        </div>
                    </div>
                    <div class="text-end mb-3">
                        <button id="btnSave" class="btn btn-primary" type="button" value="Save"></button>
                        <button id="btnClear" class="btn btn-danger" type="button">Clear</button>
                        <button id="btnView" class="btn btn-secondary" type="button">View</button>
                    </div>
                </fieldset>
            </div>
            <div class="panel-body text-dark">
                <div class="modal fade" id="modal-dialog" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-xl">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add / Modify Menu Access </h4>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody">
                            </div>
                            <div class="modal-footer">
                                <button id="btnSave-modal" class="btn btn-primary" onclick="SaveModal(document.getElementById('mBody'));" type="button">Save</button>
                                <a href="javascript:;" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            </div>
                        </div>
                    </div>
                </div>

                <table id="tblRole" width="100%" class="table table-striped table-bordered align-middle text-nowrap hide">
                    <thead>
                        <tr>
                            <th class="table-active">Actions</th>
                            <th class="table-active">Role ID</th>
                            <th class="table-active">Role Name</th>
                            <th class="table-active">Role Full Name</th>
                            <th class="table-active">Order</th>
                            <th class="table-active">Status</th>
                            <th class="table-active">Comment</th>
                            <th class="table-active">Added By</th>
                            <th class="table-active">Added On</th>
                        </tr>
                    </thead>
                    <tbody id="tblBody">
                    </tbody>
                </table>
            </div>

        </div>
    </div>
    <script>

        var mid;
        var roleId;
        $(document).ready(function () {
            $('.panel-body').css('display', 'none');
            //var pathName = window.location.pathname; // Get the path, e.g., "/home.aspx"
            //var FormUrl = pathName.substring(pathName.lastIndexOf('/') + 1); // Extract "home.aspx"
            //// Example: Store the active menu URL in sessionStorage
            //sessionStorage.setItem("activeMenuUrl", FormUrl); // Replace with your logic
            //sessionStorage.setItem("activeMenuId", "Add_Role");
            $("#btnClear,#tblRole").hide();
            BindAssignData();
            document.getElementById("btnSave").innerText = "Save";

            $("#rel").on('click', function () {
                location.href = location.href;
            });
            $("#btnSave").click(function () {
                if (validateForm()) {
                    Save_Update_Delete_Data();
                }
            });

            $("#btnClear").click(function () {
                $("#loaderShow").show();
                clearFields();
                document.getElementById("btnSave").innerText = "Save";
                $("#btnClear").hide();
            });
            $("#btnView").click(function () {
                BindData();
            });
            $(".remove-validation").on('input change', function () {


                this.classList.remove("parsley-error");
                this.classList.add("parsley-success");


                const errorMessageElement = this.nextElementSibling;
                if (errorMessageElement && errorMessageElement.classList.contains('validation')) {
                    errorMessageElement.innerText = '';
                }
            });
            $("input[name='rdoStatus']").on('change', function () {

                const parentDiv = document.getElementById("Status");
                if (parentDiv) {

                    parentDiv.classList.remove("parsley-error");
                    parentDiv.classList.add("parsley-success");

                    const errorMessageElement = parentDiv.querySelector('.validation');
                    if (errorMessageElement) {
                        errorMessageElement.innerText = '';
                        parentDiv.nextElementSibling.innerHTML = '';

                    }
                }
            });
        });


        function SaveModal(modalBodyElement) {
            debugger;
            var menuData = [];
            var checkFullAceess = document.getElementById('fullAccess');

            if (!checkFullAceess.checked || checkFullAceess.indeterminate) {
                $(modalBodyElement).find('.panel').each(function () {
                    var mainCheckbox = $(this).find('.form-check-input');
                    var sectionId = mainCheckbox.attr('id');
                    var sectionName = $(this).find('label').first().text();

                    var MainMenu = document.getElementById(sectionId);
                    if (MainMenu.checked || MainMenu.indeterminate) {

                        var sectionEntry = {
                            sectionId: sectionId,
                            sectionName: sectionName,
                            subCheckboxes: []
                        };
                        $(this).find('.option').each(function () {
                            var submenu = $(this);
                            if (submenu.is(':checked') || submenu.get(0).indeterminate) {
                                var submenuVal = submenu.val();

                                var childCheckboxes = [];

                                submenu.closest('li').find('.subOption').each(function () {
                                    var childSubmenu = $(this);
                                    if (childSubmenu.is(':checked')) {
                                        var childSubmenuId = childSubmenu.val();
                                        childCheckboxes.push(childSubmenuId);
                                    }
                                });

                                sectionEntry.subCheckboxes.push({
                                    submenuVal: submenuVal,
                                    childCheckboxes: childCheckboxes
                                });
                            }
                        });
                        menuData.push(sectionEntry);
                    }
                });
            }

            else {
                menuData = ["fullAccess"];
            }


            if (Object.keys(menuData).length > 0) {
                $.ajax({
                    type: 'POST',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddRole.aspx/SaveModal',
                    data: JSON.stringify({ jsonData: JSON.stringify(menuData), roleId: roleId }),
                    async: true,
                    success: function (response) {
                        if (response.d == "saved") {
                            SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary');
                        } else {
                            SweetAlert('Something Went Wrong...!', 'error', 'btn btn-danger');
                        }
                    },
                    Error: function (xhr, status, error) {
                        console.error('Error saving data:', error);
                    },
                });
            }
            else {
                SweetAlert('Please Select Menu or Submenu...!', 'warning', 'btn btn-warning');
            }

        }

        function checkMain(mainCheckbox) {
            debugger;
            const panel = mainCheckbox.closest('.panel');
            const childCheckboxes = panel.querySelectorAll('.option, .subOption');


            childCheckboxes.forEach(checkbox => {
                checkbox.checked = mainCheckbox.checked;
                checkbox.indeterminate = false;
            });

            const fullAccess = document.getElementById("mBody");

            const allChecked11 = fullAccess.querySelectorAll("input[type='checkbox']:checked:not(#fullAccess)");


            const allcheck = fullAccess.querySelectorAll("input[type='checkbox']:not(#fullAccess)");

            if (allChecked11.length == allcheck.length) {
                var checkbox = document.getElementById("fullAccess");
                checkbox.indeterminate = false;
                checkbox.checked = true;
            } else if (allChecked11.length > 0) {
                var checkbox = document.getElementById("fullAccess");
                checkbox.indeterminate = true;
            }
            else {
                var checkbox = document.getElementById("fullAccess");
                checkbox.checked = true;
            }

            if (allChecked11.length == 0) {
                var chk = document.getElementById("fullAccess");
                chk.indeterminate = false;
                chk.checked = false;
            }
        }

        function submenuClick(submenuCheckbox) {
            debugger;

            const parentPanel = submenuCheckbox.closest('.panel');
            const nestedCheckboxes = submenuCheckbox.closest('li').querySelectorAll('.subOption');

            nestedCheckboxes.forEach(nestedCheckbox => {
                nestedCheckbox.checked = submenuCheckbox.checked;
                nestedCheckbox.indeterminate = false;
            });



            updateParentState(parentPanel);
        }

        function Nested(nestedCheckbox) {

            const parentLi = nestedCheckbox.closest('li');
            const submenuCheckbox = parentLi.querySelector('.option');

            var parentCheckbox = $(nestedCheckbox).closest(".maniul").find("input[type='checkbox']").closest(".option");
            var id = parentCheckbox.val();
            var childCheckbox = $(nestedCheckbox).closest(".maniul").find("input[type='checkbox'].subOption:checked");
            var childCheckbox_len = $(nestedCheckbox).closest(".maniul").find("input[type='checkbox'].subOption");
            var mainMenu = $(nestedCheckbox).closest(".panel").find(".panel-heading input[type='checkbox']");

            const parentPanel = nestedCheckbox.closest('.panel');
            updateParentState(parentPanel);
        }

        function updateParentState(panel) {
            debugger;

            const mainCheckbox = panel.querySelector('.panel-heading input[type="checkbox"]');

            const submenuCheckboxes = panel.querySelectorAll('.option');


            submenuCheckboxes.forEach(submenu => {

                const parentLi = submenu.closest('li');


                const nestedCheckboxesInSubmenu = parentLi.querySelectorAll('.subOption');

                if (nestedCheckboxesInSubmenu.length > 0) {

                    const allNestedChecked = Array.from(nestedCheckboxesInSubmenu).every(cb => cb.checked);


                    const someNestedChecked = Array.from(nestedCheckboxesInSubmenu).some(cb => cb.checked);


                    submenu.checked = allNestedChecked;
                    submenu.indeterminate = !allNestedChecked && someNestedChecked;
                } else {

                    submenu.indeterminate = false;
                }
            });


            const allNestedCheckboxes = panel.querySelectorAll('.subOption');


            const allChecked = Array.from([...submenuCheckboxes]).every(cb => cb.checked) &&
                Array.from(allNestedCheckboxes).every(cb => cb.checked);


            const someChecked = Array.from([...submenuCheckboxes]).some(cb => cb.checked) ||
                Array.from(allNestedCheckboxes).some(cb => cb.checked);


            mainCheckbox.checked = allChecked;
            mainCheckbox.indeterminate = !allChecked && someChecked;


            const fullAccess = document.getElementById("mBody");

            const allChecked11 = fullAccess.querySelectorAll("input[type='checkbox']:checked:not(#fullAccess)");


            const allcheck = fullAccess.querySelectorAll("input[type='checkbox']:not(#fullAccess)");

            if (allChecked11.length == allcheck.length) {
                var checkbox = document.getElementById("fullAccess");
                checkbox.indeterminate = false;
                checkbox.checked = true;
            } else if (allChecked11.length > 0) {
                var checkbox = document.getElementById("fullAccess");
                checkbox.indeterminate = true;
            } else if (allChecked11.length == 0) {
                var checkbox = document.getElementById("fullAccess");
                checkbox.indeterminate = false;
                checkbox.checked = false;
            }
            else {
                var checkbox = document.getElementById("fullAccess");
                checkbox.checked = true;
            }
        }


        function BindAssignData() {

            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddRole.aspx/BindAssignData',
                data: JSON.stringify({}),
                async: true,
                success: function (response) {
                    const modalBody = document.getElementById('mBody');
                    modalBody.innerHTML = response.d;
                },
            });
        }
        function BindData() {
            $("#loaderShow").show();
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddRole.aspx/BindData',
                data: JSON.stringify({}),
                async: true,
                success: function (response) {
                    if (response.d.length != 0) {
                        $('.panel-body').css('display', 'block');
                        $("#tblRole").removeClass('hide');
                        addRowsToTable(response.d);

                    } else {
                        if ($.fn.DataTable.isDataTable('#tblRole')) {
                            var table = $('#tblRole').DataTable();
                            table.clear();
                            table.destroy();
                        }
                        $("#tblRole").show();

                        $('#tblRole').DataTable({
                            paging: true,
                            ordering: true,
                            info: true,
                            responsive: false,
                            scrollX: true,
                            scrollY: true,
                            scrollCollapse: true,
                            autoWidth: false,
                            columnDefs: [
                                { width: '100px', targets: 0 }
                            ],
                            fixedColumns: {
                                leftColumns: 1
                            }
                        });
                        $("#loaderShow").hide();

                    }
                },
            });
        }
        function addRowsToTable(data) {
            if ($.fn.DataTable.isDataTable('#tblRole')) {
                var table = $('#tblRole').DataTable();
                table.clear();
                table.destroy();
            }

            const tbodyTable = document.getElementById('tblBody');
            tbodyTable.innerHTML = '';
            data.forEach(row => {
                const tr_tr = document.createElement('tr');

                const tdActions = document.createElement('td');


                const AssignButton = document.createElement('button');
                AssignButton.classList.add('btn', 'btn-primary');
                AssignButton.style.marginRight = '3px';
                AssignButton.type = 'button';
                AssignButton.innerHTML = '<i class="bi bi-pencil-square"></i> Assign';
                AssignButton.onclick = () => AssignFunction(tr_tr);


                const editButton = document.createElement('button');
                editButton.classList.add('btn', 'btn-primary');
                editButton.style.marginRight = '3px';
                editButton.type = 'button';
                editButton.innerHTML = '<i class="bi bi-pencil-square"></i> Edit';
                editButton.onclick = () => editFunction(tr_tr);


                const deleteButton = document.createElement('button');
                deleteButton.classList.add('btn', 'btn-danger');
                deleteButton.type = 'button';
                deleteButton.innerHTML = '<i class="bi bi-trash3-fill"></i> Delete';
                deleteButton.onclick = () => deletFunction(tr_tr);


                tdActions.appendChild(AssignButton);
                tdActions.appendChild(editButton);
                tdActions.appendChild(deleteButton);
                tr_tr.appendChild(tdActions);


                row.forEach((cell, index) => {
                    const td_td = document.createElement('td');
                    td_td.textContent = cell;


                    if (index === 0) {
                        td_td.classList.add('dt-type-numeric', 'dtr-control', 'sorting_1');
                        td_td.setAttribute('tabindex', '0');
                    }

                    tr_tr.appendChild(td_td);
                });

                tbodyTable.appendChild(tr_tr);
            });

            $("#tblRole").show();
            $('#tblRole').DataTable({
                paging: true,
                ordering: true,
                info: true,
                responsive: false,
                scrollX: true,
                scrollY: true,
                scrollCollapse: true,
                autoWidth: false,
                columnDefs: [
                    { width: '100px', targets: 0 }
                ],
                fixedColumns: {
                    leftColumns: 1
                }
            });

            $("#loaderShow").hide();
        }
        function AssignFunction(tr) {
            var rowData = Array.from(tr.children).slice(0, -1).map(td => td.textContent);
            roleId = rowData[1];
            btnAssign(roleId);

        }
        function btnAssign(roleId) {

            const modalBody = document.getElementById('mBody');
            const checkboxes = modalBody.querySelectorAll('input[type="checkbox"]');
            checkboxes.forEach(checkbox => {
                checkbox.checked = false;
                checkbox.indeterminate = false;
            });


            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddRole.aspx/btnAssign',
                data: JSON.stringify({ roleId: roleId }),
                async: true,
                success: function (response) {

                    var data = response.d;
                    if (data.length !== 0 && response.d[0][8] != null) {
                        const full = response.d[0][8];
                        if (full == "fullAccess") {

                            const modalBody = document.getElementById('mBody');
                            const checkboxes = modalBody.querySelectorAll('input[type="checkbox"]');
                            checkboxes.forEach(checkbox => { checkbox.checked = true; });

                            updateParentState(modalBody);
                        }
                        else {
                            const modalBody = document.getElementById('mBody');


                            const mainMenus = full.split('},{').map(item => item.replace(/[{}]/g, ''));

                            mainMenus.forEach(mainMenuData => {
                                const match = mainMenuData.match(/^(\d+)\[(.+)]$/);
                                if (!match) {

                                    const standaloneMatch = mainMenuData.match(/^(\d+)$/);
                                    if (standaloneMatch) {
                                        const mainMenuId = standaloneMatch[1];
                                        const mainCheckbox = modalBody.querySelector(`[id='${mainMenuId}']`);
                                        if (mainCheckbox) mainCheckbox.checked = true;


                                    }
                                    return;
                                }

                                const mainMenuId = match[1];
                                const subMenuData = match[2];

                                const mainCheckbox = modalBody.querySelector(`[id='${mainMenuId}']`);
                                if (mainCheckbox) {
                                    mainCheckbox.checked = true;

                                    const panel = mainCheckbox.closest('.panel');

                                    if (panel && subMenuData) {

                                        const subMenus = subMenuData.includes('],')
                                            ? subMenuData.split('],').map(item => item.replace(/[\[\]]/g, ''))
                                            : [subMenuData.replace(/[\[\]]/g, '')];

                                        subMenus.forEach(subMenuEntry => {
                                            const [subMenuId, childMenuData] = subMenuEntry.split(':');
                                            const submenuCheckbox = panel.querySelector(`.option[value="${subMenuId}"]`);

                                            if (submenuCheckbox) {
                                                submenuCheckbox.checked = true;
                                                if (childMenuData) {

                                                    const childIds = childMenuData.split(',');
                                                    childIds.forEach(childId => {
                                                        const childCheckbox = submenuCheckbox
                                                            .closest('li')
                                                            .querySelector(`.subOption[value="${childId}"]`);
                                                        if (childCheckbox) {
                                                            childCheckbox.checked = true;
                                                        }
                                                    });
                                                }


                                                updateParentState(panel);
                                            }
                                        });
                                    }
                                    updateParentState(panel);
                                }
                            });
                        }

                    }

                    else {
                        BindAssignData();
                    }
                    $('#modal-dialog').modal('show');
                },
            });
        }
        function editFunction(tr) {

            $("#loaderShow").show();

            const rowData = Array.from(tr.children).slice(0, -1).map(td => td.textContent);

            mid = rowData[1];
            $("#txtName").val(rowData[2]);
            $("#txtFullName").val(rowData[3]);
            $("#txtOrder").val(rowData[4]);
            $("#txtCmt").val(rowData[6]);
            var status = (rowData[5]);

            if (status === "In-Active") {

                $("#inlineRadio1").prop("checked", false);
                $("#inlineRadio2").prop("checked", true);
            } else if (status === "Active") {

                $("#inlineRadio1").prop("checked", true);
                $("#inlineRadio2").prop("checked", false);
            } else {

                $("#inlineRadio1, #inlineRadio2").prop("checked", true);
            }
            document.getElementById("btnSave").innerText = "Update";

            $("#btnClear").show();
            $("#btnView").hide();

            $("#loaderShow").hide();

        }
        function deletFunction(tr) {

            $("#loaderShow").show();

            var rowData = Array.from(tr.children).slice(0, -1).map(td => td.textContent);

            Save_Update_Delete_Data(rowData[1]);
        }
        function Save_Update_Delete_Data(DeleteRoleID) {
            $("#loaderShow").show();
            if (DeleteRoleID) {
                SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                    if (value) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddRole.aspx/DeleteData',
                            data: JSON.stringify({ DeleteRoleID: DeleteRoleID }),
                            async: true,
                            success: function (response) {

                                if (response.d == 'delete') {
                                    SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields();
                                            BindData();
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

            } else {
                var fields = [{ Name: $("#txtName").val(), fullName: $("#txtFullName").val(), Order: $("#txtOrder").val(), cmt: $("#txtCmt").val(), MenuStatus: $('input[name="rdoStatus"]:checked').val() }];
                var BtnType = document.getElementById("btnSave").innerText;

                if (BtnType == "Update") {

                    SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                        if (value) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddRole.aspx/SaveData',
                                data: JSON.stringify({ fields: fields, BtnType: BtnType, mid: mid }),
                                async: true,
                                success: function (response) {

                                    if (response.d == 'Update') {
                                        SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                            if (value) {
                                                clearFields();
                                                BindData();
                                            }
                                        });
                                        document.getElementById("btnSave").innerText = "Save";

                                    }
                                    else if (response.d == 'exits') {
                                        SweetAlert('Data Already Exist For That Role Name...!', 'warning', 'btn btn-warning').then((value) => {
                                            if (value) {
                                                $("#loaderShow").hide();
                                            }
                                        });
                                    }
                                    else {
                                        SweetAlert('SomeThing Went Wrong...!', 'error', 'btn btn-danger').then((value) => {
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
                else if (BtnType == "Save") {
                    try {
                        mid = '';

                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddRole.aspx/SaveData',
                            data: JSON.stringify({ fields: fields, BtnType: BtnType, mid: mid }),
                            async: true,
                            success: function (response) {

                                if (response.d == 'save') {
                                    SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields();
                                            BindData();
                                        }
                                    });

                                }
                                else if (response.d == 'exits') {

                                    SweetAlert('Data Already Exist For That Role Name...!', 'warning', 'btn btn-warning').then((value) => {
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

                    } catch (error) {
                        $("#loaderShow").hide();
                    }
                }
            }

        }

        function validateForm() {

            let isValid = true;
            let firstInvalidElement = null;

            const textFileds = [
                document.getElementById("txtName"),
                document.getElementById("txtFullName"),
                document.getElementById("txtOrder"),
                document.getElementById("txtCmt"),
                document.getElementById("Status"),
            ];

            function setValidationMessage(element, message) {
                let validationSpan = element.nextElementSibling;
                if (!validationSpan || validationSpan.className !== "validation") {
                    validationSpan = document.createElement("span");
                    validationSpan.className = "validation";
                    element.parentNode.appendChild(validationSpan);
                }
                validationSpan.textContent = message;
                validationSpan.style.color = message ? "red" : "";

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

            textFileds.forEach(function (element) {
                let message = "";

                if (element.id === "txtName" && element.value.trim() === "") {
                    message = "Role Name is required.";
                } else if (element.id === "txtFullName" && element.value.trim() === "") {
                    message = "Full Name is required.";
                } else if (element.id === "txtOrder" && (element.value.trim() === "" || isNaN(element.value))) {
                    message = "Enter a valid Role Order.";
                }
                else if (element.id === "Status" && !document.querySelector('input[name="rdoStatus"]:checked')) {
                    message = "Status is required.";
                    if (!firstInvalidElement) {
                        firstInvalidElement = document.querySelector('input[name="rdoStatus"]');
                    }
                }

                if (message) {
                    isValid = false;
                }

                setValidationMessage(element, message);
            });


            if (!isValid && firstInvalidElement) {
                firstInvalidElement.focus();
            }

            return isValid;
        }


        function clearFields() {
            $("#txtCmt,#txtOrder,#txtFullName,#txtName").val('');
            $('input[name="rdoStatus"]').prop('checked', false);
            $("#btnView").show();
            $("#loaderShow,#btnClear").hide();
        }


        function FullAccessHandler(body) {
            debugger
            const modalBody = document.getElementById('mBody');
            const checkboxes = modalBody.querySelectorAll('input[type="checkbox"]');

            if (body.checked) {
                checkboxes.forEach(checkbox => {
                    checkbox.checked = true;
                    checkbox.indeterminate = false;
                });
            } else {
                checkboxes.forEach(checkbox => {
                    checkbox.checked = false;
                    checkbox.indeterminate = false;

                });
                // body.checked = false;
            }

            //updateParentState(modalBody);

        }
        function SweetAlert(Usertitle, Usericon, UserclassName) {
            return swal({ title: Usertitle, icon: Usericon, buttons: { confirm: { text: 'OK', value: true, visible: true, className: UserclassName, closeModal: true } } });
        }
        function SweetAlertCustom(UserTitle, UserText, UserIcon, UserClassName) {
            return swal({ title: UserTitle, text: UserText, icon: UserIcon, buttons: { cancel: { text: 'Cancel', value: null, visible: true, className: 'btn btn-default', closeModal: true, }, confirm: { text: 'OK', value: true, visible: true, className: UserClassName, closeModal: true } } });
        }
    </script>
</asp:Content>

