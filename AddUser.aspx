<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="AddUser.aspx.cs" Inherits="AddUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content">
        <div class="panel panel-inverse">
            <div class="panel-heading">
                <h4 class="panel-title">Add User<b class="badge d-inline-flex align-items-center p-0 ms-1">
                    <i class="fa fa-circle fa-fw fs-6px text-teal me-1"></i>
                    <i class="fa fa-circle fa-fw fs-6px text-warning me-1"></i>
                    <i class="fa fa-circle fa-fw fs-6px text-danger"></i>
                </b></h4>
                <div class="panel-heading-btn">
                    <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                    <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                    <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                    <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                </div>
            </div>
            <div class="alert alert-info rounded-0 mb-0">
                <div id="loaderShow" class="app-loader" style="display: none">
                    <span class="spinner"></span>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="txtfname" class="form-label">User Name</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="icon-user"></i></span>
                            <input type="text" id="txtUname" class="form-control" placeholder="User Name" autocomplete="off">
                        </div>
                        <span id="lblreqname" class="text-danger"></span>
                    </div>
                    <div class="col-md-6">
                        <label for="txtfirmname" class="form-label">Designation Name</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-chat-square"></i></span>
                            <input type="text" id="txtdname" class="form-control" placeholder="Designation Name" autocomplete="off">
                        </div>
                        <span id="lblreqfirmname" class="text-danger"></span>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="txtphone" class="form-label">Phone Number</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-phone"></i></span>
                            <input type="tel" id="txtphone" class="form-control" placeholder="Phone Number" maxlength="10" autocomplete="off"
                                onkeydown="return (/^[0-9]*$/.test(event.key) || event.keyCode === 8 || event.keyCode === 9);">
                        </div>
                        <span id="lblreqphone" class="text-danger"></span>
                    </div>
                    <div class="col-md-6">
                        <label for="txtmail" class="form-label">Email</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-envelope-open"></i></span>
                            <input type="email" id="txtmail" class="form-control" placeholder="Email" autocomplete="off">
                        </div>
                        <span id="lblreqmail" class="text-danger"></span>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="txtpassword" class="form-label">Password</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-file-lock"></i></span>
                            <input type="password" id="txtpassword" class="form-control" placeholder="Password"
                                onmouseover="this.type='text'" onmouseout="this.type='password'">
                        </div>
                        <span id="lblreqpass" class="text-danger"></span>
                        <span id="lblstrogpass" class="text-danger"></span>
                    </div>
                    <div class="col-md-6">
                        <label for="txtconfmpass" class="form-label">Confirm Password</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-file-lock"></i></span>
                            <input type="password" id="txtconfmpass" class="form-control" placeholder="Confirm Password"
                                onmouseover="this.type='text'" onmouseout="this.type='password'">
                        </div>
                        <span id="lblreqconfmpass" class="text-danger"></span>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="txtaddress" class="form-label">Address</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person-video2"></i></span>
                            <input type="text" id="txtaddress" class="form-control" placeholder="Address" autocomplete="off">
                        </div>
                        <span id="lblreqadd" class="text-danger"></span>
                    </div>
                    <div class="col-md-6">
                        <label for="ddllogin" class="form-label">Login From</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person-video2"></i></span>
                            <select id="ddllogin" class="form-select">
                                <option value="0">-- Select Login-- </option>
                                <option value="1">Officer</option>
                                <option value="2">Ipp</option>
                            </select>
                        </div>
                        <span id="lblloginfrom" class="text-danger"></span>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="ddluser" class="form-label">User From</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person-video2"></i></span>
                            <select id="ddluser" class="form-select">

                                <option value="0">-- Select User-- </option>
                                <option value="1">Zones</option>
                                <option value="2">Circles</option>
                                <option value="3">Divisions</option>
                                <option value="4">Escoms</option>
                                <option value="5">Generator Stations</option>
                            </select>
                        </div>
                        <span id="lbluserfrom" class="text-danger"></span>
                    </div>
                    <div class="col-md-6">
                        <label for="ddlmasteruser" class="form-label">Master User</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-id-badge"></i></span>
                            <select id="ddlmasteruser" class="form-select"></select>
                        </div>
                        <span id="lbl_master_roles" class="text-danger"></span>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="ddlrole" class="form-label">Role</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-id-badge"></i></span>
                            <select id="ddlrole" class="form-select"></select>
                        </div>
                        <span id="lblroles" class="text-danger"></span>
                    </div>
                    <div class="col-md-6">
                        <label for="txtimage" class="form-label">Upload Profile Image</label>
                        <div class="input-group">
                            <span class="btn btn-primary fileinput-button me-1">
                                <i class="fa fa-fw fa-plus"></i>
                                <span>Add Profile Image...</span>
                                <input type="file" name="files[]" multiple class="hide" onchange="handleFileSelection(event)">
                            </span>
                        </div>
                        <span id="lblimage" class="text-danger"></span>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="txtremark" class="form-label">Remarks</label>
                        <textarea id="txtremark" class="form-control" placeholder="Remarks" rows="3"></textarea>
                        <span id="lblreqremark" class="text-danger"></span>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Status</label>
                        <div class="input-group">
                            <div class="form-check form-check-inline" id="btnradio2">
                                <input class="form-check-input rdStatus" type="radio" name="inlineRadioOptions" id="btnradio" value="ACTIVE" />
                                <label class="form-check-label" for="inlineRadio2">Active</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input rdStatus" type="radio" name="inlineRadioOptions" id="btnradio1" value="INACTIVE" />
                                <label class="form-check-label" for="inlineRadio2">InActive</label>
                            </div>
                        </div>

                        <span id="lblreqradio" class="text-danger"></span>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-8">
                        <div class="table-responsive">
                            <table class="table table-panel text-nowrap mb-0">
                                <thead>
                                    <tr>
                                        <th width="10%">PROFILE PREVIEW</th>
                                        <th>FILE INFO</th>
                                    </tr>
                                </thead>
                                <tbody class="files">
                                    <tr data-id="empty">
                                        <td colspan="2" class="text-center text-gray-500 py-30px">
                                            <div class="mb-10px"><i class="fa fa-file fa-3x"></i></div>
                                            <div class="fw-bold">No file selected</div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="text-end mb-3">
                        <button id="btnSave" class="btn btn-primary" type="button">Save</button>
                        <button id="btnClear" class="btn btn-danger" type="button">Clear</button>
                        <button id="btnView" class="btn btn-secondary" type="button">View</button>
                    </div>
                </div>
            </div>

            <div class="panel-body">
                <div class="hide" id="bindata">
                    <table id="tbldata" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">Actions</th>
                                <th class="table-active">User Id</th>
                                <th class="table-active">User Name</th>
                                <th class="table-active">Designation</th>
                                <th class="table-active">Password</th>
                                <th class="table-active">Mobile Number</th>
                                <th class="table-active">Email-Id</th>
                                <th class="table-active">Role-Id</th>
                                <th class="table-active">Login-From</th>
                                <th class="table-active">User-From</th>
                                <th class="table-active">Master-User</th>
                                <th class="table-active">ImageName</th>
                                <th class="table-active">Profile-Path</th>
                                <th class="table-active">Remarks</th>
                                <th class="table-active">Status</th>
                                <th class="table-active">Addedby</th>
                                <th class="table-active">Addedon</th>
                                <th class="table-active">extra</th>
                            </tr>
                        </thead>
                        <tbody id="tblBody">
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script>
        var imagename;
        var base64Image;
        $(document).ready(function () {
            $('.panel-body').css('display', 'none');

            $("#ddluser").on('change', function () {
                userdetails();
            });
            $("#tbldata").hide();
            document.querySelector('.fileinput-button').addEventListener('click', function () {
                this.querySelector('input[type="file"]').click();
            });
            $("#btnSave").on('click', function () {
                save();
            });
            $("#btnView").on('click', function () {
                BindData();
            });
            RoleBind();
        });
        function userdetails() {
            var id = $("#ddluser").val();
            $.ajax({
                type: 'post',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddUser.aspx/getdetails',
                data: JSON.stringify({ id: id }),
                async: true,
                success: function (data, textStatus, jqXHR) {
                    $('#ddlmasteruser').empty();
                    $('#ddlmasteruser').append($("<option>", { value: 0, selected: true, text: "--Select Users--" }));

                    if (data.d != "") {
                        $.each(data.d, function (key, value) {
                            $('#ddlmasteruser').append($("<option>", { value: value.id, text: value.name }));
                        });
                        $('#ddlmasteruser').trigger("chosen:updated");
                    }


                }
            });
        }

        function RoleBind() {
            $.ajax({
                type: 'post',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddUser.aspx/getroles',
                data: JSON.stringify({}),
                async: true,
                success: function (data, textStatus, jqXHR) {
                    $('#ddlrole').empty();
                    $('#ddlrole').append($("<option>", { value: 0, selected: true, text: "--Select Role--" }));

                    if (data.d != "") {
                        $.each(data.d, function (key, value) {
                            $('#ddlrole').append($("<option>", { value: value.id, text: value.name }));
                        });
                        $('#ddlrole').trigger("chosen:updated");
                    }

                }
            });
        }
        function handleFileSelection(event) {
            const files = event.target.files;
            const tableBody = document.querySelector('.files');
            tableBody.innerHTML = '';
            if (files.length > 0) {
                Array.from(files).forEach((file, index) => {
                    const row = document.createElement('tr');
                    row.setAttribute('data-id', `file-${index}`);
                    const previewCell = document.createElement('td');
                    if (file.type.startsWith('image/')) {
                        const img = document.createElement('img');
                        img.src = URL.createObjectURL(file);
                        img.alt = file.name;
                        img.style.width = '100px';
                        img.style.height = '100px';
                        img.style.objectFit = 'contain';
                        previewCell.appendChild(img);
                        const reader = new FileReader();
                        reader.onloadend = function () {
                            base64Image = reader.result;
                        };
                        reader.readAsDataURL(file);
                    } else {
                        const icon = document.createElement('i');
                        icon.className = 'fa fa-file fa-2x';
                        previewCell.appendChild(icon);
                    }
                    imagename = file.name;
                    const infoCell = document.createElement('td');
                    infoCell.innerHTML = `
            <div><strong>Name:</strong> ${file.name}</div>
            <div><strong>Size:</strong> ${(file.size / 1024).toFixed(2)} KB</div>
        `;
                    const cancelCell = document.createElement('td');
                    const cancelButton = document.createElement('button');
                    cancelButton.className = 'btn btn-default cancel w-100px pe-20px d-block';
                    cancelButton.innerHTML = `
            <i class="fa fa-trash fa-fw text-muted"></i>
            <span>Cancel</span>
        `;
                    cancelButton.addEventListener('click', function () {
                        tableBody.removeChild(row);
                        if (file.type.startsWith('image/')) {
                            URL.revokeObjectURL(previewCell.querySelector('img').src);
                        }
                        if (tableBody.children.length === 0) {
                            tableBody.innerHTML = `
                <tr data-id="empty">
                    <td colspan="2" class="text-center text-gray-500 py-30px">
                        <div class="mb-10px"><i class="fa fa-file fa-3x"></i></div>
                        <div class="fw-bold">No file selected</div> 
                    </td>
                </tr>
            `;
                        }
                        event.target.value = '';
                    });
                    cancelCell.appendChild(cancelButton);
                    row.appendChild(previewCell);
                    row.appendChild(infoCell);
                    row.appendChild(cancelCell);
                    tableBody.appendChild(row);
                });
                event.target.value = '';
            } else {
                tableBody.innerHTML = `
    <tr data-id="empty">
        <td colspan="2" class="text-center text-gray-500 py-30px">
            <div class="mb-10px"><i class="fa fa-file fa-3x"></i></div>
            <div class="fw-bold">No file selected</div>
        </td>
    </tr>
`;
            }
        }

        function save() {
            debugger;
            var username = $("#txtUname").val();
            var designation = $("#txtdname").val();
            var phonenumber = $("#txtphone").val();
            var email = $("#txtmail").val();
            var password = $("#txtpassword").val();
            var confirmpassword = $("#txtconfmpass").val();
            var address = $("#txtaddress").val();
            var loginfrom = $("#ddllogin option:selected").val();
            var userfrom = $("#ddluser option:selected").val();
            var masteruser = $("#ddlmasteruser option:selected").val();
            var role = $("#ddlrole option:selected").val();
            var remarks = $("#txtremark").val();
            var status = $("input[name='inlineRadioOptions']:checked").val();
            var profilename = imagename;

            $.ajax({
                type: 'post',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddUser.aspx/saveuser',
                data: JSON.stringify({
                    username: username, designation: designation, phonenumber: phonenumber,
                    email: email, password: password, address: address, loginfrom: loginfrom,
                    userfrom: userfrom, masteruser: masteruser, role: role, remarks: remarks,
                    status: status, profilename: profilename, base64Image: base64Image
                }),

                async: true,
                success: function (data, textStatus, jqXHR) {
                    var response = data.d;
                    swal({ title: response, icon: 'success', timer: null }).then((value) => { if (value) swal.close(); });

                }, error: function () {
                    swal({ title: 'Error', text: 'Failed To Save The User', icon: 'error' });
                }
            });
        }
        function BindData() {
            debugger;
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddUser.aspx/BindData',
                data: JSON.stringify({}),
                async: true,
                success: function (response) {
                    debugger;
                    if (response.d.length != 0) {
                        $('.panel-body').css('display', 'block');
                        $('#bindata').removeClass('hide');

                        addRowsToTable(response.d);

                    } else {

                        swal({ title: "No Data Found", icon: 'warning', timer: null }).then((value) => { if (value) swal.close(); });
                    }
                },
            });
        }
        function addRowsToTable(data) {
            debugger;
            if ($.fn.DataTable.isDataTable('#tbldata')) {
                var table = $('#tbldata').DataTable();
                table.clear();
                table.destroy();
            }
            const tbody = document.getElementById('tblBody');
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

                row.forEach((cell, index) => {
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
            $("#tbldata").show();
          
            $('#tbldata').DataTable({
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
    </script>
</asp:Content>

