<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="AddMenuSubMenu.aspx.cs" Inherits="AddMenuSubMenu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="form-content">
        <div class="panel panel-inverse">
            <div class="panel-heading">
                <h4 class="panel-title">Add Menu Details<b class="badge d-inline-flex align-items-center p-0 ms-1">
                    <i class="fa fa-circle fa-fw fs-6px text-teal me-1"></i>
                    <i class="fa fa-circle fa-fw fs-6px text-warning me-1"></i>
                    <i class="fa fa-circle fa-fw fs-6px text-danger"></i>
                </b></h4>
                <div class="panel-heading-btn">
                    <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                    <a href="#" id="reload" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                    <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                    <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                </div>
            </div>
            <div class="alert alert-info rounded-0 mb-0">
                <div class="">
                    <div class="panel panel-inverse panel-with-tabs" data-sortable-id="ui-unlimited-tabs-1">
                        <div class="panel-heading p-0">
                            <div class="tab-overflow">
                                <ul class="nav nav-tabs nav-tabs-inverse" role="tablist">
                                    <li class="nav-item prev-button"><a href="#" data-click="prev-tab" class="nav-link text-primary"><i class="fa fa-arrow-left"></i></a></li>
                                    <%--prev-button--%>
                                    <li class="nav-item" role="presentation"><a href="#Add_Menu-tab" data-bs-toggle="tab" class="nav-link active" aria-selected="false" tabindex="-1" role="tab">Add Menu</a></li>
                                    <li class="nav-item" role="presentation"><a href="#Add_SubMenu-tab" data-bs-toggle="tab" class="nav-link" aria-selected="false" tabindex="-1" role="tab">Add SubMenu</a></li>
                                    <li class="nav-item" role="presentation"><a href="#Add_Child_SubMenu-tab" data-bs-toggle="tab" class="nav-link" aria-selected="false" tabindex="-1" role="tab">Add Nested SubMenu</a></li>
                                    <%--next-tab--%>
                                    <li class="nav-item next-button"><a href="#" data-click="next-tab" class="nav-link text-primary"><i class="fa fa-arrow-right"></i></a></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="tab-content">
                        <div id="loaderShow" class="app-loader" style="display: none">
                            <span class="spinner"></span>
                        </div>
                        <div class="tab-pane fade active show" id="Add_Menu-tab" role="tabpanel">
                            <fieldset>
                                <div class="row">
                                    <div class="col-3">
                                        <label class="form-label" for="MenuName">Menu Name:<span class="SpColor">*</span></label>
                                        <input class="form-control remove-validation" id="txtMenuName" placeholder="Enter Menu Name" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="MenuType">Menu Type:<span class="SpColor">*</span></label>
                                        <select class="form-select remove-validation" placeholder="-- Select an option --" id="ddlMenuType">
                                            <option value="">-- Select an option --</option>
                                            <option value="Direct Menu">Direct Menu</option>
                                            <option value="Menu With DropDown">Menu With DropDown</option>
                                        </select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3 MenuUrl hide">
                                        <label class="form-label" for="MenuUrls">Menu Url:<span class="SpColor">*</span></label>
                                        <input class="form-control urlval remove-validation" placeholder="Enter Menu Url" id="txturl" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3 SubMenu hide">
                                        <label class="form-label" for="SmidLabel">SubMenu:<span class="SpColor">*</span></label>
                                        <select class="form-control SlectBox SubMenuId remove-validation" placeholder="-- Select an option --" multiple="multiple" id="ddlSMID">
                                        </select>
                                        <span class="validationForOption"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="MenuOrder">Menu Order:<span class="SpColor">*</span></label>
                                        <input id="txtMenuOrder" class="form-control remove-validation" placeholder="Enter Menu Order" onkeypress="return isNumberKey(event)" />
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="MenuClass">Menu Class:<span class="SpColor">*</span></label>
                                        <input id="txtMenuClass" class="form-control remove-validation" placeholder="Enter Menu Class" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="MenuStyle">Menu Style:<span class="SpColor">*</span></label>
                                        <input id="txtMenuStyle" class="form-control" placeholder="Enter Menu Style" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="Comment">Comment:</label>
                                        <input id="txtCmt" class="form-control" placeholder="Enter Comment" />
                                    </div>
                                    <div class="col-3" id="Status">
                                        <label class="form-label" for="Status">Status:<span class="SpColor">*</span></label>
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
                                <div class="text-end">
                                    <button type="button" class="btn btn-primary" id="btnSave" value="Save"></button>
                                    <button type="button" class="btn btn-secondary" id="btnMenuView" onclick="BindData();">View</button>
                                    <button id="btnClear" class="btn btn-danger" type="button" onclick="clearFields('btnClear');">Clear</button>
                                </div>
                            </fieldset>
                        </div>
                        <div class="tab-pane fade" id="Add_SubMenu-tab" role="tabpanel">
                            <fieldset>
                                <div class="row">
                                    <div class="col-3">
                                        <label class="form-label">SubMenu Name:<span class="SpColor">*</span></label>
                                        <input id="txtSubMenuName" class="form-control" placeholder="Enter SubMenu Name" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label">SubMenu Types<span class="SpColor">*</span></label>
                                        <select id="ddlSubMenuType" class="form-select">
                                            <option value="">-- Select SubMenu type --</option>
                                            <option value="Direct SubMenu">Direct SubMenu</option>
                                            <option value="SubMenu With DropDown">SubMenu With DropDown</option>
                                        </select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3 SubMenuUrl hide">
                                        <label class="form-label" for="SubMenuUrl">SubMenu Url:<span class="SpColor">*</span></label>
                                        <input class="form-control" id="txtSbuMenuUrl" placeholder="Enter Netsted SubMenu Url" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3 NestedSubMenu hide">
                                        <label class="form-label">Nested SubMenu</label>
                                        <select id="ddlNestedSubmenu" placeholder="-- Select Nested Submenu --" class="form-control SlectBox NestedMenu" multiple="multiple">
                                        </select>
                                        <span class="validationForNestedOption"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="SubMenuOrder">SubMenu Order:<span class="SpColor">*</span></label>
                                        <input id="txtSubMenuOrder" class="form-control" onkeypress="return isNumberKey(event)" placeholder="Enter SubMenu Order" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="SubMenuClass">SubMenu Class:<span class="SpColor">*</span></label>
                                        <input id="txtSubMenuClass" class="form-control" placeholder="Enter SubMenu Class" disabled />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="SubMenuStyle">SubMenu Style:<span class="SpColor">*</span></label>
                                        <input id="txtSubMenuStyle" class="form-control" placeholder="Enter SubMenu Style" disabled />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="Comment">Comment:</label>
                                        <input id="txtCmtSub" class="form-control" placeholder="Enter Comment" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-3" id="Statuss">
                                        <label class="form-label" for="Statuss">Status:<span class="SpColor">*</span></label>
                                        <div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" id="inlineRadio1_Sub" name="rdoStatus_sub" value="Active">
                                                <label class="form-check-label" for="inlineRadio1">Active</label>
                                            </div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" id="inlineRadio2_Sub" name="rdoStatus_sub" value="In-Active">
                                                <label class="form-check-label" for="inlineRadio1">In-Active</label>
                                            </div>
                                        </div>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="text-end">
                                    <button type="button" class="btn btn-primary" id="btnSave_SubMenu" value="Save"></button>
                                    <button type="button" class="btn btn-secondary" id="btnSubMenuView" onclick="BindSubMenuData();">View</button>
                                    <button type="button" class="btn btn-danger" id="btnSubMenuClear" onclick="clearFields('btnSubMenuClear');">Clear</button>
                                </div>
                            </fieldset>
                        </div>
                        <div class="tab-pane fade" id="Add_Child_SubMenu-tab" role="tabpanel">
                            <fieldset>
                                <div class="row">
                                    <div class="col-3">
                                        <label class="form-label">Nested SubMenu Name:<span class="SpColor">*</span></label>
                                        <input id="txtNestedSubMenu" class="form-control" placeholder="Enter Nested SubMenu Name" />
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label">Nested SubMenu Url:<span class="SpColor">*</span></label>
                                        <input id="txtNestedSubMenuUrl" class="form-control" placeholder="Enter Nested SubMenu Url" />
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label">Nested SubMenu Order:<span class="SpColor">*</span></label>
                                        <input id="txtNestedSubMenuOrder" class="form-control" placeholder="Enter Nested SubMenu Order" onkeypress="return isNumberKey(event)" />
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label">Nested SubMenu Class:<span class="SpColor">*</span></label>
                                        <input id="NSubMenuClass" class="form-control" placeholder="Enter Nested SubMenu Class" disabled />
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label">Nest SubMenu Style:<span class="SpColor">*</span></label>
                                        <input id="txtNStyle" class="form-control" placeholder="Enter Nest SubMenu Style" disabled />
                                    </div>
                                    <div class="col-3">
                                        <label class="form-label">Comment:</label>
                                        <input id="txtNCmt" class="form-control" placeholder="Enter Comment" />
                                    </div>
                                    <div class="col-3" id="Nested_Status">
                                        <label class="form-label" for="Statuss">Status:<span class="SpColor">*</span></label>
                                        <div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" id="inlineRadio1_NetSub" name="rdoStatus_Netsub" value="Active">
                                                <label class="form-check-label" for="inlineRadio1">Active</label>
                                            </div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" id="inlineRadio2_NetSub" name="rdoStatus_Netsub" value="In-Active">
                                                <label class="form-check-label" for="inlineRadio1">In-Active</label>
                                            </div>
                                        </div>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="text-end">
                                    <button id="btnNestedSave" class="btn btn-primary" value="Save" type="button"></button>
                                    <button id="btnNestedView" class="btn btn-secondary" type="button" onclick="BindNested_SubMenuData();">View</button>
                                    <button id="btnNestedClear" class="btn btn-danger" type="button" onclick="clearFields('btnNestedClear');">Clear</button>
                                </div>
                            </fieldset>
                        </div>
                    </div>
                </div>
            </div>
            <div class="panel-body">
                <div class="hide" id="idTblMenu">
                    <table id="tblMenu" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">Actions</th>
                                <th class="table-active">Menu ID</th>
                                <th class="table-active">Menu Name</th>
                                <th class="table-active">Menu Type</th>
                                <th class="table-active">Menu Url</th>
                                <th class="table-active">Sub Menu</th>
                                <th class="table-active">Menu Order</th>
                                <th class="table-active">Menu Class</th>
                                <th class="table-active">Menu Style</th>
                                <th class="table-active">Status</th>
                                <th class="table-active">Comment</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="tbl_Menu-body">
                        </tbody>
                    </table>
                </div>
                <div class="hide" id="SubmenuTab">
                    <table id="tblSubMenu" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">Actions</th>
                                <th class="table-active">SubMenu ID</th>
                                <th class="table-active">SubMenu Name</th>
                                <th class="table-active">SubMenu Type</th>
                                <th class="table-active">SubMenu Url</th>
                                <th class="table-active">Nested SubMenu</th>
                                <th class="table-active">SubMenu Order</th>
                                <th class="table-active">SubMenu Class</th>
                                <th class="table-active">SubMenu Style</th>
                                <th class="table-active">SubStatus</th>
                                <th class="table-active">Comment</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="tbl_SubMenu-body">
                        </tbody>
                    </table>
                </div>
                <div class="hide" id="idTblNSubMenu">
                    <table id="tbl_Nested_SubMenu" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">Actions</th>
                                <th class="table-active">Nested SubMenu ID</th>
                                <th class="table-active">Nested SubMenu Name</th>
                                <th class="table-active">Nested SubMenu Url</th>
                                <th class="table-active">Nested SubMenu Order</th>
                                <th class="table-active">Nested SubMenu Class</th>
                                <th class="table-active">Nested SubMenu Style</th>
                                <th class="table-active">Nested SubStatus</th>
                                <th class="table-active">Comment</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="tbl_NSubMenu-body">
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <script>
        var mid;
        $(document).on('change', '#ddlMenuType, #ddlSubMenuType', function () {
            var MType = $(this).val();
            var Menu_MVALUE = $("#Menu_MVALUE").val();
            checkMType(MType, Menu_MVALUE);
        });
        $(document).ready(function () {
            $('.panel-body').css('display', 'none');
            $("#loaderShow, #btnSubMenuClear, #btnClear, #tblMenu, #tblSubMenu,#btnNestedClear,#tbl_Nested_SubMenu").hide();
            $("#btnSave, #btnSave_SubMenu, #btnNestedSave").text("Save");

            BindSubMenu();
            bindNestedSubMenu();
            $("#reload").on('click', function () {
                location.href = location.href;
            });

            $("#btnSave").click(function () {
                if (validateForm('menu')) {
                    Save_Update_Delete_Data('#btnSave');
                }
            });
            $("#btnSave_SubMenu").click(function () {
                if (validateForm('subMenu')) {
                    Save_Update_Delete_Data('#btnSave_SubMenu');
                }
            });
            $("#btnNestedSave").click(function () {
                if (validateForm('nestSubMenu')) {
                    Save_Update_Delete_Data('#btnNestedSave');
                }
            });

            $(".remove-validation").on('input', function () {
                this.classList.remove("parsley-error");
                this.classList.add("parsley-success");
                this.nextElementSibling.innerText = '';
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
            $('a[data-bs-toggle="tab"]').on('show.bs.tab', function (e) {
               
                var targetTab = $(e.target).attr('href');
                var tabToTableMap = {
                    '#Add_Menu-tab': '#idTblMenu',
                    '#Add_SubMenu-tab': '#SubmenuTab',
                    '#Add_Child_SubMenu-tab': '#idTblNSubMenu',
                };

                var targetTab = $(e.target).attr('href');
                var targetTable = tabToTableMap[targetTab];

                $("#idTblMenu, #SubmenuTab, #idTblNSubMenu").addClass('hide');

                if (targetTable) {
                    $(targetTable).removeClass('hide');
                }

            });
        });
        const Save_Update_Delete_Data=(tab, deletMid, tableID)=> {
            $("#loaderShow").show();
            //submenu
            if (tab == "#btnSave_SubMenu" || tableID == '#tblSubMenu') {
                if (deletMid) {
                    SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                        if (value) {

                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMenuSubMenu.aspx/Delete_SUBMemu_Data',
                                data: JSON.stringify({ deletMid: deletMid }),
                                async: true,
                                success: function (response) {

                                    if (response.d == 'delete') {
                                        SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                            if (value) {
                                                clearFields('btnSubMenuClear');
                                                BindSubMenuData();
                                                BindSubMenu();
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
                        SubMenuName: $("#txtSubMenuName").val(),
                        SubMenuUrl: $("#txtSbuMenuUrl").val() || '',
                        Order: $("#txtSubMenuOrder").val(),
                        class: $("#txtSubMenuClass").val(),
                        style: $("#txtSubMenuStyle").val(),
                        cmt: $("#txtCmtSub").val(),
                        MenuStatus: $('input[name="rdoStatus_sub"]:checked').val(),
                        NSMId: $(".NestedMenu").val().join(','),
                        MENUTYPE: $("#ddlSubMenuType option:selected").text(),
                    }];


                    var BtnType = document.getElementById("btnSave_SubMenu").innerText;

                    if (BtnType == "Update") {

                        SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                            if (value) {
                                $.ajax({
                                    type: 'POST',
                                    dataType: 'json',
                                    contentType: 'application/json;charset=utf-8',
                                    url: '/AddMenuSubMenu.aspx/Save_SubMenu_Data',
                                    data: JSON.stringify({ fields: fields, BtnType: BtnType, mid: mid }),
                                    async: true,
                                    success: function (response) {

                                        if (response.d == 'Update') {
                                            SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                                if (value) {
                                                    clearFields('btnSubMenuClear');
                                                    BindSubMenuData();
                                                    BindSubMenu();
                                                }
                                            });
                                            document.getElementById("btnSave_SubMenu").innerText = "Save";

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
                    else if (BtnType == "Save") {
                        try {
                            mid = '';
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMenuSubMenu.aspx/Save_SubMenu_Data',
                                data: JSON.stringify({ fields: fields, BtnType: BtnType, mid: mid }),
                                async: true,
                                success: function (response) {
                                    if (response.d == 'save') {
                                        SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                            if (value) {
                                                BindSubMenuData();
                                                clearFields('btnSubMenuClear');
                                                BindSubMenu();
                                            }
                                        });
                                    }
                                    else if (response.d == 'exits') {
                                        SweetAlert('Data Already Exist For That SubMenu Name...!', 'warning', 'btn btn-warning').then((value) => {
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
                            $("#loaderShow").hide();
                        } catch (error) {

                        }
                    }
                }
            }
            //menu
            else if (tab == '#btnSave' || tableID == "#tblMenu") {
                if (deletMid) {
                    SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                        if (value) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMenuSubMenu.aspx/DeleteData',
                                data: JSON.stringify({ deletMid: deletMid }),
                                async: true,
                                success: function (response) {

                                    if (response.d == 'delete') {
                                        SweetAlert('Data deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                            if (value) {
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
                }
                else {
                    var fields = [{
                        MenuName: $("#txtMenuName").val(),
                        MenuType: $("#ddlMenuType option:selected").text(),
                        MenuUrl: ($("#txturl").val().trim() || ''),
                        MenuOrder: $("#txtMenuOrder").val().trim(),
                        MenuStyle: $("#txtMenuStyle").val().trim(),
                        MenuClass: $("#txtMenuClass").val().trim(),
                        MenuStatus: $('input[name="rdoStatus"]:checked').val(),
                        Comment: $("#txtCmt").val(),
                        MId: $(".SubMenuId").val().join(',')
                    }];
                    var BtnType = document.getElementById("btnSave").innerText;

                    if (BtnType == "Update") {
                        SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                            if (value) {
                                $.ajax({
                                    type: 'POST',
                                    dataType: 'json',
                                    contentType: 'application/json;charset=utf-8',
                                    url: '/AddMenuSubMenu.aspx/SaveData',
                                    data: JSON.stringify({ fields: fields, BtnType: BtnType, mid: mid }),
                                    async: true,
                                    success: function (response) {
                                        if (response.d == 'Update') {

                                            SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                                if (value) {
                                                    clearFields('btnClear');
                                                    BindData();
                                                    document.getElementById("btnSave").innerText = "Save";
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
                    else if (BtnType == "Save") {
                        mid = "";
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMenuSubMenu.aspx/SaveData',
                            data: JSON.stringify({ fields: fields, BtnType: BtnType, mid: mid }),
                            async: true,
                            success: function (response) {
                                if (response.d == 'saved') {
                                    SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                        if (value) {
                                            clearFields('btnClear');
                                            BindData();
                                        }
                                    });
                                }
                                else if (response.d == 'exits') {

                                    SweetAlert('Data Already Exist For That Menu Name...!', 'warning', 'btn btn-warning').then((value) => {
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
                }

            }
            //nestedMenu
            else if (tab == '#btnNestedSave' || tableID == "#tbl_Nested_SubMenu") {
                if (deletMid) {
                    SweetAlertCustom('Are you sure?', 'You are about to delete this record. This action cannot be undone!', 'error', 'btn btn-danger').then((value) => {
                        if (value) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMenuSubMenu.aspx/Delete_Nested_SubMemu_Data',
                                data: JSON.stringify({ deletMid: deletMid }),
                                async: true,
                                success: function (response) {

                                    if (response.d == 'delete') {
                                        SweetAlert('Data Deleted Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                            if (value) {
                                                clearFields('nestSubMenu');
                                                BindNested_SubMenuData();
                                                bindNestedSubMenu();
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
                        SubMenuName: $("#txtNestedSubMenu").val(),
                        SubMenuUrl: $("#txtNestedSubMenuUrl").val(),
                        Order: $("#txtNestedSubMenuOrder").val(),
                        class: $("#NSubMenuClass").val(),
                        style: $("#txtNStyle").val(),
                        cmt: $("#txtNCmt").val(),
                        MenuStatus: $('input[name="rdoStatus_Netsub"]:checked').val(),
                    }];


                    var BtnType = document.getElementById("btnNestedSave").innerText;

                    if (BtnType == "Update") {
                        SweetAlertCustom('Are you sure?', 'You are about to update this record. This action cannot be undone.!', 'info', 'btn btn-info').then((value) => {
                            if (value) {
                                $.ajax({
                                    type: 'POST',
                                    dataType: 'json',
                                    contentType: 'application/json;charset=utf-8',
                                    url: '/AddMenuSubMenu.aspx/Save_NestedSubMneu_Data',
                                    data: JSON.stringify({ fields: fields, BtnType: BtnType, mid: mid }),
                                    async: true,
                                    success: function (response) {

                                        if (response.d == 'Update') {
                                            SweetAlert('Data Updated Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                                if (value) {
                                                    clearFields('nestSubMenu');
                                                    BindNested_SubMenuData();
                                                    bindNestedSubMenu();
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
                    else if (BtnType == "Save") {
                        try {
                            mid = '';
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMenuSubMenu.aspx/Save_NestedSubMneu_Data',
                                data: JSON.stringify({ fields: fields, BtnType: BtnType, mid: mid }),
                                async: true,
                                success: function (response) {
                                    if (response.d == 'save') {
                                        SweetAlert('Data Saved Successfully...!', 'success', 'btn btn-primary').then((value) => {
                                            if (value) {
                                                clearFields('nestSubMenu');
                                                BindNested_SubMenuData();
                                                bindNestedSubMenu();
                                            }
                                        });

                                    }
                                    else if (response.d == 'exits') {
                                        SweetAlert('Data Already Exist...!', 'warning', 'btn btn-warning').then((value) => {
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

                            $("#loaderShow").hide();

                        } catch (error) {

                        }
                    }
                }
            }
        }
        const validateForm=(element)=> {

            let isValid = true;
            let firstInvalidElement = null;
            const setValidationMessage=(element, message)=> {
                let validationSpan = element.nextElementSibling || element.querySelector(".validation");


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
            if (element == "menu") {
                let menuName = document.getElementById("txtMenuName").value;
                if (menuName.trim() === "") {
                    isValid = false;
                    setValidationMessage(document.getElementById("txtMenuName"), "Menu Name is required.");
                } else {
                    setValidationMessage(document.getElementById("txtMenuName"), "");
                }

                let menuType = document.getElementById("ddlMenuType").value;
                if (menuType === "") {
                    isValid = false;
                    setValidationMessage(document.getElementById("ddlMenuType"), "Menu Type is required.");
                } else {
                    setValidationMessage(document.getElementById("ddlMenuType"), "");
                }
                let menuUrl_ll = document.querySelector(".MenuUrl input").value;
                if (!document.querySelector(".MenuUrl").classList.contains("hide")) {
                    let urlPattern = /\.(aspx|in|pdf)$/i; 

                    if (menuUrl_ll.trim() === "" || !urlPattern.test(menuUrl_ll)) {
                        isValid = false;
                        setValidationMessage(document.getElementById("txturl"), "Enter a valid URL (must end with .aspx or .in).");
                    } else {
                        setValidationMessage(document.getElementById("txturl"), "");
                    }
                }

                const subMenuContainer = document.querySelector(".SubMenu");
                const subMenuSelectedValues = $("#ddlSMID").val();
                const validationSpan = subMenuContainer.querySelector(".validationForOption");

                if (!document.querySelector(".SubMenu").classList.contains("hide") && (!subMenuSelectedValues || subMenuSelectedValues.length === 0)) {
                    const sumoSelectInstance = $('#ddlSMID')[0]?.sumo;

                    if (sumoSelectInstance) {
                        const sumoSelectDropdown = $(sumoSelectInstance.select[0]);
                        const captionElement = sumoSelectInstance.caption;
                        validationSpan.textContent = "Please select at least one option.";
                        validationSpan.style.color = "red";

                        sumoSelectDropdown.closest('.SumoSelect').addClass('parsley-error').removeClass("parsley-success");

                        sumoSelectDropdown.focus();
                    }

                    isValid = false;
                } else {
                    const sumoSelectInstance = $('#ddlSMID')[0]?.sumo;
                    if (sumoSelectInstance) {
                        const sumoSelectContainer = $(sumoSelectInstance.select[0]);
                        const sumoSelectDropdown = $(sumoSelectInstance.select).closest(".SlectBox");


                        validationSpan.textContent = "";
                        validationSpan.style.color = "";

                        sumoSelectContainer.closest('.SumoSelect').removeClass('parsley-error').addClass("parsley-success");

                    }
                }

                let menuOrder = document.getElementById("txtMenuOrder").value;
                if (menuOrder.trim() === "" || isNaN(menuOrder)) {
                    isValid = false;
                    setValidationMessage(document.getElementById("txtMenuOrder"), "Enter a valid Menu Order.");
                } else {
                    setValidationMessage(document.getElementById("txtMenuOrder"), "");
                }


                let menuClass = document.getElementById("txtMenuClass").value;
                if (menuClass.trim() === "") {
                    isValid = false;
                    setValidationMessage(document.getElementById("txtMenuClass"), "Menu Class is required.");
                } else {
                    setValidationMessage(document.getElementById("txtMenuClass"), "");
                }


                let statusSelected = document.querySelector('input[name="rdoStatus"]:checked');
                const statusField = document.querySelector('#Status');
                if (!statusSelected) {
                    isValid = false;
                    setValidationMessage(statusField, "Status is required.");

                } else {
                    setValidationMessage(statusField, "");
                }

            } else if (element == "subMenu") {
                let subMenuName = document.getElementById("txtSubMenuName").value;
                if (subMenuName.trim() === "") {
                    isValid = false;
                    setValidationMessage(document.getElementById("txtSubMenuName"), "SubMenu Name is required.");
                } else {
                    setValidationMessage(document.getElementById("txtSubMenuName"), "");
                }

                let Type = document.getElementById("ddlSubMenuType").value;
                if (Type == "") {
                    isValid = false;
                    setValidationMessage(document.getElementById("ddlSubMenuType"), "Select SubMenu Type");
                } else {
                    setValidationMessage(document.getElementById("ddlSubMenuType"), "");
                }

                let subMenuUrl = document.getElementById("txtSbuMenuUrl").value;
                if (!document.querySelector(".SubMenuUrl").classList.contains("hide")) {
                    let urlPattern = /\.aspx$/i;
                    if (subMenuUrl.trim() === "" || !urlPattern.test(subMenuUrl)) {
                        isValid = false;
                        setValidationMessage(document.getElementById("txtSbuMenuUrl"), "Enter a valid URL (must end with .aspx).");
                    } else {
                        setValidationMessage(document.getElementById("txtSbuMenuUrl"), "");
                    }
                }

                const subMenuContainer = document.querySelector(".NestedSubMenu");
                const subMenuSelectedValues = $("#ddlNestedSubmenu").val();
                const validationSpan = subMenuContainer.querySelector(".validationForNestedOption");

                if (!document.querySelector(".NestedSubMenu").classList.contains("hide") && (!subMenuSelectedValues || subMenuSelectedValues.length === 0)) {
                    const sumoSelectInstance = $('#ddlNestedSubmenu')[0]?.sumo;

                    const sumoSelectDropdown = $(sumoSelectInstance.select[0]);
                    if (sumoSelectInstance) {
                        const captionElement = sumoSelectInstance.caption;
                        validationSpan.textContent = "Please select at least one option.";
                        validationSpan.style.color = "red";


                        sumoSelectDropdown.closest('.SumoSelect').addClass('parsley-error').removeClass("parsley-success");

                    }

                    isValid = false;
                } else {
                    const sumoSelectInstance = $('#ddlNestedSubmenu')[0]?.sumo;
                    const sumoSelectDropdown = $(sumoSelectInstance.select[0]);

                    if (sumoSelectInstance) {
                        const sumoSelectContainer = $(sumoSelectInstance.container);

                        validationSpan.textContent = "";
                        validationSpan.style.color = "";

                        sumoSelectDropdown.closest('.SumoSelect').remove('parsley-error').addClass("parsley-success");

                    }
                }




                let subMenuOrder = document.getElementById("txtSubMenuOrder").value;
                if (subMenuOrder.trim() === "" || isNaN(subMenuOrder)) {
                    isValid = false;
                    setValidationMessage(document.getElementById("txtSubMenuOrder"), "Enter a valid SubMenu Order.");
                } else {
                    setValidationMessage(document.getElementById("txtSubMenuOrder"), "");
                }

                let statusSelected = document.querySelector('input[name="rdoStatus_sub"]:checked');


                if (!statusSelected) {
                    isValid = false;
                    setValidationMessage(document.querySelector('#Statuss'), "Status is required.");
                } else {
                    setValidationMessage(document.querySelector('#Statuss'), "");
                }
            } else if (ele == "nestSubMenu") {

                let subMenuName = document.getElementById("txtNestedSubMenu").value;
                if (subMenuName.trim() === "") {
                    isValid = false;
                    setValidationMessage(document.getElementById("txtNestedSubMenu"), "Nested SubMenu Name is required.");
                }
                else {
                    setValidationMessage(document.getElementById("txtNestedSubMenu"), "");
                }



                let subMenuUrl = document.getElementById("txtNestedSubMenuUrl").value;

                let urlPattern = /\.aspx$/i;
                if (subMenuUrl.trim() === "" || !urlPattern.test(subMenuUrl)) {
                    isValid = false;
                    setValidationMessage(document.getElementById("txtNestedSubMenuUrl"), "Enter a valid URL (must end with .aspx).");
                }
                else {
                    setValidationMessage(document.getElementById("txtNestedSubMenuUrl"), "");
                }



                let subMenuOrder = document.getElementById("txtNestedSubMenuOrder").value;
                if (subMenuOrder.trim() === "" || isNaN(subMenuOrder)) {
                    isValid = false;
                    setValidationMessage(document.getElementById("txtNestedSubMenuOrder"), "Enter a valid Nested SubMenu Order.");
                } else {
                    setValidationMessage(document.getElementById("txtNestedSubMenuOrder"), "");
                }



                let statusSelected = document.querySelector('input[name="rdoStatus_Netsub"]:checked');


                if (!statusSelected) {
                    isValid = false;
                    setValidationMessage(document.querySelector('#Nested_Status'), "Status is required.");
                } else {
                    setValidationMessage(document.querySelector('#Nested_Status'), "");
                }
            }
            
            if (firstInvalidElement) {

                firstInvalidElement.focus();

            }

            return isValid;


        }
        const BindSubMenu=()=> {
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddMenuSubMenu.aspx/BindSubMenu',
                data: JSON.stringify({}),
                async: true,
                success: function (response) {

                    var data = response.d;
                    $('#ddlSMID').empty();

                    if (data && data.length > 0) {

                        $.each(data, function (key, value) {
                            $('#ddlSMID').append($("<option value='" + value.id + "'>" + value.name + "</option>"));
                        });
                        $('#ddlSMID').SumoSelect();
                        $('#ddlSMID')[0].sumo.reload();
                    } else {

                        $('#ddlSMID').append($("<option value='0' selected='selected'>NO DATA</option>"));
                        $('#ddlSMID').SumoSelect();
                    }
                },
                error: function (xhr, status, error) {
                    console.error("Error fetching submenu data:", error);
                }
            });
        }
        const BindData=()=> {
            $("#loaderShow").show();
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddMenuSubMenu.aspx/BindData',
                data: JSON.stringify({}),
                async: true,
                success: function (response) {
                    if (response.d.length != 0) {
                        $('.panel-body').css('display', 'block');
                        $("#idTblMenu").removeClass('hide');
                        addRowsToTable(response.d, '#tblMenu', 'tbl_Menu-body');
                    }
                    else {
                        $('.panel-body').css('display', 'block');
                        $("#idTblMenu").show();
                        NoDataHandling("#tblMenu");
                    }
                },

            });
        }
        const BindNested_SubMenuData=()=> {
            $("#loaderShow").show();
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddMenuSubMenu.aspx/BindNested_SubMenuData',
                data: JSON.stringify({}),
                async: true,
                success: function (response) {

                    if (response.d.length != 0) {
                        $('.panel-body').css('display', 'block');
                        $("#idTblNSubMenu").removeClass('hide');
                        addRowsToTable(response.d, '#tbl_Nested_SubMenu', 'tbl_NSubMenu-body');
                    }
                    else {
                        $('.panel-body').css('display', 'block');
                        $("#idTblNSubMenu").removeClass('hide');
                        NoDataHandling('#tbl_Nested_SubMenu');

                    }
                },

            });
        }
        const BindSubMenuData=()=> {

            $("#loaderShow").show();
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddMenuSubMenu.aspx/BindSubMenuData',
                data: JSON.stringify({}),
                async: true,
                success: function (response) {

                    if (response.d.length != 0) {
                        $('.panel-body').css('display', 'block');
                        $("#SubmenuTab").removeClass('hide');
                        addRowsToTable(response.d, '#tblSubMenu', 'tbl_SubMenu-body');
                    }
                    else {
                        $('.panel-body').css('display', 'block');
                        $("#SubmenuTab").removeClass('hide');
                        NoDataHandling('#tblSubMenu');
                    }
                },

            });
        }
        const addRowsToTable=(data, tableID, tableBodyID)=> {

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
            switch (tableID) {
                case '#tblSubMenu':
                    $("#SubmenuTab").show();
                    $("#tblSubMenu").show();
                    break;
                case '#tblMenu':
                    $("#tblMenu").show();
                    break;
                case '#tbl_Nested_SubMenu':
                    $("#tbl_Nested_SubMenu").show();
                    break;
            }
            $(tableID).DataTable({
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
        const editFunction=(tr, tableID)=> {

            $("#loaderShow").show();
            const rowData = Array.from(tr.children).slice(0, -1).map(td => td.textContent);

            mid = rowData[1];

            if (tableID == "#tblSubMenu") {

                const fieldMapping = {
                    "#txtSubMenuName": 2,
                    "#txtSbuMenuUrl": 4,
                    "#txtSubMenuOrder": 6,
                    "#txtSubMenuClass": 7,
                    "#txtSubMenuStyle": 8,
                    "#txtCmtSub": 10
                };

                $.each(fieldMapping, function (id, index) {
                    $(id).val(rowData[index]);
                });
                var status = (rowData[9]);

                if (status === "In-Active") {
                    $("#inlineRadio1_Sub").prop("checked", false);
                    $("#inlineRadio2_Sub").prop("checked", true);
                } else if (status === "Active") {

                    $("#inlineRadio1_Sub").prop("checked", true);
                    $("#inlineRadio2_Sub").prop("checked", false);
                } else {

                    $("#inlineRadio1_Sub, #inlineRadio2_Sub").prop("checked", true);
                }
                checkMType(rowData[3], "");
                $("#ddlSubMenuType").val(rowData[3]);

                var selectedValues = rowData[5].split(",");

                $.each(selectedValues, function (index, value) {
                    $('#ddlNestedSubmenu')[0].sumo.selectItem(value);
                });

                $('#ddlNestedSubmenu')[0].sumo.reload();

                document.getElementById("btnSave_SubMenu").innerText = "Update";
                $("#btnSubMenuView").hide();
                $("#btnSubMenuClear").show();
            }
            else if (tableID == "#tblMenu") {

                const fieldMapping = {
                    "#txtMenuName": 2,
                    "#ddlMenuType": 3,
                    "#txtMenuOrder": 6,
                    "#txtMenuClass": 7,
                    "#txtMenuStyle": 8,

                };

                $('#ddlSMID').val([]).trigger('change');
                $('#ddlSMID')[0].sumo.unSelectAll();

                $.each(fieldMapping, function (id, index) {
                    $(id).val(rowData[index]);
                });

                var status = (rowData[9]);
                $("#txtCmt").val(rowData[10]);

                if (status === "In-Active") {

                    $("#inlineRadio1").prop("checked", false);
                    $("#inlineRadio2").prop("checked", true);
                } else if (status === "Active") {

                    $("#inlineRadio1").prop("checked", true);
                    $("#inlineRadio2").prop("checked", false);
                } else {

                    $("#inlineRadio1, #inlineRadio2").prop("checked", true);
                }

                checkMType(rowData[3], "");
                $("#txturl").val(rowData[4]);

                var selectedValues = rowData[5].split(",");

                $.each(selectedValues, function (index, value) {
                    $('#ddlSMID')[0].sumo.selectItem(value);
                });

                $('#ddlSMID')[0].sumo.reload();

                $("#btnClear").show();
                $("#btnMenuView").hide();
                document.getElementById("btnSave").innerText = "Update";
            }
            else if (tableID == "#tbl_Nested_SubMenu") {

                const fieldMapping = {
                    "#txtNestedSubMenu": 2,
                    "#txtNestedSubMenuUrl": 3,
                    "#txtNestedSubMenuOrder": 4,
                    "#NSubMenuClass": 5,
                    "#txtNStyle": 6,
                    "#txtNCmt": 8
                };

                $.each(fieldMapping, function (id, index) {
                    $(id).val(rowData[index]);
                });

                var status = (rowData[7]);

                if (status === "In-Active") {
                    $("#inlineRadio1_NetSub").prop("checked", false);
                    $("#inlineRadio2_NetSub").prop("checked", true);
                } else if (status === "Active") {
                    $("#inlineRadio1_NetSub").prop("checked", true);
                    $("#inlineRadio2_NetSub").prop("checked", false);
                } else {
                    $("#inlineRadio1_NetSub, #inlineRadio2_NetSub").prop("checked", true);
                }

                $("#btnNestedClear").show();
                $("#btnNestedView").hide();
                document.getElementById("btnNestedSave").innerText = "Update";
            }
            $("#loaderShow").hide();
        }
        const deletFunction=(tr, tableID)=> {
            const rowData = Array.from(tr.children).slice(0, -1).map(td => td.textContent);
            Save_Update_Delete_Data('', mid = rowData[1], tableID);
        }
        const clearFields=(element)=> {
            if (element == "btnClear") {
                $("#loaderShow,#btnMenuView").show();

                document.getElementById("btnSave").innerText = "Save";
                $("#btnClear").hide();

                $('#ddlSMID').val([]).trigger('change');

                $('#ddlSMID')[0].sumo.unSelectAll();

                $("#txtMenuName,#ddlMenuType,#txtMenuOrder,#txtMenuClass,#txtMenuStyle,#txtCmt").val('');
                $(".urlval").val('');

                $('input[name="rdoStatus"]').prop('checked', false);
                $(".MenuUrl").addClass('hide');
                $(".SubMenu").addClass('hide');
                $(".validation").text('');
                $("#btnClear,#loaderShow").hide();
                $("#btnMenuView").show();
            } else if (element == "btnSubMenuClear") {
                document.getElementById("btnSave_SubMenu").innerText = "Save";
                $('#ddlNestedSubmenu').val([]).trigger('change');
                $('#ddlNestedSubmenu')[0].sumo.unSelectAll();
                $("#txtSubMenuName,#txtSbuMenuUrl,#txtSubMenuOrder,#txtSubMenuClass,#txtSubMenuStyle,#txtCmtSub,#ddlSubMenuType").val('');
                $('input[name="rdoStatus_sub"]').prop('checked', false);
                $(".SubMenuUrl").addClass('hide');
                $(".NestedSubMenu").addClass('hide');
                $(".validation").text('');
                $("#btnSubMenuView").show();
                $("#btnSubMenuClear,#loaderShow").hide();
            } else if (element = "btnNestedClear") {
                $("#txtNestedSubMenu,#txtNestedSubMenuUrl,#txtNestedSubMenuOrder,#NSubMenuClass,#txtNStyle,#txtNCmt").val('');
                $('input[name="rdoStatus_Netsub"]').prop('checked', false);
                $("#btnNestedClear,#loaderShow").hide();
                $("#btnNestedView").show();
                document.getElementById("btnNestedSave").innerText = "Save";
            }
            
        }
        const bindNestedSubMenu=()=> {
            $.ajax({
                type: 'POST',
                dataType: 'json',
                contentType: 'application/json;charset=utf-8',
                url: '/AddMenuSubMenu.aspx/bindNestedSubMenu',
                data: JSON.stringify({}),
                async: true,
                success: function (response) {
                    var data = response.d;
                    $('#ddlNestedSubmenu').empty();

                    if (data && data.length > 0) {

                        $.each(data, function (key, value) {
                            $('#ddlNestedSubmenu').append($("<option value='" + value.id + "'>" + value.name + "</option>"));
                        });
                        $('#ddlNestedSubmenu').SumoSelect();

                        $('#ddlNestedSubmenu')[0].sumo.reload();
                    } else {

                        $('#ddlNestedSubmenu').append($("<option value='0' selected='selected'>NO DATA</option>"));
                        $('#ddlNestedSubmenu').SumoSelect();
                    }
                },
                error: function (xhr, status, error) {
                    console.error("Error fetching submenu data:", error);
                }
            });
        }
        const checkMType=(MType, Menu_MVALUE) =>{
            
            if (MType == "Direct Menu") {
                $(".MenuUrl").removeClass("hide");
                $(".SubMenu").addClass("hide");
                $(".urlval").val("");

                $('#ddlSMID').val([]).trigger('change');
                $('#ddlSMID')[0].sumo.unSelectAll();
            }
            else if (MType == "Menu With DropDown") {
                $(".MenuUrl").addClass("hide");
                $(".SubMenu").removeClass("hide");
                $(".urlval").val("#" + Menu_MVALUE);
                $("#txtSbuMenuUrl").val("");
            }
            else if (MType == "Direct SubMenu") {
                $(".SubMenuUrl").removeClass("hide");
                $(".NestedSubMenu").addClass("hide");
                $('#ddlNestedSubmenu').val([]).trigger('change');
                $('#ddlNestedSubmenu')[0].sumo.unSelectAll();
            }
            else if (MType == "SubMenu With DropDown") {
                $(".SubMenuUrl").addClass("hide");
                $(".NestedSubMenu").removeClass("hide");
                $("#txtSbuMenuUrl").val("");
            }
            else {
                $(".MenuUrl").addClass("hide");
                $(".SubMenu").addClass("hide");
                $(".SubMenuUrl").addClass("hide");
                $(".NestedSubMenu").addClass("hide");
                $(".urlval").val("#" + Menu_MVALUE);
                $(".SubMenuId").val("");
            }

            $("#loaderShow").hide();
        }
        const SweetAlert=(Usertitle, Usericon, UserclassName)=> {
            return swal({ title: Usertitle, icon: Usericon, buttons: { confirm: { text: 'OK', value: true, visible: true, className: UserclassName, closeModal: true } } });
        }
        const NoDataHandling=(tableId)=> {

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
                columnDefs: [
                    { width: '100px', targets: 0 }
                ],
                fixedColumns: {
                    leftColumns: 1
                }
            });
            $("#loaderShow").hide();
            $(tableId).show();
        }
        const SweetAlertCustom=(Usertitle, Usertext, Usericon, UserclassName)=> {
            return swal({
                title: Usertitle,
                text: Usertext,
                icon: Usericon,
                buttons: {
                    cancel: { text: 'Cancel', value: null, visible: true, className: 'btn btn-default', closeModal: true, },
                    confirm: { text: 'OK', value: true, visible: true, className: UserclassName, closeModal: true }
                }
            });
        }
    </script>
</asp:Content>

