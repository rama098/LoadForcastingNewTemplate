<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="home.aspx.cs" Inherits="home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN #content -->
    <div id="content" class="form-content">
        <!-- BEGIN breadcrumb -->
        <ol class="breadcrumb float-xl-end">
            <li class="breadcrumb-item"><a href="javascript:;">Home</a></li>
            <li class="breadcrumb-item active">Index</li>
        </ol>
        <!-- END breadcrumb -->
        <!-- BEGIN page-header -->
        <h1 class="page-header">Home</h1>

        <hr />
        <h1>Form Ui</h1>

        <!-- END page-header -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="form-plugins-3">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Datepicker</h4>
                        <div class="panel-heading-btn">
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body p-0">

                        <div class="m-2 form-horizontal form-bordered">
                            <asp:Button ID="BtnMonthChangeView" runat="server" Text="Process" CssClass="btn btn-primary" OnClick="BtnMonthChangeView_Click1" />
                            <%--<asp:Button ID="BtnMonthChangeView" OnClick="BtnMonthChangeView_Click" runat="server" CssClass="btn btn-warning" Text="View"/>--%>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Default Datepicker</label>
                                <div class="col-lg-8">
                                    <%--<input type="text" class="form-control" id="datepicker-default" placeholder="Select Date" value="04/1/2024">--%>
                                    <div class="input-group">
                                        <input type="text" class="form-control datepicker-default" placeholder="Select Date" data-date-format="dd-mm-yyyy">
                                        <span class="input-group-text clear-icon">
                                            <i class="fa fa-times"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Inline Datepicker</label>
                                <div class="col-lg-8">
                                    <div class="" id="datepicker-inline">
                                        <div></div>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Auto Close Datepicker</label>
                                <div class="col-lg-8">
                                    <input type="text" class="form-control datepicker-autoClose" data-date-format="dd-mm-yyyy" placeholder="Auto Close Datepicker">
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Disabled Past Date</label>
                                <div class="col-lg-8">
                                    <div class="input-group date datepicker-disabled-past" data-date-format="dd-mm-yyyy" data-date-start-date="Date.default">
                                        <input type="text" class="form-control" placeholder="Select Date">
                                        <span class="input-group-text input-group-addon"><i class="fa fa-calendar"></i></span>
                                        <span class="input-group-text clear-icon1">
                                            <i class="fa fa-times"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Range Datepicker</label>
                                <div class="col-lg-8">
                                    <div class="input-group input-daterange" data-date-format="dd-mm-yyyy">
                                        <input type="text" class="form-control" name="start" placeholder="Date Start">
                                        <span class="input-group-text input-group-addon">to</span>
                                        <input type="text" class="form-control" name="end" placeholder="Date End">
                                        <span class="input-group-text clear-icon2">
                                            <i class="fa fa-times"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Date</label>
                                <div class="col-lg-8">
                                    <input type="text" class="form-control masked-input-date" placeholder="dd/mm/yyyy">
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Month Year-2</label>
                                <div class="col-lg-8">
                                    <div class="input-group ">
                                        <input type="text" class="form-control monthYearPicker" placeholder="Month Year">
                                        <span class="input-group-text clear-icon4">
                                            <i class="fa fa-times"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Month Year-2</label>
                                <div class="col-lg-8">
                                    <div class="input-group ">
                                        <input type="text" class="form-control date_picker_Month" autocomplete="off" placeholder="Month Year" onkeypress="return false">
                                        <%--<input cssclass="form-control date_picker_Month" autocomplete="off" placeholder="Month Year" onkeypress="return false">--%>
                                        <span class="input-group-text clear-icon5">
                                            <i class="fa fa-times"></i>
                                        </span>

                                    </div>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">ASP Month Year</label>
                                <div class="col-lg-8">
                                    <div class="input-group ">
                                        <asp:TextBox ID="txtMonthYear" runat="server" CssClass="form-control monthYearPicker" OnTextChanged="txtMonthYear_TextChanged" AutoPostBack="true" AutoComplete="off" placeholder="Month Year" onkeypress="return false"></asp:TextBox>
                                        <span class="input-group-text clear-icon6">
                                            <i class="fa fa-times"></i>
                                        </span>

                                    </div>
                                </div>
                            </div>

                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Default timepicker</label>
                                <div class="col-lg-8">
                                    <div class="input-group bootstrap-timepicker">
                                        <input type="text" class="form-control timepicker">
                                        <span class="input-group-text input-group-addon"><i class="fa fa-clock"></i></span>
                                        <span class="input-group-text clear-icon3">
                                            <i class="fa fa-times"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="form-plugins-4">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Select Picker</h4>
                        <div class="panel-heading-btn">
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body p-0">
                        <form class="form-horizontal form-bordered">
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">AutoSearchTextBox</label>
                                <div class="col-lg-8">
                                    <input type="text" name="" class="form-control jquery-autocomplete" placeholder="Try typing 'a' or 'b'.">
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Default</label>
                                <div class="col-lg-8">
                                    <select class="form-control ex-basic">
                                        <option>Mustard</option>
                                        <option>Ketchup</option>
                                        <option>Relish</option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Multiple SelectBox</label>
                                <div class="col-lg-8">
                                    <select class="selectpicker form-control ex-multiselect" multiple="">
                                        <optgroup label="Picnic">
                                            <option>Mustard</option>
                                            <option>Ketchup</option>
                                            <option>Relish</option>
                                        </optgroup>
                                        <optgroup label="Camping">
                                            <option>Tent</option>
                                            <option>Flashlight</option>
                                            <option>Toilet Paper</option>
                                        </optgroup>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Live Search</label>
                                <div class="col-lg-8">
                                    <select class="selectpicker form-control ex-search" multiple="">
                                        <option value="1">Mustard</option>
                                        <option value="2">Ketchup</option>
                                        <option value="3">Relish</option>
                                        <option value="4">Tent</option>
                                        <option value="5">Flashlight</option>
                                        <option value="6">Toilet Paper</option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Label Multiple SelectBox With CheckBox(With ALL)</label>
                                <div class="col-lg-8">
                                    <select class="SlectBox form-control" placeholder="-- Select an option --" multiple="multiple">
                                        <optgroup label="Picnic">
                                            <option>Mustard</option>
                                            <option>Ketchup</option>
                                            <option>Relish</option>
                                        </optgroup>
                                        <optgroup label="Camping">
                                            <option>Tent</option>
                                            <option>Flashlight</option>
                                            <option>Toilet Paper</option>
                                        </optgroup>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Multiple SelectBox With CheckBox(With ALL)</label>
                                <div class="col-lg-8">
                                    <select class="SlectBox form-control" placeholder="-- Select an option --" multiple="multiple">
                                        <option value="1">Mustard</option>
                                        <option value="2">Ketchup</option>
                                        <option value="3">Relish</option>
                                        <option value="4">Tent</option>
                                        <option value="5">Flashlight</option>
                                        <option value="6">Toilet Paper</option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Label Multiple SelectBox With CheckBox</label>
                                <div class="col-lg-8">
                                    <select class="SlectBoxWithOutAll form-control" placeholder="-- Select an option --" multiple="multiple">
                                        <optgroup label="Picnic">
                                            <option>Mustard</option>
                                            <option>Ketchup</option>
                                            <option>Relish</option>
                                        </optgroup>
                                        <optgroup label="Camping">
                                            <option>Tent</option>
                                            <option>Flashlight</option>
                                            <option>Toilet Paper</option>
                                        </optgroup>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Multiple SelectBox With CheckBox</label>
                                <div class="col-lg-8">
                                    <select class="SlectBoxWithOutAll form-control" placeholder="-- Select an option --" multiple="multiple">
                                        <option value="1">Mustard</option>
                                        <option value="2">Ketchup</option>
                                        <option value="3">Relish</option>
                                        <option value="4">Tent</option>
                                        <option value="5">Flashlight</option>
                                        <option value="6">Toilet Paper</option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Basic Select2</label>
                                <div class="col-lg-8">
                                    <select class="default-select2 form-control">
                                        <optgroup label="Alaskan/Hawaiian Time Zone">
                                            <option value="AK">Alaska</option>
                                            <option value="HI">Hawaii</option>
                                        </optgroup>
                                        <optgroup label="Pacific Time Zone">
                                            <option value="CA">California</option>
                                            <option value="NV">Nevada</option>
                                            <option value="OR">Oregon</option>
                                            <option value="WA">Washington</option>
                                        </optgroup>
                                        <optgroup label="Mountain Time Zone">
                                            <option value="AZ">Arizona</option>
                                            <option value="CO">Colorado</option>
                                            <option value="ID">Idaho</option>
                                            <option value="MT">Montana</option>
                                            <option value="NE">Nebraska</option>
                                            <option value="NM">New Mexico</option>
                                            <option value="ND">North Dakota</option>
                                            <option value="UT">Utah</option>
                                            <option value="WY">Wyoming</option>
                                        </optgroup>
                                        <optgroup label="Central Time Zone">
                                            <option value="AL">Alabama</option>
                                            <option value="AR">Arkansas</option>
                                            <option value="IL">Illinois</option>
                                            <option value="IA">Iowa</option>
                                            <option value="KS">Kansas</option>
                                            <option value="KY">Kentucky</option>
                                            <option value="LA">Louisiana</option>
                                            <option value="MN">Minnesota</option>
                                            <option value="MS">Mississippi</option>
                                            <option value="MO">Missouri</option>
                                            <option value="OK">Oklahoma</option>
                                            <option value="SD">South Dakota</option>
                                            <option value="TX">Texas</option>
                                            <option value="TN">Tennessee</option>
                                            <option value="WI">Wisconsin</option>
                                        </optgroup>
                                        <optgroup label="Eastern Time Zone">
                                            <option value="CT">Connecticut</option>
                                            <option value="DE">Delaware</option>
                                            <option value="FL">Florida</option>
                                            <option value="GA">Georgia</option>
                                            <option value="IN">Indiana</option>
                                            <option value="ME">Maine</option>
                                            <option value="MD">Maryland</option>
                                            <option value="MA">Massachusetts</option>
                                            <option value="MI">Michigan</option>
                                            <option value="NH">New Hampshire</option>
                                            <option value="NJ">New Jersey</option>
                                            <option value="NY">New York</option>
                                            <option value="NC">North Carolina</option>
                                            <option value="OH">Ohio</option>
                                            <option value="PA">Pennsylvania</option>
                                            <option value="RI">Rhode Island</option>
                                            <option value="SC">South Carolina</option>
                                            <option value="VT">Vermont</option>
                                            <option value="VA">Virginia</option>
                                            <option value="WV">West Virginia</option>
                                        </optgroup>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="form-label col-form-label col-lg-4">Multiple Selection</label>
                                <div class="col-lg-8">
                                    <select class="multiple-select2 form-control" multiple="">
                                        <optgroup label="Alaskan/Hawaiian Time Zone">
                                            <option value="AK">Alaska</option>
                                            <option value="HI">Hawaii</option>
                                        </optgroup>
                                        <optgroup label="Pacific Time Zone">
                                            <option value="CA">California</option>
                                            <option value="NV">Nevada</option>
                                            <option value="OR">Oregon</option>
                                            <option value="WA">Washington</option>
                                        </optgroup>
                                        <optgroup label="Mountain Time Zone">
                                            <option value="AZ">Arizona</option>
                                            <option value="CO">Colorado</option>
                                            <option value="ID">Idaho</option>
                                            <option value="MT">Montana</option>
                                            <option value="NE">Nebraska</option>
                                            <option value="NM">New Mexico</option>
                                            <option value="ND">North Dakota</option>
                                            <option value="UT">Utah</option>
                                            <option value="WY">Wyoming</option>
                                        </optgroup>
                                        <optgroup label="Central Time Zone">
                                            <option value="AL">Alabama</option>
                                            <option value="AR">Arkansas</option>
                                            <option value="IL">Illinois</option>
                                            <option value="IA">Iowa</option>
                                            <option value="KS">Kansas</option>
                                            <option value="KY">Kentucky</option>
                                            <option value="LA">Louisiana</option>
                                            <option value="MN">Minnesota</option>
                                            <option value="MS">Mississippi</option>
                                            <option value="MO">Missouri</option>
                                            <option value="OK">Oklahoma</option>
                                            <option value="SD">South Dakota</option>
                                            <option value="TX">Texas</option>
                                            <option value="TN">Tennessee</option>
                                            <option value="WI">Wisconsin</option>
                                        </optgroup>
                                        <optgroup label="Eastern Time Zone">
                                            <option value="CT">Connecticut</option>
                                            <option value="DE">Delaware</option>
                                            <option value="FL">Florida</option>
                                            <option value="GA">Georgia</option>
                                            <option value="IN">Indiana</option>
                                            <option value="ME">Maine</option>
                                            <option value="MD">Maryland</option>
                                            <option value="MA">Massachusetts</option>
                                            <option value="MI">Michigan</option>
                                            <option value="NH">New Hampshire</option>
                                            <option value="NJ">New Jersey</option>
                                            <option value="NY">New York</option>
                                            <option value="NC">North Carolina</option>
                                            <option value="OH">Ohio</option>
                                            <option value="PA">Pennsylvania</option>
                                            <option value="RI">Rhode Island</option>
                                            <option value="SC">South Carolina</option>
                                            <option value="VT">Vermont</option>
                                            <option value="VA">Virginia</option>
                                            <option value="WV">West Virginia</option>
                                        </optgroup>
                                    </select>
                                </div>
                            </div>
                        </form>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>

        <div class="row">
            <!-- BEGIN col-4 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="form-slider-switcher-1">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Switchery</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div>
                            <p>
                                You can use the predefined javascript variable in <code>/src/js/app.js</code> to create different color theme switchery.
							
                            </p>
                            <label class="form-label mb-2">Switchery Color Theme</label>
                            <div class="d-flex">
                                <div class="me-2">
                                    <input type="checkbox" data-render="switchery" data-theme="blue" checked>
                                </div>
                                <div class="me-2">
                                    <input type="checkbox" data-render="switchery" data-theme="default" checked>
                                </div>
                                <div class="me-2">
                                    <input type="checkbox" data-render="switchery" data-theme="orange" checked>
                                </div>
                                <div class="me-2">
                                    <input type="checkbox" data-render="switchery" data-theme="red" checked>
                                </div>
                                <div class="me-2">
                                    <input type="checkbox" data-render="switchery" data-theme="purple" checked>
                                </div>
                                <div>
                                    <input type="checkbox" data-render="switchery" data-theme="black" checked>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-4 -->
            <!-- BEGIN col-4 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="form-slider-switcher-3">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Switchery State</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <label class="form-label mb-2">Checked &amp; Unchecked Switchery</label>
                        <div class="d-flex mb-3">
                            <div class="d-flex align-items-center me-3">
                                <input type="checkbox" data-render="switchery" data-theme="default" checked>
                                <span class="text-muted ms-2">checked</span>
                            </div>
                            <div class="d-flex align-items-center">
                                <input type="checkbox" data-render="switchery" data-theme="default">
                                <span class="text-muted ms-2">unchecked</span>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-lg-6 mb-3 mb-lg-0">
                                <label class="form-label mb-2">Disabled</label>
                                <div class="mb-3">
                                    <input type="checkbox" data-render="switchery" data-theme="blue" disabled checked>
                                    <span class="text-muted ms-2">checked</span>
                                </div>
                                <div>
                                    <input type="checkbox" data-render="switchery" data-theme="blue" disabled>
                                    <span class="text-muted ms-2">unchecked</span>
                                </div>
                            </div>
                            <div class="col-lg-6">
                                <label class="form-label mb-2">State</label>
                                <div class="mb-3">
                                    <input type="checkbox" data-render="switchery" data-theme="black" data-id="switchery-state" checked>
                                    <a href="#" class="btn btn-xs btn-outline-black ms-2" data-click="check-switchery-state">check state</a>
                                </div>
                                <div>
                                    <input type="checkbox" data-render="switchery" data-theme="blue" data-change="check-switchery-state-text" checked>
                                    <a href="#" class="btn btn-xs btn-primary disabled ms-2" data-id="switchery-state-text">true</a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-4 -->
        </div>

        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="form-validation-1">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Basic Form Validation</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <form class="form-horizontal" data-parsley-validate="true" name="demo-form">
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label" for="fullname">Full Name * :</label>
                                <div class="col-lg-8">
                                    <input class="form-control" type="text" id="fullname" name="fullname" placeholder="Required" data-parsley-required="true">
                                </div>
                            </div>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label" for="email">Email * :</label>
                                <div class="col-lg-8">
                                    <input class="form-control" type="text" id="email" name="email" data-parsley-type="email" placeholder="Email" data-parsley-required="true">
                                </div>
                            </div>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label" for="website">Website :</label>
                                <div class="col-lg-8">
                                    <input class="form-control" type="url" id="website" name="website" data-parsley-type="url" placeholder="url">
                                </div>
                            </div>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label" for="message">Message (20 chars min, 200 max) :</label>
                                <div class="col-lg-8">
                                    <textarea class="form-control" id="message" name="message" rows="4" data-parsley-minlength="20" data-parsley-maxlength="100" placeholder="Range from 20 - 200"></textarea>
                                </div>
                            </div>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label" for="message">Digits :</label>
                                <div class="col-lg-8">
                                    <input class="form-control" type="text" id="digits" name="digits" data-parsley-type="digits" placeholder="Digits">
                                </div>
                            </div>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label" for="message">Number :</label>
                                <div class="col-lg-8">
                                    <input class="form-control" type="text" id="number" name="number" data-parsley-type="number" placeholder="Number">
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="col-lg-4 col-form-label form-label">&nbsp;</label>
                                <div class="col-lg-8">
                                    <button type="submit" class="btn btn-primary">Submit</button>
                                </div>
                            </div>
                        </form>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="form-validation-2">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Extra Validation Field</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <form data-parsley-validate="true">
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label">AlphaNum* :</label>
                                <div class="col-lg-8">
                                    <input class="form-control" type="text" id="alphanum" name="alphanum" data-parsley-type="alphanum" placeholder="Alphanumeric String." data-parsley-required="true">
                                </div>
                            </div>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label">Required Select Box :</label>
                                <div class="col-lg-8">
                                    <select class="form-select" id="select-required" name="selectBox" data-parsley-required="true">
                                        <option value="">Please choose</option>
                                        <option value="foo">Foo</option>
                                        <option value="bar">Bar</option>
                                    </select>
                                </div>
                            </div>
                            <%--<div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label">Required Select Box-1 :</label>
                                <div class="col-lg-8">
                                    <select class="default-select2" id="select-required1" name="selectBox" data-parsley-required="true" >
                                        <option value="">Please choose</option>
                                        <option value="foo">Foo</option>
                                        <option value="bar">Bar</option>
                                    </select>
                                </div>
                            </div>--%>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label">Required Radio Button :</label>
                                <div class="col-lg-8 pt-2">
                                    <div class="form-check">
                                        <input type="radio" class="form-check-input" name="radiorequired" value="foo" id="radioRequired1" data-parsley-required="true">
                                        <label class="form-check-label" for="radioRequired1">Radio Button 1</label>
                                    </div>
                                    <div class="form-check mt-2">
                                        <input type="radio" class="form-check-input" name="radiorequired" id="radioRequired2" value="bar">
                                        <label class="form-check-label" for="radioRequired2">Radio Button 2</label>
                                    </div>
                                    <div class="form-check mt-2">
                                        <input type="radio" class="form-check-input" name="radiorequired" id="radioRequired3" value="key">
                                        <label class="form-check-label" for="radioRequired3">Radio Button 2</label>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label">Check at least 2 checkboxes :</label>
                                <div class="col-lg-8 pt-2">
                                    <div class="form-check">
                                        <input type="checkbox" class="form-check-input" id="mincheck1" name="mincheck[]" data-parsley-mincheck="2" value="foo" required>
                                        <label class="form-check-label" for="mincheck1">Checkbox 1</label>
                                    </div>
                                    <div class="form-check mt-2">
                                        <input type="checkbox" class="form-check-input" id="mincheck2" name="mincheck[]" value="bar">
                                        <label class="form-check-label" for="mincheck2">Checkbox 2</label>
                                    </div>
                                    <div class="form-check mt-2">
                                        <input type="checkbox" class="form-check-input" id="mincheck3" name="mincheck[]" value="baz">
                                        <label class="form-check-label" for="mincheck3">Checkbox 3</label>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group row mb-3">
                                <label class="col-lg-4 col-form-label form-label">Regular Expression :</label>
                                <div class="col-lg-8">
                                    <input class="form-control parsley-validated" type="text" id="data-regexp" data-parsley-pattern="#[A-Fa-f0-9]{6}" placeholder="hexa color code" data-required="true">
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="col-lg-4 col-form-label form-label">&nbsp;</label>
                                <div class="col-lg-8">
                                    <button type="submit" class="btn btn-danger">Validate</button>
                                </div>
                            </div>
                        </form>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Data Tables</h1>
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-2 -->
            <%--<div class="col-xl-2">
					<h5>Combination Include:</h5>
					<ul class="ps-25px mb-3">
						<li>ColReorder</li>
						<li>Buttons</li>
						<li>KeyTable</li>
						<li>Responsive</li>
						<li>RowReorder</li>
						<li>Select</li>
					</ul>
					<p class="mb-20px">
						<a href="http://www.datatables.net/" target="_blank" class="btn btn-dark btn-sm">View Official Website</a>
					</p>
				</div>--%>
            <!-- END col-2 -->
            <!-- BEGIN col-12 -->
            <div class="col-xl-12">
                <div class="panel panel-inverse">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">DataTable - Extension Combination</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <table id="" width="100%" class="data-table-combine table table-striped table-bordered align-middle text-nowrap">
                            <thead>
                                <tr>
                                    <th class="table-active" width="1%"></th>
                                    <th class="table-active" width="1%" data-orderable="false"></th>
                                    <th class="text-nowrap table-active">Rendering engine</th>
                                    <th class="text-nowrap table-active">Browser</th>
                                    <th class="text-nowrap table-active">Platform(s)</th>
                                    <th class="text-nowrap table-active">Engine version</th>
                                    <th class="text-nowrap table-active">CSS grade</th>
                                </tr>
                            </thead>
                            <tbody>

                            </tbody>
                        </table>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-12 -->

        </div>
        <!-- END row -->

        <!-- BEGIN row -->
        <div class="row">

            <!-- BEGIN col-12 -->
            <div class="col-xl-12">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">DataTable - Scroller</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->

                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <table id="" width="100%" class="data-table-scroller table table-striped table-bordered align-middle text-nowrap">
                            <thead>
                                <tr>
                                    <th class="table-active">ID</th>
                                    <th class="table-active">First name</th>
                                    <th class="table-active">Last name</th>
                                    <th class="table-active">ZIP / Post code</th>
                                    <th class="table-active">Country</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">1</td>
                                    <td>Armand</td>
                                    <td>Warren</td>
                                    <td>56045</td>
                                    <td>Taiwan, Province of China</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">2</td>
                                    <td>Xenos</td>
                                    <td>Salas</td>
                                    <td>71090</td>
                                    <td>Liberia</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">3</td>
                                    <td>Virginia</td>
                                    <td>Whitaker</td>
                                    <td>62723</td>
                                    <td>Nicaragua</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">4</td>
                                    <td>Kato</td>
                                    <td>Patrick</td>
                                    <td>97662</td>
                                    <td>Palau</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">5</td>
                                    <td>Penelope</td>
                                    <td>Hensley</td>
                                    <td>76634</td>
                                    <td>Greenland</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">6</td>
                                    <td>Georgia</td>
                                    <td>Erickson</td>
                                    <td>81358</td>
                                    <td>Bolivia</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">7</td>
                                    <td>Shad</td>
                                    <td>Pena</td>
                                    <td>20600</td>
                                    <td>Palestinian Territory, Occupied</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">8</td>
                                    <td>Tanisha</td>
                                    <td>Humphrey</td>
                                    <td>93371</td>
                                    <td>Kenya</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">9</td>
                                    <td>Claire</td>
                                    <td>Espinoza</td>
                                    <td>I8S 2S8</td>
                                    <td>Panama</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">10</td>
                                    <td>Raya</td>
                                    <td>Tucker</td>
                                    <td>O8D 8W7</td>
                                    <td>Botswana</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">11</td>
                                    <td>Otto</td>
                                    <td>Briggs</td>
                                    <td>57590</td>
                                    <td>Anguilla</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">12</td>
                                    <td>Logan</td>
                                    <td>Burt</td>
                                    <td>53041</td>
                                    <td>Venezuela</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">13</td>
                                    <td>Cooper</td>
                                    <td>Pennington</td>
                                    <td>36994</td>
                                    <td>France</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">14</td>
                                    <td>Kristen</td>
                                    <td>Peterson</td>
                                    <td>52917</td>
                                    <td>Sao Tome and Principe</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">15</td>
                                    <td>Jordan</td>
                                    <td>Velasquez</td>
                                    <td>08884</td>
                                    <td>Switzerland</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">16</td>
                                    <td>Zelda</td>
                                    <td>Freeman</td>
                                    <td>F9H 1J9</td>
                                    <td>Holy See (Vatican City State)</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">17</td>
                                    <td>Mary</td>
                                    <td>Pacheco</td>
                                    <td>A7Y 6X9</td>
                                    <td>Niger</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">18</td>
                                    <td>Tiger</td>
                                    <td>Robles</td>
                                    <td>44533</td>
                                    <td>Malaysia</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">19</td>
                                    <td>Zelenia</td>
                                    <td>Buckner</td>
                                    <td>Q8N 6E5</td>
                                    <td>Malawi</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">20</td>
                                    <td>Coby</td>
                                    <td>Johnston</td>
                                    <td>N6I 2O9</td>
                                    <td>Rwanda</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">21</td>
                                    <td>Gillian</td>
                                    <td>Strickland</td>
                                    <td>12258</td>
                                    <td>Cook Islands</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">22</td>
                                    <td>Alfreda</td>
                                    <td>Mcbride</td>
                                    <td>K5A 3B6</td>
                                    <td>Nigeria</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">23</td>
                                    <td>Laith</td>
                                    <td>Ford</td>
                                    <td>19072</td>
                                    <td>Czech Republic</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">24</td>
                                    <td>Autumn</td>
                                    <td>Barton</td>
                                    <td>U9D 9F4</td>
                                    <td>Angola</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">25</td>
                                    <td>Nadine</td>
                                    <td>Britt</td>
                                    <td>G4U 8L0</td>
                                    <td>Liechtenstein</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">26</td>
                                    <td>Xaviera</td>
                                    <td>Hart</td>
                                    <td>T1N 7D2</td>
                                    <td>Mali</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">27</td>
                                    <td>Neil</td>
                                    <td>Page</td>
                                    <td>T3E 9F4</td>
                                    <td>Korea</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">28</td>
                                    <td>Rose</td>
                                    <td>French</td>
                                    <td>B7T 8M2</td>
                                    <td>French Polynesia</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">29</td>
                                    <td>Alyssa</td>
                                    <td>Poole</td>
                                    <td>S1L 2T5</td>
                                    <td>Yemen</td>
                                </tr>
                                <tr>
                                    <td class="dt-type-numeric dtr-control sorting_1" tabindex="0">30</td>
                                    <td>Chantale</td>
                                    <td>Lynch</td>
                                    <td>97316</td>
                                    <td>United States</td>
                                </tr>

                            </tbody>
                        </table>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-12 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Handsontable</h1>
        <h4>handsontable All Functionality Columns</h4>
        <div class="divtable overflow-auto ">
            <div id="handsontable" class=""></div>
        </div>
        <h4>handsontable With Menu Columns</h4>
        <div class="divtable overflow-auto ">
            <div id="handsontableColumnsWithMenuexample" class=""></div>
        </div>
        <h4>handsontable With Menu Columns Show Filter Items Only</h4>
        <div class="divtable overflow-auto ">
            <div id="handsontableColumnsShowFilterItemsOnlyexample" class=""></div>
        </div>
        <h4>handsontable With Menu Columns search In Columns</h4>
        <div class="divtable overflow-auto ">
            <div id="handsontableColumnssearchInColumnsexample" class=""></div>
        </div>
        <h4>handsontable OnColumn Search example</h4>
        <div class="divtable overflow-auto ">
            <div id="handsontableOnColumnSearchexample" class=""></div>
        </div>
        <h4>handsontable With Menu Columns search By Columns</h4>
        <div class="controlsQuickFilter">
            <div class="row row-cols-lg-auto g-3 align-items-center">
                <div class="col-12">
                    <select name="columns" id="columns" class="default-select2 form-control w-100">
                        <option value="" selected="selected">All Columns</option>
                        <option value="0">Brand</option>
                        <option value="1">Model</option>
                        <option value="2">Price</option>
                        <option value="3">Date</option>
                        <option value="4">Time</option>
                        <option value="5">In stock</option>
                    </select>
                </div>
                <div class="col-12">
                    <div class="group controlsQuickFilter">
                        <input id="filterField" type="text" class="form-control" placeholder="Filter">
                    </div>
                </div>
                <div class="col-12">
                </div>
                <input type="button" id="clearFilter" class="btn btn-primary w-100px me-5px" value="Clear" />
            </div>
        </div>
        <div class="divtable overflow-auto w-100">
            <div id="hotTable"></div>
            <%--<div id="handsontableColumnssearchInColumnsexample" class=""></div>--%>
        </div>


        <h4>handsontable Sort Columns</h4>
        <div class="divtable overflow-auto">
            <div id="exampleSortDifferentTypes"></div>
        </div>
        <h4>handsontable Murge Columns</h4>
        <div class="divtable overflow-auto">
            <div id="handsontableMurgeColumnsexample"></div>
        </div>
        <div class="divtable overflow-auto">
            <div id="handsontableMurgeColumnsexample1"></div>
        </div>
        <h4>handsontable Freeze Columns</h4>
        <div class="">
            <div id="handsontableFreezeColumnsexample"></div>
            <div class="pages pagination pagination-sm mb-3"></div>
        </div>
        <%--    <div class="">
    <div id="handsontableFreezeWithOncolumnSearchsexample"></div>
    <div class="pages1 pagination pagination-sm mb-3"></div>
</div>--%>
        <h4>Set the column width in an array with Readonly</h4>
        <div class="divtable overflow-auto">
            <div id="handsontableColumnsWidthexample"></div>
        </div>
        <h4>Handson Table cell Range Selection</h4>
        <div class="divtable overflow-auto">
            <select id="selectOption">
                <option>Single selection</option>
                <option>Range selection</option>
                <option selected="selected">Multiple ranges selection</option>
            </select>
            <div id="HandsonTableCellRangeSelectionexample"></div>
        </div>

        <h4>handsontable HandsonTable GetData For Selected Feild example</h4>
        <div class="divtable overflow-auto">
            <div class="controls">
                <input type="button" id="getButton" value="Get data" />
            </div>
            <output class="console" id="output">Here you will see the log</output>
            <!-- Create the Handsontable container -->
            <div id="handsontableHandsonTableGetDataForSelectedFeildexample" style="width: 600px; height: 320px;"></div>
        </div>


        <h4>handsontable Merg Cells example</h4>
        <div class="divtable overflow-auto">
            <div id="handsontableMergCellsexample"></div>
        </div>
        <h5>handsontable Merg Cells With Alignment example</h5>
        <div class="divtable overflow-auto">
            <div id="handsontableMergCellsexample1"></div>
        </div>
        <h5>Handson Table Caluclation Formulas example</h5>
        <div class="divtable overflow-auto">
            <div id="handsontableCellCaluclationsexample"></div>
        </div>
        <div class="row">
            <div class="col-6">
                <h3 class="demo-preview">Sheet 1</h3>
                <div id="CellCaluclationsexample1"></div>
            </div>
            <div class="col-6">
                <h3 class="demo-preview">Sheet 2</h3>
                <div id="CellCaluclationsexample2"></div>
            </div>
        </div>
        <div class="">
            <hr />
            <h2 class="demo-preview">Handson Table Available cell types</h2>
            <table class="table table-bordered table-responsive">
                <thead class="table-active">
                    <tr>
                        <td>Function</td>
                        <td>Cell Type</td>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>"autocomplete"</td>
                        <td>Handsontable.cellTypes.autocomplete</td>
                    </tr>
                    <tr>
                        <td>"checkbox"</td>
                        <td>Handsontable.cellTypes.checkbox</td>
                    </tr>
                    <tr>
                        <td>"date"</td>
                        <td>Handsontable.cellTypes.date</td>
                    </tr>
                    <tr>
                        <td>"dropdown"</td>
                        <td>Handsontable.cellTypes.dropdown</td>
                    </tr>
                    <tr>
                        <td>"handsontable"</td>
                        <td>Handsontable.cellTypes.handsontable</td>
                    </tr>
                    <tr>
                        <td>"numeric"</td>
                        <td>Handsontable.cellTypes.numeric</td>
                    </tr>
                    <tr>
                        <td>"password"</td>
                        <td>Handsontable.cellTypes.password</td>
                    </tr>
                    <tr>
                        <td>"select"</td>
                        <td>Handsontable.cellTypes.select</td>
                    </tr>
                    <tr>
                        <td>"time"</td>
                        <td>Handsontable.cellTypes.time</td>
                    </tr>
                    <tr>
                        <td>"text"</td>
                        <td>Handsontable.cellTypes.text</td>
                    </tr>
                </tbody>
            </table>
        </div>
        <hr />
        <h1>General UI Elements</h1>
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-general-1">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Alerts</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="alert alert-success alert-dismissible fade show mb-0">
                            <strong>Success!</strong>
                            This is a success alert with <a href="#" class="alert-link">an example link</a>.
							
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->


                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-general-4">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Badges <span class="badge bg-success ms-1">NEW</span></h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="row fs-14px">
                            <div class="col-md-8">
                                <div class="mb-3px">
                                    <span class="badge bg-danger">Danger</span>
                                    <span class="badge bg-warning">Warning</span>
                                    <span class="badge bg-yellow text-black">Yellow</span>
                                    <span class="badge bg-lime">Lime</span>
                                    <span class="badge bg-green">Green</span>
                                    <span class="badge bg-success">Success</span>
                                </div>
                                <div class="mb-3px">
                                    <span class="badge bg-primary">Primary</span>
                                    <span class="badge bg-info">Info</span>
                                    <span class="badge bg-purple">Purple</span>
                                    <span class="badge bg-indigo">Indigo</span>
                                    <span class="badge bg-dark">Dark</span>
                                </div>
                                <div class="">
                                    <span class="badge bg-pink">Pink</span>
                                    <span class="badge bg-secondary">Secondary</span>
                                    <span class="badge bg-default text-gray-900">Default</span>
                                    <span class="badge bg-light text-dark">Light</span>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="mb-3px">
                                    <span class="badge bg-dark rounded-pill">Badge pill</span>
                                </div>
                                <div>
                                    <span class="badge bg-secondary rounded-0">Badge square</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-general-6">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Progress bar</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-md-6 mb-3 mb-md-0">
                                <div class="progress mb-2">
                                    <div class="progress-bar fs-10px fw-bold" style="width: 80%">Basic</div>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar bg-warning progress-bar-striped fs-10px fw-bold" style="width: 80%">Striped</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="progress rounded-pill mb-2">
                                    <div class="progress-bar bg-indigo progress-bar-striped progress-bar-animated rounded-pill fs-10px fw-bold" style="width: 80%">Animated</div>
                                </div>
                                <div class="progress rounded-pill">
                                    <div class="progress-bar bg-dark fs-10px fw-bold" style="width: 25%">Stacked</div>
                                    <div class="progress-bar bg-grey fs-10px fw-bold" style="width: 25%">Stacked</div>
                                    <div class="progress-bar bg-lime fs-10px fw-bold" style="width: 25%">Stacked</div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->

                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-general-3">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Notes</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="note alert-primary mb-2">
                            <div class="note-icon"><i class="fab fa-facebook-f"></i></div>
                            <div class="note-content">
                                <h4><b>Note with icon!</b></h4>
                                <p>
                                    Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
										Maecenas id gravida libero. Etiam semper id sem a ultricies.
								
                                </p>
                            </div>
                        </div>
                        <div class="note alert-warning note-with-end-icon mb-2">
                            <div class="note-content text-end">
                                <h4><b>Note with end icon!</b></h4>
                                <p>
                                    Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
										Maecenas id gravida libero. Etiam semper id sem a ultricies.
								
                                </p>
                            </div>
                            <div class="note-icon"><i class="fa fa-lightbulb"></i></div>
                        </div>
                        <div class="note alert-gray-500 mb-0">
                            <div class="note-content">
                                <h4><b>Note without icon!</b></h4>
                                <p>
                                    Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
										Maecenas id gravida libero. Etiam semper id sem a ultricies.
								
                                </p>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->

            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-general-2">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Alerts Color <span class="badge bg-success ms-1">NEW</span></h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="row gx-2">
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-primary alert-dismissible fade show h-100 mb-0">
                                    Primary alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-info alert-dismissible fade show h-100 mb-0">
                                    Info alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-purple alert-dismissible fade show h-100 mb-0">
                                    Purple alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-indigo alert-dismissible fade show h-100 mb-0">
                                    Indigo alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-success alert-dismissible fade show h-100 mb-0">
                                    Success alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-green alert-dismissible fade show h-100 mb-0">
                                    Green alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-lime alert-dismissible fade show h-100 mb-0">
                                    Lime alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-warning alert-dismissible fade show h-100 mb-0">
                                    Warning alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-yellow alert-dismissible fade show h-100 mb-0">
                                    Yellow alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-danger alert-dismissible fade show h-100 mb-0">
                                    Danger alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-pink alert-dismissible fade show h-100 mb-0">
                                    Pink alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-dark alert-dismissible fade show h-100 mb-0">
                                    Dark alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-secondary alert-dismissible fade show h-100 mb-0">
                                    Secondary alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                            <div class="col-md-4 pb-2">
                                <div class="alert alert-light alert-dismissible fade show h-100 mb-0">
                                    Light alert with <a href="#" class="alert-link">an example link</a>.
							
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>

                <!-- END panel -->

                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-general-5">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Pagination</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div>
                            <div class="pagination pagination-lg mb-2">
                                <div class="page-item disabled"><a href="#" class="page-link">&laquo;</a></div>
                                <div class="page-item active"><a href="#" class="page-link">1</a></div>
                                <div class="page-item"><a href="#" class="page-link">2</a></div>
                                <div class="page-item"><a href="#" class="page-link">3</a></div>
                                <div class="page-item"><a href="#" class="page-link">4</a></div>
                                <div class="page-item"><a href="#" class="page-link">5</a></div>
                                <div class="page-item"><a href="#" class="page-link">&raquo;</a></div>
                            </div>
                        </div>
                        <div>
                            <ul class="pagination mb-2">
                                <div class="page-item disabled"><a href="#" class="page-link">&laquo;</a></div>
                                <div class="page-item active"><a href="#" class="page-link">1</a></div>
                                <div class="page-item"><a href="#" class="page-link">2</a></div>
                                <div class="page-item"><a href="#" class="page-link">3</a></div>
                                <div class="page-item"><a href="#" class="page-link">4</a></div>
                                <div class="page-item"><a href="#" class="page-link">5</a></div>
                                <div class="page-item"><a href="#" class="page-link">&raquo;</a></div>
                            </ul>
                        </div>
                        <div>
                            <div class="pagination pagination-sm mb-3">
                                <div class="page-item disabled"><a href="#" class="page-link">&laquo;</a></div>
                                <div class="page-item active"><a href="#" class="page-link">1</a></div>
                                <div class="page-item"><a href="#" class="page-link">2</a></div>
                                <div class="page-item"><a href="#" class="page-link">3</a></div>
                                <div class="page-item"><a href="#" class="page-link">4</a></div>
                                <div class="page-item"><a href="#" class="page-link">5</a></div>
                                <div class="page-item"><a href="#" class="page-link">&raquo;</a></div>
                            </div>
                        </div>
                        <div class="pagination mb-2">
                            <div class="page-item ms-auto"><a href="#" class="page-link rounded-pill px-3">Previous</a></div>
                            <div class="page-item me-auto"><a href="#" class="page-link rounded-pill px-3">Next</a></div>
                        </div>
                        <div class="pagination">
                            <div class="page-item disabled"><a href="#" class="page-link rounded-pill px-3">&larr; Older</a></div>
                            <div class="page-item ms-auto"><a href="#" class="page-link rounded-pill px-3">Newer &rarr;</a></div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->


            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Typography</h1>
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-1">
                    <div class="panel-heading">
                        <h4 class="panel-title">Headings</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <h1>h1. Heading 1</h1>
                        <h2>h2. Heading 2</h2>
                        <h3>h3. Heading 3</h3>
                        <h4>h4. Heading 4</h4>
                        <h5>h5. Heading 5</h5>
                        <h6>h6. Heading 6</h6>
                    </div>
                </div>
                <!-- END panel -->

                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-2">
                    <div class="panel-heading">
                        <h4 class="panel-title">small, semiBold, Bold, Italic</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body text-body">
                        <div class="row fs-14px">
                            <div class="col-md-6">
                                <div class="fs-12px"><small>This line of text is meant to be treated as fine print.</small></div>
                                <div><em>rendered as italicized text</em></div>
                            </div>
                            <div class="col-md-6">
                                <div><span class="semi-bold">rendered as semi bold text</span></div>
                                <div><strong>rendered as bold text</strong></div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-3">
                    <div class="panel-heading">
                        <h4 class="panel-title">Alignment Classes</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body text-body">
                        <p class="text-star">Left aligned text.</p>
                        <p class="text-center">Center aligned text.</p>
                        <p class="text-end">Right aligned text.</p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-4">
                    <div class="panel-heading">
                        <h4 class="panel-title">Emphasis classes</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p class="text-muted">Fusce dapibus, tellus ac cursus commodo, tortor mauris nibh.</p>
                        <p class="text-warning">Etiam porta sem malesuada magna mollis euismod.</p>
                        <p class="text-danger">Donec ullamcorper nulla non metus auctor fringilla.</p>
                        <p class="text-info">Aenean eu leo quam. Pellentesque ornare sem lacinia quam venenatis.</p>
                        <p class="text-success mb-0">Duis mollis, est non commodo luctus, nisi erat porttitor ligula.</p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-5">
                    <div class="panel-heading">
                        <h4 class="panel-title">Unordered List</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body text-body">
                        <ul>
                            <li>Lorem ipsum dolor sit amet</li>
                            <li>Consectetur adipiscing elit</li>
                            <li>Nulla volutpat aliquam velit
								
                                <ul>
                                    <li>Phasellus iaculis neque</li>
                                    <li>Purus sodales ultricies</li>
                                </ul>
                            </li>
                            <li>Faucibus porta lacus fringilla vel</li>
                        </ul>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-6">
                    <div class="panel-heading">
                        <h4 class="panel-title">Ordered List</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body text-body">
                        <ol>
                            <li>Lorem ipsum dolor sit amet</li>
                            <li>Consectetur adipiscing elit</li>
                            <li>Integer molestie lorem at massa</li>
                            <li>Facilisis in pretium nisl aliquet</li>
                            <li>Nulla volutpat aliquam velit</li>
                            <li>Faucibus porta lacus fringilla vel</li>
                            <li>Aenean sit amet erat nunc</li>
                            <li>Eget porttitor lorem</li>
                        </ol>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-7">
                    <div class="panel-heading">
                        <h4 class="panel-title">Unstyled &amp; Inline List Classes</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body text-body">
                        <ul class="list-unstyled">
                            <li>Lorem ipsum dolor sit amet</li>
                            <li>Consectetur adipiscing elit</li>
                            <li>Integer molestie lorem at massa</li>
                            <li>Facilisis in pretium nisl aliquet</li>
                            <li>Nulla volutpat aliquam velit</li>
                        </ul>
                        <hr class="my-3">
                        <ul class="list-inline">
                            <li class="list-inline-item">Lorem ipsum dolor sit amet</li>
                            <li class="list-inline-item">Consectetur adipiscing elit</li>
                            <li class="list-inline-item">Integer molestie lorem at massa</li>
                        </ul>
                    </div>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-8">
                    <div class="panel-heading">
                        <h4 class="panel-title">Body Copy</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p>
                            Quis risus eget urna mollis ornare vel eu leo. Cum sociis natoque penatibus et magnis dis parturient montes, 
								nascetur ridiculus mus. Nullam id dolor id nibh ultricies vehicula.
						
                        </p>
                        <p>
                            Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec ullamcorper nulla non metus
								auctor fringilla. 
						
                        </p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-9">
                    <div class="panel-heading">
                        <h4 class="panel-title">Lead body copy</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p class="lead">
                            Vivamus sagittis lacus vel augue laoreet rutrum faucibus dolor auctor. Duis mollis, est non commodo luctus.
						
                        </p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-10">
                    <div class="panel-heading">
                        <h4 class="panel-title">Abbreviation</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p>
                            An abbreviation of the word attribute is 
                            <abbr title="attribute">attr</abbr>
                        </p>
                        <p>
                            <abbr title="HyperText Markup Language" class="initialism">HTML</abbr>
                            is the best thing since sliced bread.
                        </p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-11">
                    <div class="panel-heading">
                        <h4 class="panel-title">Addresses</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <address>
                            <strong>Twitter, Inc.</strong><br>
                            795 Folsom Ave, Suite 600<br>
                            San Francisco, CA 94107<br>
                            <abbr title="Phone">P:</abbr>
                            (123) 456-7890
						
                        </address>
                        <address>
                            <strong>Full Name</strong><br>
                            <a href="mailto:#">first.last@example.com</a>

                        </address>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-12">
                    <div class="panel-heading">
                        <h4 class="panel-title">Blockquote</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <blockquote class="blockquote">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer posuere erat a ante.</p>
                            <footer class="blockquote-footer">Someone famous <cite title="Source Title">Source Title</cite></footer>
                        </blockquote>
                        <blockquote class="blockquote text-end">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer posuere erat a ante.</p>
                            <footer class="blockquote-footer">Someone famous <cite title="Source Title">Source Title</cite></footer>
                        </blockquote>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-13">
                    <div class="panel-heading">
                        <h4 class="panel-title">Description List</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <dl>
                            <dt class="text-body">Description lists</dt>
                            <dd>A description list is perfect for defining terms.</dd>
                            <dt class="text-body mt-10px">Euismod</dt>
                            <dd>Vestibulum id ligula porta felis euismod semper eget lacinia odio sem nec elit.</dd>
                            <dd>Donec id elit non mi porta gravida at eget metus.</dd>
                            <dt class="text-body mt-10px">Malesuada porta</dt>
                            <dd>Etiam porta sem malesuada magna mollis euismod.</dd>
                        </dl>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-typography-14">
                    <div class="panel-heading">
                        <h4 class="panel-title">Horizontal Description List</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <dl class="row">
                            <dt class="col-md-3">Description lists</dt>
                            <dd class="col-md-9">A description list is perfect for defining terms.</dd>
                            <dt class="col-md-3">Euismod</dt>
                            <dd class="col-md-9">Vestibulum id ligula porta felis euismod semper eget lacinia odio sem nec elit.</dd>
                            <dt class="col-md-3">Malesuada porta</dt>
                            <dd class="col-md-9">Etiam porta sem malesuada magna mollis euismod.</dd>
                        </dl>
                    </div>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Tabs &amp; Accordions</h1>
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN nav-tabs -->
                <ul class="nav nav-tabs">
                    <li class="nav-item">
                        <a href="#default-tab-1" data-bs-toggle="tab" class="nav-link active">
                            <span class="d-sm-none">Tab 1</span>
                            <span class="d-sm-block d-none">Default Tab 1</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#default-tab-2" data-bs-toggle="tab" class="nav-link">
                            <span class="d-sm-none">Tab 2</span>
                            <span class="d-sm-block d-none">Default Tab 2</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#default-tab-3" data-bs-toggle="tab" class="nav-link">
                            <span class="d-sm-none">Tab 3</span>
                            <span class="d-sm-block d-none">Default Tab 3</span>
                        </a>
                    </li>
                </ul>
                <!-- END nav-tabs -->
                <!-- BEGIN tab-content -->
                <div class="tab-content panel rounded-0 p-3 m-0">
                    <!-- BEGIN tab-pane -->
                    <div class="tab-pane fade active show" id="default-tab-1">
                        <h3 class="mt-10px"><i class="fa fa-cog"></i>Lorem ipsum dolor sit amet</h3>
                        <p>
                            Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
								Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
								est diam sagittis orci, a ornare nisi quam elementum tortor. Proin interdum ante porta est convallis 
								dapibus dictum in nibh. Aenean quis massa congue metus mollis fermentum eget et tellus. 
								Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, nec eleifend orci eros id lectus.
						
                        </p>
                        <p class="text-end mb-0">
                            <a href="#" class="btn btn-white me-5px">Default</a>
                            <a href="#" class="btn btn-primary">Primary</a>
                        </p>
                    </div>
                    <!-- END tab-pane -->
                    <!-- BEGIN tab-pane -->
                    <div class="tab-pane fade" id="default-tab-2">
                        <blockquote class="blockquote">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit.</p>
                        </blockquote>
                        <figcaption class="blockquote-footer">Someone famous in <cite title="Source Title">Source Title</cite>
                        </figcaption>
                        <h4>Lorem ipsum dolor sit amet</h4>
                        <p>
                            Nullam ac sapien justo. Nam augue mauris, malesuada non magna sed, feugiat blandit ligula. 
								In tristique tincidunt purus id iaculis. Pellentesque volutpat tortor a mauris convallis, 
								sit amet scelerisque lectus adipiscing.
						
                        </p>
                    </div>
                    <!-- END tab-pane -->
                    <!-- BEGIN tab-pane -->
                    <div class="tab-pane fade" id="default-tab-3">
                        <p>
                            <span class="fa-stack fa-4x float-start me-10px">
                                <i class="fa fa-square fa-stack-2x"></i>
                                <i class="fab fa-twitter text-white fa-stack-1x"></i>
                            </span>
                            Praesent tincidunt nulla ut elit vestibulum viverra. Sed placerat magna eget eros accumsan elementum. 
								Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam quis lobortis neque. 
								Maecenas justo odio, bibendum fringilla quam nec, commodo rutrum quam. 
								Donec cursus erat in lacus congue sodales. Nunc bibendum id augue sit amet placerat. 
								Quisque et quam id felis tempus volutpat at at diam. Vivamus ac diam turpis.Sed at lacinia augue. 
								Nulla facilisi. Fusce at erat suscipit, dapibus elit quis, luctus nulla. 
								Quisque adipiscing dui nec orci fermentum blandit.
								Sed at lacinia augue. Nulla facilisi. Fusce at erat suscipit, dapibus elit quis, luctus nulla. 
								Quisque adipiscing dui nec orci fermentum blandit.
						
                        </p>
                    </div>
                    <!-- END tab-pane -->
                </div>
                <!-- END tab-content -->
                <br />
                <!-- BEGIN nav-pills -->
                <ul class="nav nav-pills mb-2">
                    <li class="nav-item">
                        <a href="#nav-pills-tab-1" data-bs-toggle="tab" class="nav-link active">
                            <span class="d-sm-none">Pills 1</span>
                            <span class="d-sm-block d-none">Pills Tab 1</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#nav-pills-tab-2" data-bs-toggle="tab" class="nav-link">
                            <span class="d-sm-none">Pills 2</span>
                            <span class="d-sm-block d-none">Pills Tab 2</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#nav-pills-tab-3" data-bs-toggle="tab" class="nav-link">
                            <span class="d-sm-none">Pills 3</span>
                            <span class="d-sm-block d-none">Pills Tab 3</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#nav-pills-tab-4" data-bs-toggle="tab" class="nav-link">
                            <span class="d-sm-none">Pills 4</span>
                            <span class="d-sm-block d-none">Pills Tab 4</span>
                        </a>
                    </li>
                </ul>
                <!-- END nav-pills -->
                <!-- BEGIN tab-content -->
                <div class="tab-content p-3 rounded-top panel rounded-0 m-0">
                    <!-- BEGIN tab-pane -->
                    <div class="tab-pane fade active show" id="nav-pills-tab-1">
                        <h3 class="mt-10px">Nav Pills Tab 1</h3>
                        <p>
                            Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
								Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
								est diam sagittis orci, a ornare nisi quam elementum tortor. 
								Proin interdum ante porta est convallis dapibus dictum in nibh. 
								Aenean quis massa congue metus mollis fermentum eget et tellus. 
								Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
								nec eleifend orci eros id lectus.
						
                        </p>
                    </div>
                    <!-- END tab-pane -->
                    <!-- BEGIN tab-pane -->
                    <div class="tab-pane fade" id="nav-pills-tab-2">
                        <h3 class="mt-10px">Nav Pills Tab 2</h3>
                        <p>
                            Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
								Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
								est diam sagittis orci, a ornare nisi quam elementum tortor. 
								Proin interdum ante porta est convallis dapibus dictum in nibh. 
								Aenean quis massa congue metus mollis fermentum eget et tellus. 
								Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
								nec eleifend orci eros id lectus.
						
                        </p>
                    </div>
                    <!-- END tab-pane -->
                    <!-- BEGIN tab-pane -->
                    <div class="tab-pane fade" id="nav-pills-tab-3">
                        <h3 class="mt-10px">Nav Pills Tab 3</h3>
                        <p>
                            Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
								Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
								est diam sagittis orci, a ornare nisi quam elementum tortor. 
								Proin interdum ante porta est convallis dapibus dictum in nibh. 
								Aenean quis massa congue metus mollis fermentum eget et tellus. 
								Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
								nec eleifend orci eros id lectus.
						
                        </p>
                    </div>
                    <!-- END tab-pane -->
                    <!-- BEGIN tab-pane -->
                    <div class="tab-pane fade" id="nav-pills-tab-4">
                        <h3 class="mt-10px">Nav Pills Tab 4</h3>
                        <p>
                            Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
								Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
								est diam sagittis orci, a ornare nisi quam elementum tortor. 
								Proin interdum ante porta est convallis dapibus dictum in nibh. 
								Aenean quis massa congue metus mollis fermentum eget et tellus. 
								Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
								nec eleifend orci eros id lectus.
						
                        </p>
                    </div>
                    <!-- END tab-pane -->
                </div>
                <!-- END tab-content -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN #accordion -->
                <div class="accordion" id="accordion">
                    <div class="accordion-item border-0">
                        <div class="accordion-header" id="headingOne">
                            <button class="accordion-button bg-gray-900 text-white px-3 py-10px pointer-cursor" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne">
                                <i class="fa fa-circle fa-fw text-blue me-2 fs-8px"></i>Collapsible Group Item #1
							
                            </button>
                        </div>
                        <div id="collapseOne" class="accordion-collapse collapse show" data-bs-parent="#accordion">
                            <div class="accordion-body bg-gray-800 text-white">
                                Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
							
                            </div>
                        </div>
                    </div>
                    <div class="accordion-item border-0">
                        <div class="accordion-header" id="headingTwo">
                            <button class="accordion-button bg-gray-900 text-white px-3 pt-10px pb-10px pointer-cursor collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo">
                                <i class="fa fa-circle fa-fw text-indigo me-2 fs-8px"></i>Collapsible Group Item #2
							
                            </button>
                        </div>
                        <div id="collapseTwo" class="accordion-collapse collapse" data-bs-parent="#accordion">
                            <div class="accordion-body bg-gray-800 text-white">
                                Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
							
                            </div>
                        </div>
                    </div>
                    <div class="accordion-item border-0">
                        <div class="accordion-header" id="headingThree">
                            <button class="accordion-button bg-gray-900 text-white px-3 pt-10px pb-10px pointer-cursor collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree">
                                <i class="fa fa-circle fa-fw text-teal me-2 fs-8px"></i>Collapsible Group Item #3
							
                            </button>
                        </div>
                        <div id="collapseThree" class="accordion-collapse collapse" data-bs-parent="#accordion">
                            <div class="accordion-body bg-gray-800 text-white">
                                Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
							
                            </div>
                        </div>
                    </div>
                    <div class="accordion-item border-0">
                        <div class="accordion-header" id="headingFour">
                            <button class="accordion-button bg-gray-900 text-white px-3 pt-10px pb-10px pointer-cursor collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFour">
                                <i class="fa fa-circle fa-fw text-info me-2 fs-8px"></i>Collapsible Group Item #4
							
                            </button>
                        </div>
                        <div id="collapseFour" class="accordion-collapse collapse" data-bs-parent="#accordion">
                            <div class="accordion-body bg-gray-800 text-white">
                                Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
							
                            </div>
                        </div>
                    </div>
                    <div class="accordion-item border-0">
                        <div class="accordion-header" id="headingFive">
                            <button class="accordion-button bg-gray-900 text-white px-3 pt-10px pb-10px pointer-cursor collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFive">
                                <i class="fa fa-circle fa-fw text-warning me-2 fs-8px"></i>Collapsible Group Item #5
							
                            </button>
                        </div>
                        <div id="collapseFive" class="accordion-collapse collapse" data-bs-parent="#accordion">
                            <div class="accordion-body bg-gray-800 text-white">
                                Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
							
                            </div>
                        </div>
                    </div>
                    <div class="accordion-item border-0">
                        <div class="accordion-header" id="headingSix">
                            <button class="accordion-button bg-gray-900 text-white px-3 pt-10px pb-10px pointer-cursor collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseSix">
                                <i class="fa fa-circle fa-fw text-danger me-2 fs-8px"></i>Collapsible Group Item #6
							
                            </button>
                        </div>
                        <div id="collapseSix" class="accordion-collapse collapse" data-bs-parent="#accordion">
                            <div class="accordion-body bg-gray-800 text-white">
                                Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
							
                            </div>
                        </div>
                    </div>
                    <div class="accordion-item border-0">
                        <div class="accordion-header" id="headingSeven">
                            <button class="accordion-button bg-gray-900 text-white px-3 pt-10px pb-10px pointer-cursor collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseSeven">
                                <i class="fa fa-circle fa-fw text-muted me-2 fs-8px"></i>Collapsible Group Item #7
							
                            </button>
                        </div>
                        <div id="collapseSeven" class="accordion-collapse collapse" data-bs-parent="#accordion">
                            <div class="accordion-body bg-gray-800 text-white">
                                Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
							
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END #accordion -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Unlimited Nav Tabs</h1>
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-12 -->
            <div class="col-xl-12">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse panel-with-tabs" data-sortable-id="ui-unlimited-tabs-1">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading p-0">
                        <!-- BEGIN nav-tabs -->
                        <div class="tab-overflow">
                            <ul class="nav nav-tabs nav-tabs-inverse">
                                <li class="nav-item prev-button"><a href="#" data-click="prev-tab" class="nav-link text-primary"><i class="fa fa-arrow-left"></i></a></li>
                                <li class="nav-item"><a href="#nav-tab-1" data-bs-toggle="tab" class="nav-link active">Nav Tab 1</a></li>
                                <li class="nav-item"><a href="#nav-tab-2" data-bs-toggle="tab" class="nav-link">Nav Tab 2</a></li>
                                <li class="nav-item"><a href="#nav-tab-3" data-bs-toggle="tab" class="nav-link">Nav Tab 3</a></li>
                                <li class="nav-item"><a href="#nav-tab-4" data-bs-toggle="tab" class="nav-link">Nav Tab 4</a></li>
                                <li class="nav-item"><a href="#nav-tab-5" data-bs-toggle="tab" class="nav-link">Nav Tab 5</a></li>
                                <li class="nav-item"><a href="#nav-tab-6" data-bs-toggle="tab" class="nav-link">Nav Tab 6</a></li>
                                <li class="nav-item"><a href="#nav-tab-7" data-bs-toggle="tab" class="nav-link">Nav Tab 7</a></li>
                                <li class="nav-item"><a href="#nav-tab-8" data-bs-toggle="tab" class="nav-link">Nav Tab 8</a></li>
                                <li class="nav-item"><a href="#nav-tab-9" data-bs-toggle="tab" class="nav-link">Nav Tab 9</a></li>
                                <li class="nav-item"><a href="#nav-tab-10" data-bs-toggle="tab" class="nav-link">Nav Tab 10</a></li>
                                <li class="nav-item"><a href="#nav-tab-11" data-bs-toggle="tab" class="nav-link">Nav Tab 11</a></li>
                                <li class="nav-item"><a href="#nav-tab-12" data-bs-toggle="tab" class="nav-link">Nav Tab 12</a></li>
                                <li class="nav-item"><a href="#nav-tab-13" data-bs-toggle="tab" class="nav-link">Nav Tab 13</a></li>
                                <li class="nav-item"><a href="#nav-tab-14" data-bs-toggle="tab" class="nav-link">Nav Tab 14</a></li>
                                <li class="nav-item"><a href="#nav-tab-15" data-bs-toggle="tab" class="nav-link">Nav Tab 15</a></li>
                                <li class="nav-item next-button"><a href="#" data-click="next-tab" class="nav-link text-primary"><i class="fa fa-arrow-right"></i></a></li>
                            </ul>
                        </div>
                        <!-- END nav-tabs -->
                        <div class="panel-heading-btn me-2 ms-2 d-flex">
                            <a href="#" class="btn btn-xs btn-icon btn-circle btn-secondary" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN tab-content -->
                    <div class="panel-body tab-content">
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade active show" id="nav-tab-1">
                            <h3 class="mt-10px">Nav Tab 1</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-2">
                            <h3 class="mt-10px">Nav Tab 2</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-3">
                            <h3 class="mt-10px">Nav Tab 3</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-4">
                            <h3 class="mt-10px">Nav Tab 4</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-5">
                            <h3 class="mt-10px">Nav Tab 5</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-6">
                            <h3 class="mt-10px">Nav Tab 6</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-7">
                            <h3 class="mt-10px">Nav Tab 7</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-8">
                            <h3 class="mt-10px">Nav Tab 8</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-9">
                            <h3 class="mt-10px">Nav Tab 9</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-10">
                            <h3 class="mt-10px">Nav Tab 10</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-11">
                            <h3 class="mt-10px">Nav Tab 11</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-12">
                            <h3 class="mt-10px">Nav Tab 12</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-13">
                            <h3 class="mt-10px">Nav Tab 13</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-14">
                            <h3 class="mt-10px">Nav Tab 14</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-15">
                            <h3 class="mt-10px">Nav Tab 15</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-16">
                            <h3 class="mt-10px">Nav Tab 16</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-17">
                            <h3 class="mt-10px">Nav Tab 17</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-18">
                            <h3 class="mt-10px">Nav Tab 18</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-19">
                            <h3 class="mt-10px">Nav Tab 19</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                        <!-- BEGIN tab-pane -->
                        <div class="tab-pane fade" id="nav-tab-20">
                            <h3 class="mt-10px">Nav Tab 20</h3>
                            <p>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
									Integer ac dui eu felis hendrerit lobortis. Phasellus elementum, nibh eget adipiscing porttitor, 
									est diam sagittis orci, a ornare nisi quam elementum tortor. 
									Proin interdum ante porta est convallis dapibus dictum in nibh. 
									Aenean quis massa congue metus mollis fermentum eget et tellus. 
									Aenean tincidunt, mauris ut dignissim lacinia, nisi urna consectetur sapien, 
									nec eleifend orci eros id lectus.
							
                            </p>
                            <p>
                                Aenean eget odio eu justo mollis consectetur non quis enim. 
									Vivamus interdum quam tortor, et sollicitudin quam pulvinar sit amet. 
									Donec facilisis auctor lorem, quis mollis metus dapibus nec. Donec interdum tellus vel mauris vehicula, 
									at ultrices ex gravida. Maecenas at elit tincidunt, vulputate augue vitae, vulputate neque.
									Aenean vel quam ligula. Etiam faucibus aliquam odio eget condimentum. 
									Cras lobortis, orci nec eleifend ultrices, orci elit pellentesque ex, eu sodales felis urna nec erat. 
									Fusce lacus est, congue quis nisi quis, sodales volutpat lorem.
							
                            </p>
                        </div>
                        <!-- END tab-pane -->
                    </div>
                    <!-- END tab-content -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-12 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Modal &amp; Notification</h1>
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-modal-notification-1">
                    <div class="panel-heading">
                        <h4 class="panel-title">Gritter Notifications</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <table class="table table-panel mb-0">
                        <thead>
                            <tr>
                                <th colspan="2">Description</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="align-middle">Add default notification.</td>
                                <td width="1%"><a href="#" id="add-regular" class="btn btn-sm btn-dark w-100px">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Add sticky notification</td>
                                <td><a href="#" id="add-sticky" class="btn btn-sm btn-primary w-100px">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Add notification without image</td>
                                <td><a href="#" id="add-without-image" class="btn btn-sm btn-info w-100px">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Add a white notification</td>
                                <td><a href="#" id="add-gritter-light" class="btn btn-sm btn-success w-100px">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Add notification (with callbacks)</td>
                                <td><a href="#" id="add-with-callbacks" class="btn btn-sm btn-warning w-100px">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Add a sticky notification (with callbacks)</td>
                                <td><a href="#" id="add-sticky-with-callbacks" class="btn btn-sm btn-danger w-100px">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Add notification with max of 3</td>
                                <td><a href="#" id="add-max" class="btn btn-sm btn-default w-100px">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Remove all notifications</td>
                                <td><a href="#" id="remove-all" class="btn btn-sm btn-white w-100px">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Remove all notifications (with callbacks)</td>
                                <td><a href="#" id="remove-all-with-callbacks" class="btn btn-sm btn-white w-100px">Demo</a></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->

            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-modal-notification-2">
                    <div class="panel-heading">
                        <h4 class="panel-title">Modal</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <table class="table table-panel mb-0">
                        <thead>
                            <tr>
                                <th colspan="2">Description</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="align-middle">Default Modal Dialog Box.</td>
                                <td width="1%"><a href="#modal-dialog" class="btn btn-sm btn-success w-100px" data-bs-toggle="modal">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Modal Dialog Box with fade out animation.</td>
                                <td><a href="#modal-without-animation" class="btn btn-sm btn-default w-100px" data-bs-toggle="modal">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Modal Dialog Box with full width white background.</td>
                                <td><a href="#modal-message" class="btn btn-sm btn-primary w-100px" data-bs-toggle="modal">Demo</a></td>
                            </tr>
                            <tr>
                                <td class="align-middle">Modal Dialog Box with alert message.</td>
                                <td><a href="#modal-alert" class="btn btn-sm btn-danger w-100px" data-bs-toggle="modal">Demo</a></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-modal-notification-3">
                    <div class="panel-heading">
                        <h4 class="panel-title">Bootstrap SweetAlert <span class="badge bg-success ms-1">NEW</span></h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p class="lead mb-10px  text-dark">
                            SweetAlert for Bootstrap. A beautiful replacement for JavaScript's "alert"
						
                        </p>
                        <hr>
                        <p class="">
                            Try any of those!
						
                        </p>
                        <div class="d-flex">
                            <a href="#" data-click="swal-primary" class="btn btn-primary me-1">Primary</a>
                            <a href="#" data-click="swal-info" class="btn btn-info me-1">Info</a>
                            <a href="#" data-click="swal-success" class="btn btn-success me-1">Success</a>
                            <a href="#" data-click="swal-warning" class="btn btn-warning me-1">Warning</a>
                            <a href="#" data-click="swal-danger" class="btn btn-danger">Danger</a>
                        </div>
                    </div>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- #modal-dialog -->
            <div class="modal fade" id="modal-dialog">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Modal Dialog</h4>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                        </div>
                        <div class="modal-body">
                            <p>
                                Modal body content here...
					
                            </p>
                        </div>
                        <div class="modal-footer">
                            <a href="#" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            <a href="#" class="btn btn-success">Action</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- #modal-without-animation -->
            <div class="modal" id="modal-without-animation">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Modal Without Animation</h4>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                        </div>
                        <div class="modal-body">
                            Modal body content here...
				
                        </div>
                        <div class="modal-footer">
                            <a href="#" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- #modal-message -->
            <div class="modal modal-message fade" id="modal-message">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Modal Message Header</h4>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                        </div>
                        <div class="modal-body">
                            <p>Text in a modal</p>
                            <p>Do you want to turn on location services so GPS can use your location ?</p>
                        </div>
                        <div class="modal-footer">
                            <a href="#" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            <a href="#" class="btn btn-primary">Save Changes</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- #modal-alert -->
            <div class="modal fade" id="modal-alert">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Alert Header</h4>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                        </div>
                        <div class="modal-body">
                            <div class="alert alert-danger">
                                <h5><i class="fa fa-info-circle"></i>Alert Header</h5>
                                <p>Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis. Fusce condimentum nunc ac nisi vulputate fringilla. Donec lacinia congue felis in faucibus.</p>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <a href="#" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            <a href="#" class="btn btn-danger" data-bs-dismiss="modal">Action</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- END row -->
        <hr />
        <h1>Widget Boxes</h1>
        <!-- BEGIN row -->
        <div class="row mb-3">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-widget-1">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel (Default)</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p>Panel Content Here</p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-widget-2">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel Header with Dropdown</h4>
                        <div class="btn-group my-n1">
                            <button type="button" class="btn btn-success btn-xs">Action</button>
                            <button type="button" class="btn btn-success btn-xs dropdown-toggle" data-bs-toggle="dropdown"><b class="caret"></b></button>
                            <div class="dropdown-menu dropdown-menu-end">
                                <a href="#" class="dropdown-item">Action</a>
                                <a href="#" class="dropdown-item">Another action</a>
                                <a href="#" class="dropdown-item">Something else here</a>
                                <div class="dropdown-divider"></div>
                                <a href="#" class="dropdown-item">Separated link</a>
                            </div>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p>Panel Content Here</p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-widget-3">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel Header with Radio Button</h4>
                        <div class="btn-group btn-group-toggle my-n1" data-toggle="buttons">
                            <input type="radio" name="options" class="btn-check" id="option1" autocomplete="off" checked>
                            <label class="btn btn-success btn-xs" for="option1">Option 1</label>

                            <input type="radio" name="options" class="btn-check" id="option2" autocomplete="off">
                            <label class="btn btn-success btn-xs" for="option2">Option 2</label>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p>Panel Content Here</p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-widget-4">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel Header with Progress Bar</h4>
                        <div class="progress h-10px bg-gray-700 w-150px">
                            <div class="progress-bar progress-bar-striped bg-success progress-bar-animated fw-bold" style="width: 40%">40%</div>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p>Panel Content Here</p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-widget-5">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel Header with Badge <span class="badge bg-success ms-1">NEW</span> </h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p>Panel Content Here</p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-widget-6">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel with Alert Box
                        </h4>
                    </div>
                    <div class="alert alert-success alert-dismissible fade show rounded-0 mb-0">
                        <div class="d-flex">
                            <i class="fa fa-check fa-2x me-1"></i>
                            <div class="mb-0 ps-2">
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque ac posuere lacus, quis suscipit sem. Nulla sagittis aliquam erat non convallis.
							
                            </div>
                        </div>
                        <button type="button" class="btn-close ms-3" data-bs-dismiss="alert"></button>
                    </div>
                    <div class="panel-body">
                        <p>Panel Content Here</p>
                    </div>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse panel-hover-icon" data-sortable-id="ui-widget-7">
                    <div class="panel-heading">
                        <h4 class="panel-title">Hover View Icon</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <p>Panel Content Here</p>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-widget-8">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel with Scrollbar</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <div data-scrollbar="true" data-height="280px">
                            <p>
                                <span class="fa-stack fa-4x float-start me-10px text-dark">
                                    <i class="fab fa-twitter fa-stack-1x"></i>
                                </span>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque sed enim arcu. 
									Ut posuere in ligula quis ultricies. In in justo turpis. Donec ut dui at massa gravida 
									interdum nec vitae justo. Quisque ullamcorper vehicula dictum. Nullam hendrerit interdum eleifend. 
									Aenean luctus sed arcu laoreet scelerisque. Vivamus non ullamcorper mauris, id sagittis lorem. 
									Proin tincidunt mauris et dolor mattis imperdiet. Sed facilisis mattis diam elementum adipiscing. 
							
                            </p>
                            <p>
                                <span class="fa-stack fa-4x float-end ms-10px text-dark">
                                    <i class="fab fa-google-plus fa-stack-1x"></i>
                                </span>
                                Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos.
									Ut ante velit, pretium non nisi a, egestas placerat diam. Nullam aliquet iaculis ultricies. 
									Aliquam volutpat, sapien quis volutpat elementum, ligula purus auctor diam, at vestibulum nulla augue 
									vel purus. Praesent ac nisl a magna tincidunt interdum sed in turpis. Maecenas nec condimentum risus. 
									In congue pretium est, eget euismod tortor ornare quis.
							
                            </p>
                            <p>
                                <span class="fa-stack fa-4x float-start me-10px text-dark">
                                    <i class="fab fa-facebook fa-stack-1x"></i>
                                </span>
                                Praesent eu ultrices justo. Vestibulum ante 
									ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; 
									Cras mattis ipsum quis sapien consectetur fringilla. 
									Etiam sagittis sem tempus purus elementum, vitae pretium sapien porta. Curabitur iaculis ante ut aliquam luctus. 
									Vivamus ullamcorper blandit imperdiet. Ut egestas, orci id rhoncus cursus, orci risus scelerisque enim, eget mattis eros lacus quis ligula. 
									Vivamus ullamcorper urna eget hendrerit laoreet.
							
                            </p>
                            <p>
                                <span class="fa-stack fa-4x float-end ms-10px text-dark">
                                    <i class="fab fa-apple fa-stack-1x"></i>
                                </span>
                                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. 
									Morbi accumsan velit dolor. Donec convallis eleifend magna, at euismod tellus convallis a. 
									Curabitur in nisi dolor. Cras viverra scelerisque orci, sed interdum ligula volutpat non. 
									Nunc eu enim ac neque tempor feugiat. Duis posuere lacus non magna eleifend, 
									non dictum sem feugiat. Duis eleifend condimentum pulvinar.
							
                            </p>
                        </div>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-widget-9">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel with Toolbar &amp; Footer</h4>
                    </div>
                    <div class="panel-toolbar">
                        <div class="btn-group me-5px">
                            <a class="btn btn-white" href="#"><i class="fa fa-bold"></i></a>
                            <a class="btn btn-white active" href="#"><i class="fa fa-italic"></i></a>
                            <a class="btn btn-white" href="#"><i class="fa fa-underline"></i></a>
                        </div>
                        <div class="btn-group">
                            <a class="btn btn-white" href="#"><i class="fa fa-align-left"></i></a>
                            <a class="btn btn-white active" href="#"><i class="fa fa-align-center"></i></a>
                            <a class="btn btn-white" href="#"><i class="fa fa-align-right"></i></a>
                            <a class="btn btn-white" href="#"><i class="fa fa-align-justify"></i></a>
                        </div>
                    </div>
                    <textarea class="form-control no-rounded-pill border-1 border-start-0 border-end-0 border-bottom-0 rounded-0 bg-light" rows="5">This is a form textarea.</textarea>
                    <div class="panel-footer text-end">
                        <a href="#" class="btn btn-white btn-sm">Cancel</a>
                        <a href="#" class="btn btn-primary btn-sm ms-5px">Action</a>
                    </div>
                </div>
                <!-- END panel -->
                <!-- BEGIN panel -->
                <div class="panel panel-default panel-with-tabs" data-sortable-id="ui-widget-10">
                    <div class="panel-heading">
                        <h4 class="panel-title">Panel with Tabs</h4>
                        <ul class="nav nav-tabs">
                            <li class="nav-item"><a href="#home" data-bs-toggle="tab" class="nav-link active"><i class="fa fa-home"></i><span class="d-none d-md-inline">Home</span></a></li>
                            <li class="nav-item"><a href="#profile" data-bs-toggle="tab" class="nav-link"><i class="fa fa-user"></i><span class="d-none d-md-inline">Profile</span></a></li>
                        </ul>
                    </div>
                    <div class="panel-body">
                        <div class="tab-content">
                            <div class="tab-pane fade show active" id="home">
                                <p>Raw denim you probably haven't heard of them jean shorts Austin. Nesciunt tofu stumptown aliqua, retro synth master cleanse. Mustache cliche tempor, williamsburg carles vegan helvetica. Reprehenderit butcher retro keffiyeh dreamcatcher synth. Cosby sweater eu banh mi, qui irure terry richardson ex squid. Aliquip placeat salvia cillum iphone. Seitan aliquip quis cardigan american apparel, butcher voluptate nisi qui.</p>
                            </div>
                            <div class="tab-pane fade" id="profile">
                                <p>Food truck fixie locavore, accusamus mcsweeney's marfa nulla single-origin coffee squid. Exercitation +1 labore velit, blog sartorial PBR leggings next level wes anderson artisan four loko farm-to-table craft beer twee. Qui photo booth letterpress, commodo enim craft beer mlkshk aliquip jean shorts ullamco ad vinyl cillum PBR. Homo nostrud organic, assumenda labore aesthetic magna delectus mollit. Keytar helvetica VHS salvia yr, vero magna velit sapiente labore stumptown. Vegan fanny pack odio cillum wes anderson 8-bit, sustainable jean shorts beard ut DIY ethical culpa terry richardson biodiesel. Art party scenester stumptown, tumblr butcher vero sint qui sapiente accusamus tattooed echo park.</p>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Media Object</h1>
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-media-object-1">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Default Media Object</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="d-flex">
                            <a class="w-60px" href="#">
                                <img src="assets/images/user-user-1.jpg" alt="" class="mw-100 rounded">
                            </a>
                            <div class="ps-3 flex-1">
                                <h5 class="mb-1">Media heading</h5>
                                <p class="mb-0">Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis. Fusce condimentum nunc ac nisi vulputate fringilla.</p>
                            </div>
                        </div>

                        <hr class="bg-gray-500">

                        <div class="d-flex">
                            <a class="w-60px" href="#">
                                <img src="assets/images/user-user-2.jpg" alt="" class="mw-100 rounded">
                            </a>
                            <div class="ps-3 flex-1">
                                <h5 class="mb-1">Media heading</h5>
                                <p>Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis. Fusce condimentum nunc ac nisi vulputate fringilla.</p>

                                <hr class="bg-gray-500">

                                <div class="d-flex">
                                    <a class="w-60px" href="#">
                                        <img src="assets/images/user-user-3.jpg" alt="" class="mw-100 rounded">
                                    </a>
                                    <div class="ps-3 flex-1">
                                        <h5 class="mb-1">Nested media heading</h5>
                                        <p class="mb-0">Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis. Fusce condimentum nunc ac nisi vulputate fringilla.</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <hr class="bg-gray-500">

                        <div class="d-flex">
                            <a class="w-60px" href="#">
                                <img src="assets/images/user-user-4.jpg" alt="" class="mw-100 rounded">
                            </a>
                            <div class="ps-3 flex-1">
                                <h5 class="mb-1">Media heading</h5>
                                <p class="mb-0">Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis. Fusce condimentum nunc ac nisi vulputate fringilla.</p>
                            </div>
                        </div>

                        <hr class="bg-gray-500">

                        <div class="d-flex">
                            <a class="w-60px" href="#">
                                <img src="assets/images/user-user-10.jpg" alt="" class="mw-100 rounded">
                            </a>
                            <div class="ps-3 flex-1">
                                <h5 class="mb-1">Media heading</h5>
                                <p class="mb-0">Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis. Fusce condimentum nunc ac nisi vulputate fringilla.</p>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-media-object-2">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Media List</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="d-flex">
                            <a class="w-60px" href="#">
                                <img src="assets/images/user-user-5.jpg" alt="" class="mw-100 rounded-pill">
                            </a>
                            <div class="flex-1 ps-3">
                                <h5 class="mb-1">Media heading</h5>
                                <p>Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis.</p>

                                <hr class="bg-gray-500">

                                <div class="d-flex">
                                    <a class="w-60px" href="#">
                                        <img src="assets/images/user-user-6.jpg" alt="" class="mw-100 rounded-pill">
                                    </a>
                                    <div class="flex-1 ps-3">
                                        <h5 class="mb-1">Nested media heading</h5>
                                        <p>Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis.</p>

                                        <hr class="bg-gray-500">

                                        <div class="d-flex">
                                            <a class="w-60px" href="#">
                                                <img src="assets/images/user-user-7.jpg" alt="" class="mw-100 rounded-pill">
                                            </a>

                                            <div class="flex-1 ps-3">
                                                <h5 class="mb-1">Nested media heading</h5>
                                                <p class="mb-0">Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis.</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <hr class="bg-gray-500">

                                <div class="d-flex">
                                    <a class="w-60px" href="#">
                                        <img src="assets/images/user-user-8.jpg" alt="" class="mw-100 rounded-pill">
                                    </a>
                                    <div class="flex-1 ps-3">
                                        <h5 class="mb-1">Nested media heading</h5>
                                        <p class="mb-0">Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis.</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <hr class="bg-gray-500">

                        <div class="d-flex">
                            <div class="flex-1 pe-3">
                                <h5 class="mb-1">Media heading</h5>
                                <p class="mb-0">Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante sollicitudin commodo. Cras purus odio, vestibulum in vulputate at, tempus viverra turpis.</p>
                            </div>
                            <a class="w-60px" href="#">
                                <img src="assets/images/user-user-9.jpg" alt="" class="mw-100 rounded-pill">
                            </a>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Buttons </h1>
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-buttons-1">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Buttons <span class="badge bg-success ms-1">NEW</span></h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="d-flex flex-wrap">
                            <button type="button" class="btn btn-white me-1 mb-1">White</button>
                            <button type="button" class="btn btn-default me-1 mb-1">Default</button>
                            <button type="button" class="btn btn-gray me-1 mb-1">Gray</button>
                            <button type="button" class="btn btn-purple me-1 mb-1">Purple</button>
                            <button type="button" class="btn btn-indigo me-1 mb-1">Indigo</button>
                            <button type="button" class="btn btn-primary me-1 mb-1">Primary</button>
                            <button type="button" class="btn btn-info me-1 mb-1">Info</button>
                            <button type="button" class="btn btn-yellow me-1 mb-1">Yellow</button>
                            <button type="button" class="btn btn-warning me-1 mb-1">Warning</button>
                            <button type="button" class="btn btn-pink me-1 mb-1">Pink</button>
                            <button type="button" class="btn btn-danger me-1 mb-1">Danger</button>
                            <button type="button" class="btn btn-success me-1 mb-1">Success</button>
                            <button type="button" class="btn btn-green me-1 mb-1">Green</button>
                            <button type="button" class="btn btn-lime me-1 mb-1">Lime</button>
                            <button type="button" class="btn btn-dark me-1 mb-1">Dark</button>
                            <button type="button" class="btn btn-link">Link</button>
                        </div>
                        <hr>
                        <div class="d-flex flex-wrap">
                            <button type="button" class="btn btn-outline-primary me-1 mb-1">Outline Primary</button>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-buttons-2">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Button Dropdowns</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="btn-group me-1 mb-1">
                            <a href="#" class="btn btn-default">Dropdown</a>
                            <a href="#" data-bs-toggle="dropdown" class="btn btn-default dropdown-toggle"><i class="fa fa-caret-down"></i></a>
                            <div class="dropdown-menu dropdown-menu-end">
                                <a href="#" class="dropdown-item">Action 1</a>
                                <a href="#" class="dropdown-item">Action 2</a>
                                <a href="#" class="dropdown-item">Action 3</a>
                                <div class="dropdown-divider"></div>
                                <a href="#" class="dropdown-item">Action 4</a>
                            </div>
                        </div>
                        <div class="btn-group dropup me-1 mb-1">
                            <a href="#" class="btn btn-primary">Dropup</a>
                            <a href="#" data-bs-toggle="dropdown" class="btn btn-primary dropdown-toggle"><i class="fa fa-caret-up"></i></a>
                            <div class="dropdown-menu">
                                <a href="#" class="dropdown-item">Action 1</a>
                                <a href="#" class="dropdown-item">Action 2</a>
                                <a href="#" class="dropdown-item">Action 3</a>
                                <div class="dropdown-divider"></div>
                                <a href="#" class="dropdown-item">Action 4</a>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-buttons-3">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Button Sizes</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <a href="#" class="btn btn-primary btn-lg me-1 mb-1">Large Button</a>
                        <a href="#" class="btn btn-primary me-1 mb-1">Default Button</a>
                        <a href="#" class="btn btn-default btn-sm me-1 mb-1">Small Button</a>
                        <a href="#" class="btn btn-default btn-xs me-1 mb-1">Extra Small</a>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-buttons-4">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Button State</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-md-6">
                                <a href="#" class="btn btn-default disabled me-1 mb-1">Disabled Button</a>
                                <a href="#" class="btn btn-default active me-1 mb-1">Active Button</a>
                            </div>
                            <div class="col-md-6">
                                <a href="#" class="btn btn-primary d-block">Block Button</a>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-buttons-5">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Button with Icon</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="row text-center">
                            <div class="col-md-6">
                                <div class="mb-2">
                                    <a href="#" class="btn btn-lg btn-primary">
                                        <span class="d-flex align-items-center text-start">
                                            <i class="fab fa-twitter fa-3x me-3 text-black"></i>
                                            <span>
                                                <span class="d-block"><b>Twitter Bootstrap</b></span>
                                                <span class="d-block fs-12px opacity-7">Version 5.0</span>
                                            </span>
                                        </span>
                                    </a>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <p>
                                    <a href="#" class="btn btn-default me-5px"><i class="fa fa-comment"></i>Comment</a>
                                    <a href="#" class="btn btn-default me-5px"><i class="fa fa-cogs"></i>Setting</a>
                                    <a href="#" class="btn btn-default"><i class="fa fa-cog"></i></a>
                                </p>
                                <p>
                                    <a href="#" class="btn btn-default d-block"><i class="fa fa-list"></i>Button block with icon</a>
                                </p>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-buttons-6">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Button Groups &amp; Toolbars</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="btn-group">
                                    <button class="btn btn-white">Left</button>
                                    <button class="btn btn-white active">Middle</button>
                                    <button class="btn btn-white">Right</button>
                                </div>
                                <p></p>
                                <div class="btn-group">
                                    <a class="btn btn-white" href="#"><i class="fa fa-align-left"></i></a>
                                    <a class="btn btn-white active" href="#"><i class="fa fa-align-center"></i></a>
                                    <a class="btn btn-white" href="#"><i class="fa fa-align-right"></i></a>
                                    <a class="btn btn-white" href="#"><i class="fa fa-align-justify"></i></a>
                                </div>
                                <p></p>
                            </div>
                            <div class="col-md-6">
                                <div class="btn-group">
                                    <button type="button" class="btn btn-white">1</button>
                                    <button type="button" class="btn btn-white active">2</button>
                                    <button type="button" class="btn btn-white">3</button>
                                </div>
                                <div class="btn-group">
                                    <button type="button" class="btn btn-white">4</button>
                                    <button type="button" class="btn btn-white">5</button>
                                    <button type="button" class="btn btn-white">6</button>
                                </div>
                                <div class="btn-group">
                                    <button type="button" class="btn btn-white">7</button>
                                </div>
                                <p></p>
                                <div class="btn-group">
                                    <a class="btn btn-dark" href="#"><i class="fa fa-backward"></i></a>
                                    <a class="btn btn-dark" href="#"><i class="fa fa-fast-backward"></i></a>
                                    <a class="btn btn-dark" href="#"><i class="fa fa-pause"></i></a>
                                    <a class="btn btn-dark active" href="#"><i class="fa fa-play"></i></a>
                                    <a class="btn btn-dark" href="#"><i class="fa fa-forward"></i></a>
                                    <a class="btn btn-dark" href="#"><i class="fa fa-fast-forward"></i></a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-buttons-7">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Button Group Vertical &amp; Justified</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="btn-group-vertical me-5px">
                                    <button type="button" class="btn btn-indigo"><i class="fa fa-cog"></i>Button</button>
                                    <button type="button" class="btn btn-indigo active"><i class="fa fa-cog"></i>Button</button>
                                    <button type="button" class="btn btn-indigo"><i class="fa fa-cog"></i>Button</button>
                                </div>
                            </div>
                            <div class="col-md-8">
                                <div class="btn-group w-100">
                                    <a class="btn btn-outline-inverse" href="#">Left</a>
                                    <a class="btn btn-outline-inverse active" href="#">Middle</a>
                                    <a class="btn btn-outline-inverse" href="#">Right</a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="ui-buttons-8">
                    <!-- BEGIN panel-heading -->
                    <div class="panel-heading">
                        <h4 class="panel-title">Button Icon &amp; Sizes</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <!-- END panel-heading -->
                    <!-- BEGIN panel-body -->
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-md-8">
                                <p>
                                    <a href="#" class="btn btn-default btn-icon btn-circle btn-lg"><i class="fa fa-expand"></i></a>
                                    <a href="#" class="btn btn-success btn-icon btn-circle btn-lg"><i class="fa fa-redo"></i></a>
                                    <a href="#" class="btn btn-warning btn-icon btn-circle btn-lg"><i class="fa fa-minus"></i></a>
                                    <a href="#" class="btn btn-danger btn-icon btn-circle btn-lg"><i class="fa fa-times"></i></a>
                                    <a href="#" class="btn btn-primary btn-icon btn-circle btn-lg"><i class="fab fa-facebook-f"></i></a>
                                    <a href="#" class="btn btn-info btn-icon btn-circle btn-lg"><i class="fab fa-twitter"></i></a>
                                    <a href="#" class="btn btn-dark btn-icon btn-circle btn-lg"><i class="fab fa-stack-overflow"></i></a>
                                </p>
                                <p>
                                    <a href="#" class="btn btn-default btn-icon btn-circle"><i class="fa fa-expand"></i></a>
                                    <a href="#" class="btn btn-success btn-icon btn-circle"><i class="fa fa-redo"></i></a>
                                    <a href="#" class="btn btn-warning btn-icon btn-circle"><i class="fa fa-minus"></i></a>
                                    <a href="#" class="btn btn-danger btn-icon btn-circle"><i class="fa fa-times"></i></a>
                                    <a href="#" class="btn btn-primary btn-icon btn-circle"><i class="fab fa-facebook-f"></i></a>
                                    <a href="#" class="btn btn-info btn-icon btn-circle"><i class="fab fa-twitter"></i></a>
                                    <a href="#" class="btn btn-dark btn-icon btn-circle"><i class="fab fa-stack-overflow"></i></a>
                                </p>
                                <p>
                                    <a href="#" class="btn btn-default btn-icon btn-circle btn-sm"><i class="fa fa-expand"></i></a>
                                    <a href="#" class="btn btn-success btn-icon btn-circle btn-sm"><i class="fa fa-redo"></i></a>
                                    <a href="#" class="btn btn-warning btn-icon btn-circle btn-sm"><i class="fa fa-minus"></i></a>
                                    <a href="#" class="btn btn-danger btn-icon btn-circle btn-sm"><i class="fa fa-times"></i></a>
                                    <a href="#" class="btn btn-primary btn-icon btn-circle btn-sm"><i class="fab fa-facebook-f"></i></a>
                                    <a href="#" class="btn btn-info btn-icon btn-circle btn-sm"><i class="fab fa-twitter"></i></a>
                                    <a href="#" class="btn btn-dark btn-icon btn-circle btn-sm"><i class="fab fa-stack-overflow"></i></a>
                                </p>
                                <p>
                                    <a href="#" class="btn btn-default btn-icon btn-circle btn-xs"><i class="fa fa-expand"></i></a>
                                    <a href="#" class="btn btn-success btn-icon btn-circle btn-xs"><i class="fa fa-redo"></i></a>
                                    <a href="#" class="btn btn-warning btn-icon btn-circle btn-xs"><i class="fa fa-minus"></i></a>
                                    <a href="#" class="btn btn-danger btn-icon btn-circle btn-xs"><i class="fa fa-times"></i></a>
                                    <a href="#" class="btn btn-primary btn-icon btn-circle btn-xs"><i class="fab fa-facebook-f"></i></a>
                                    <a href="#" class="btn btn-info btn-icon btn-circle btn-xs"><i class="fab fa-twitter"></i></a>
                                    <a href="#" class="btn btn-dark btn-icon btn-circle btn-xs"><i class="fab fa-stack-overflow"></i></a>
                                </p>
                            </div>
                        </div>
                    </div>
                    <!-- END panel-body -->
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <hr />
        <h1>Tree View</h1>

        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="tree-view-1">
                    <div class="panel-heading">
                        <h4 class="panel-title">Default Tree</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <div id="jstree-default">
                            <ul>
                                <li data-jstree='{"opened":true}'>Root node 1
									
                                    <ul>
                                        <li data-jstree='{"opened":true, "selected":true }'>Initially Selected</li>
                                        <li>Folder 1</li>
                                        <li>Folder 2</li>
                                        <li>Folder 3</li>
                                        <li data-jstree='{"opened":true}'>Initially open
											
                                            <ul>
                                                <li data-jstree='{"disabled":true}'>Disabled node</li>
                                                <li>Another node</li>
                                            </ul>
                                        </li>
                                        <li data-jstree='{ "icon" : "fab fa-adobe fa-lg text-danger" }'>custom icon class (fontawesome)</li>
                                        <li data-jstree='{ "icon" : "fa fa-link fa-lg text-primary" }'><a href="http://www.jstree.com">Clickable link node</a></li>
                                    </ul>
                                </li>
                                <li>Root node 2</li>
                            </ul>
                        </div>
                    </div>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="tree-view-2">
                    <div class="panel-heading">
                        <h4 class="panel-title">Checkable Tree</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="panel-body">
                        <div id="jstree-checkable" class="jstree jstree-2 jstree-default jstree-checkbox-selection" role="tree" aria-multiselectable="true" tabindex="-1" aria-activedescendant="j2_9" aria-busy="false">
                            <ul class="jstree-container-ul jstree-children jstree-wholerow-ul jstree-no-dots" role="presentation">
                                <li role="none" id="j2_1" class="jstree-node jstree-open">
                                    <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                    <i class="jstree-icon jstree-ocl" role="presentation" aria-expanded="true"></i><a class="jstree-anchor" href="#" tabindex="0" role="treeitem" aria-selected="false" aria-level="1" aria-expanded="true" id="j2_1_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>Same but with checkboxes</a><ul role="group" class="jstree-children" style="">
                                        <li role="none" id="j2_2" class="jstree-node  jstree-leaf">
                                            <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                            <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" id="j2_2_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>initially selected</a></li>
                                        <li role="none" id="j2_3" class="jstree-node  jstree-leaf">
                                            <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                            <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" id="j2_3_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>Folder 1</a></li>
                                        <li role="none" id="j2_4" class="jstree-node  jstree-leaf">
                                            <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                            <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" id="j2_4_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>Folder 2</a></li>
                                        <li role="none" id="j2_5" class="jstree-node  jstree-leaf">
                                            <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                            <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" id="j2_5_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>Folder 3</a></li>
                                        <li role="none" id="j2_6" class="jstree-node jstree-open">
                                            <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                            <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="j2_6_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder fa-lg jstree-themeicon-custom" role="presentation"></i>initially open</a><ul role="group" class="jstree-children" style="">
                                                <li role="none" id="j2_7" class="jstree-node  jstree-leaf">
                                                    <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                                    <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" id="j2_7_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>Another node</a></li>
                                                <li role="none" id="j2_8" class="jstree-node  jstree-leaf jstree-last">
                                                    <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                                    <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="j2_8_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>disabled node</a></li>
                                            </ul>
                                        </li>
                                        <li role="none" id="j2_9" class="jstree-node  jstree-leaf">
                                            <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                            <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" id="j2_9_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-cloud fa-lg text-blue jstree-themeicon-custom" role="presentation"></i>custom icon</a></li>
                                        <li role="none" id="j2_10" class="jstree-node  jstree-leaf jstree-last">
                                            <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                            <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-disabled="true" id="j2_10_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>disabled node</a></li>
                                    </ul>
                                </li>
                                <li role="none" id="j2_11" class="jstree-node  jstree-leaf jstree-last">
                                    <div unselectable="on" role="presentation" class="jstree-wholerow">&nbsp;</div>
                                    <i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="1" id="j2_11_anchor"><i class="jstree-icon jstree-checkbox" role="presentation"></i><i class="jstree-icon jstree-themeicon fa fa-folder text-primary fa-lg jstree-themeicon-custom" role="presentation"></i>Root node 2</a></li>
                            </ul>
                        </div>

                    </div>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->

        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="tree-view-3">
                    <div class="panel-heading">
                        <h4 class="panel-title">Contextual Menu with Drag &amp; Drop</h4>
                        <div class="panel-heading-btn">
                            <a href="#" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="#" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="alert alert-info rounded-0 mb-0">
                        <i class="fa fa-info-circle fa-fw"></i>All the opened &amp; selected nodes will be saved in the user's browser.
					
                    </div>
                    <div class="panel-body">
                        <div id="jstree-drag-and-drop"></div>
                    </div>
                </div>
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN panel -->
                <div class="panel panel-inverse" data-sortable-id="tree-view-4">
                    <div class="panel-heading ui-sortable-handle">
                        <h4 class="panel-title">Ajax Tree with Drag &amp; Drop</h4>
                        <div class="panel-heading-btn">
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-default" data-toggle="panel-expand"><i class="fa fa-expand"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-success" data-toggle="panel-reload"><i class="fa fa-redo"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-warning" data-toggle="panel-collapse"><i class="fa fa-minus"></i></a>
                            <a href="javascript:;" class="btn btn-xs btn-icon btn-danger" data-toggle="panel-remove"><i class="fa fa-times"></i></a>
                        </div>
                    </div>
                    <div class="alert alert-info rounded-0 mb-0">
                        <i class="fa fa-info-circle fa-fw"></i>The tree nodes are loaded from date_root.json via ajax.
                    </div>
                    <div class="panel-body">
                        <div id="jstree-ajax" class="jstree jstree-4 jstree-default" role="tree" aria-multiselectable="true" tabindex="0" aria-activedescendant="demo_root_1_child_4" aria-busy="false">
                            <ul class="jstree-container-ul jstree-children" role="presentation">
                                <li role="none" id="demo_root_1" class="jstree-node jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-clicked" href="#" tabindex="-1" role="treeitem" aria-selected="true" aria-level="1" aria-expanded="true" id="demo_root_1_anchor" aria-busy="false" style="touch-action: none;"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #1</a><ul role="group" class="jstree-children" style="">
                                    <li role="none" id="demo_root_1_child_1" class="jstree-node jstree-closed"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="false" id="demo_root_1_child_1_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #1 Child 1</a></li>
                                    <li role="none" id="demo_root_1_child_3" class="jstree-node  jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_1_child_3_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #1 Child 2</a><ul role="group" class="jstree-children">
                                        <li role="none" id="demo_root_1_child_4" class="jstree-node  jstree-leaf"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_1_child_4_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                        <li role="none" id="demo_root_1_child_5" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_1_child_5_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                    </ul>
                                    </li>
                                    <li role="none" id="demo_root_1_child_6" class="jstree-node  jstree-open jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_1_child_6_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #1 Child 3</a><ul role="group" class="jstree-children">
                                        <li role="none" id="demo_root_1_child_7" class="jstree-node  jstree-leaf"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" id="demo_root_1_child_7_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>One more</a></li>
                                        <li role="none" id="demo_root_1_child_8" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" id="demo_root_1_child_8_anchor"><i class="jstree-icon jstree-themeicon fa fa-briefcase fa-lg text-inverse jstree-themeicon-custom" role="presentation"></i>Custom Icons</a></li>
                                    </ul>
                                    </li>
                                </ul>
                                </li>
                                <li role="none" id="demo_root_2" class="jstree-node jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="1" aria-expanded="true" id="demo_root_2_anchor" aria-busy="false"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #2</a><ul role="group" class="jstree-children">
                                    <li role="none" id="demo_root_2_child_1" class="jstree-node  jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_2_child_1_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #2 Child 1</a><ul role="group" class="jstree-children">
                                        <li role="none" id="demo_root_2_child_2" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_2_child_2_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                    </ul>
                                    </li>
                                    <li role="none" id="demo_root_2_child_3" class="jstree-node  jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_2_child_3_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #2 Child 2</a><ul role="group" class="jstree-children">
                                        <li role="none" id="demo_root_2_child_4" class="jstree-node  jstree-leaf"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_2_child_4_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                        <li role="none" id="demo_root_2_child_5" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_2_child_5_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                    </ul>
                                    </li>
                                    <li role="none" id="demo_root_2_child_6" class="jstree-node  jstree-open jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_2_child_6_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #2 Child 3</a><ul role="group" class="jstree-children">
                                        <li role="none" id="demo_root_2_child_7" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" id="demo_root_2_child_7_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>One more</a></li>
                                    </ul>
                                    </li>
                                </ul>
                                </li>
                                <li role="none" id="demo_root_3" class="jstree-node jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="1" aria-expanded="true" id="demo_root_3_anchor" aria-busy="false"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #3</a><ul role="group" class="jstree-children" style="">
                                    <li role="none" id="demo_root_3_child_1" class="jstree-node jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_3_child_1_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #3 Child 1</a><ul role="group" class="jstree-children" style="">
                                        <li role="none" id="demo_root_3_child_2" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor  jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_3_child_2_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                    </ul>
                                    </li>
                                    <li role="none" id="demo_root_3_child_3" class="jstree-node jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_3_child_3_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #3 Child 2</a><ul role="group" class="jstree-children" style="">
                                        <li role="none" id="demo_root_3_child_4" class="jstree-node  jstree-leaf"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor  jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_3_child_4_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                        <li role="none" id="demo_root_3_child_5" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor  jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_3_child_5_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                    </ul>
                                    </li>
                                    <li role="none" id="demo_root_3_child_6" class="jstree-node jstree-last jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_3_child_6_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #3 Child 3</a><ul role="group" class="jstree-children" style="">
                                        <li role="none" id="demo_root_3_child_7" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" id="demo_root_3_child_7_anchor" style="touch-action: none;"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>One more</a></li>
                                    </ul>
                                    </li>
                                </ul>
                                </li>
                                <li role="none" id="demo_root_4" class="jstree-node jstree-last jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="1" aria-expanded="true" id="demo_root_4_anchor" aria-busy="false"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #4</a><ul role="group" class="jstree-children" style="">
                                    <li role="none" id="demo_root_4_child_1" class="jstree-node jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_4_child_1_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #4 Child 1</a><ul role="group" class="jstree-children" style="">
                                        <li role="none" id="demo_root_4_child_2" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_4_child_2_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                    </ul>
                                    </li>
                                    <li role="none" id="demo_root_4_child_3" class="jstree-node jstree-open"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="true" id="demo_root_4_child_3_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #4 Child 2</a><ul role="group" class="jstree-children" style="">
                                        <li role="none" id="demo_root_4_child_4" class="jstree-node  jstree-leaf"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor  jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_4_child_4_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                        <li role="none" id="demo_root_4_child_5" class="jstree-node  jstree-leaf jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor  jstree-disabled" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="3" aria-disabled="true" id="demo_root_4_child_5_anchor"><i class="jstree-icon jstree-themeicon fa fa-file text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>No Child</a></li>
                                    </ul>
                                    </li>
                                    <li role="none" id="demo_root_4_child_6" class="jstree-node  jstree-closed jstree-last"><i class="jstree-icon jstree-ocl" role="presentation"></i><a class="jstree-anchor" href="#" tabindex="-1" role="treeitem" aria-selected="false" aria-level="2" aria-expanded="false" id="demo_root_4_child_6_anchor"><i class="jstree-icon jstree-themeicon fa fa-folder text-warning fa-lg jstree-themeicon-custom" role="presentation"></i>Root #4 Child 3</a></li>
                                </ul>
                                </li>
                            </ul>
                        </div>
                    </div>

                </div>
                s
                <!-- END panel -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->

        <hr />
        <h1>Bootstrap 5 Elements</h1>

        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-3 -->
            <div class="col-xl-3 col-sm-6">
                <div class="mb-10px fs-10px mt-10px"><b class="text-dark">EXAMPLE</b></div>
                <!-- BEGIN card -->
                <div class="card border-0">
                    <img class="card-img-top" src="assets/images/gallery-gallery-1.jpg" alt="">
                    <div class="card-body">
                        <h4 class="card-title mb-10px">Card title</h4>
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                        <a href="#" class="btn btn-sm btn-default">Go somewhere</a>
                    </div>
                </div>
                <!-- END card -->

                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">IMAGE OVERLAYS</b></div>
                <!-- BEGIN card -->
                <div class="card bg-dark border-0 text-white">
                    <img class="card-img" src="assets/images/gallery-gallery-15.jpg" alt="">
                    <div class="card-img-overlay bg-gray-900 bg-opacity-50 rounded">
                        <h4 class="card-title">Card title</h4>
                        <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>
                        <p class="card-text">Last updated 3 mins ago</p>
                    </div>
                </div>
                <!-- END card -->

                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">INVERTED TEXT</b></div>
                <!-- BEGIN card -->
                <div class="card bg-dark border-0 text-white">
                    <div class="card-body">
                        <h4 class="card-title">Special title treatment</h4>
                        <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
                        <a href="#" class="btn btn-sm btn-warning">Go somewhere</a>
                    </div>
                </div>
                <!-- END card -->
            </div>
            <!-- END col-3 -->
            <!-- BEGIN col-3 -->
            <div class="col-xl-3 col-sm-6">
                <div class="mb-10px fs-10px mt-10px"><b class="text-dark">BLOCKS</b></div>
                <!-- BEGIN card -->
                <div class="card border-0">
                    <div class="card-body">
                        This is some text within a card block.
					
                    </div>
                </div>
                <!-- END card -->

                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">TITLE, TEXT &amp; LINKS</b></div>
                <!-- BEGIN card -->
                <div class="card border-0">
                    <div class="card-body">
                        <h4 class="card-title">Card title</h4>
                        <h6 class="card-subtitle mb-10px text-muted">Card subtitle</h6>
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                        <a href="#" class="card-link">Card link</a>
                        <a href="#" class="card-link">Another link</a>
                    </div>
                </div>
                <!-- END card -->

                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">WITH IMAGES</b></div>

                <!-- BEGIN card -->
                <div class="card border-0">
                    <img class="card-img-top" src="assets/images/gallery-gallery-2.jpg" alt="">
                    <div class="card-body">
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                    </div>
                </div>
                <!-- END card -->

                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">LIST GROUPS</b></div>
                <!-- BEGIN card -->
                <div class="card mb-4 border-0">
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Cras justo odio</li>
                        <li class="list-group-item">Dapibus ac facilisis in</li>
                        <li class="list-group-item">Vestibulum at eros</li>
                    </ul>
                </div>
                <!-- END card -->
            </div>
            <!-- END col-3 -->
            <!-- BEGIN col-3 -->
            <div class="col-xl-3 col-sm-6">
                <div class="mb-10px fs-10px mt-10px"><b class="text-dark">HEADER &amp; FOOTER</b></div>
                <!-- BEGIN card -->
                <div class="card text-center border-0">
                    <div class="card-header fw-bold">
                        Featured
					
                    </div>
                    <div class="card-body">
                        <h4 class="card-title">Special title treatment</h4>
                        <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
                        <a href="#" class="btn btn-sm btn-primary">Go somewhere</a>
                    </div>
                    <div class="card-footer fw-bold">
                        2 days ago
					
                    </div>
                </div>
                <!-- END card -->

                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">NAVIGATION</b></div>

                <!-- BEGIN card -->
                <div class="card text-center border-0">
                    <div class="card-header">
                        <ul class="nav nav-tabs card-header-tabs">
                            <li class="nav-item">
                                <a class="nav-link active" data-bs-toggle="tab" href="#card-tab-1">Active</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" data-bs-toggle="tab" href="#card-tab-2">Link</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link disabled" href="#">Disabled</a>
                            </li>
                        </ul>
                    </div>
                    <div class="card-body">
                        <div class="tab-content p-0 m-0">
                            <div class="tab-pane fade active show" id="card-tab-1">
                                <h4 class="card-title">Special title treatment</h4>
                                <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
                                <a href="#" class="btn btn-sm btn-default">Go somewhere</a>
                            </div>
                            <div class="tab-pane fade" id="card-tab-2">
                                <h4 class="card-title">Special title treatment 2</h4>
                                <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
                                <a href="#" class="btn btn-sm btn-yellow">Go somewhere</a>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END card -->

                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">NAVIGATION PILLS</b></div>

                <!-- BEGIN card -->
                <div class="card text-center border-0">
                    <div class="card-header">
                        <ul class="nav nav-pills card-header-pills">
                            <li class="nav-item"><a class="nav-link active" data-bs-toggle="tab" href="#card-pill-1">Active</a></li>
                            <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#card-pill-2">Link</a></li>
                            <li class="nav-item"><a class="nav-link disabled" data-bs-toggle="tab" href="#">Disabled</a></li>
                        </ul>
                    </div>
                    <div class="card-body">
                        <div class="tab-content p-0 m-0">
                            <div class="tab-pane fade active show" id="card-pill-1">
                                <h4 class="card-title">Special title treatment</h4>
                                <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
                                <a href="#" class="btn btn-sm btn-primary">Go somewhere</a>
                            </div>
                            <div class="tab-pane fade" id="card-pill-2">
                                <h4 class="card-title">Special title treatment 2</h4>
                                <p class="card-text">With supporting text below as a natural lead-in to additional content.</p>
                                <a href="#" class="btn btn-sm btn-success">Go somewhere</a>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END card -->
            </div>
            <!-- END col-3 -->
            <!-- BEGIN col-3 -->
            <div class="col-xl-3 col-sm-6">
                <div class="mb-10px fs-10px mt-10px"><b class="text-dark">BACKGROUND VARIANTS</b></div>

                <!-- BEGIN card -->
                <div class="card text-white border-0 bg-teal text-center mb-2">
                    <div class="card-body">
                        <blockquote class="blockquote">
                            <p>
                                Make it so that
                                <br>
                                everything becomes your<br>
                                spiritual advisor
                            </p>
                        </blockquote>
                        <figcaption class="blockquote-footer mt-n2 mb-1 text-white text-opacity-75">Someone famous in <cite title="Source Title">Source Title</cite>
                        </figcaption>
                    </div>
                </div>
                <!-- END card -->

                <!-- BEGIN card -->
                <div class="card text-white border-0 bg-blue text-center mb-2">
                    <div class="card-body">
                        <blockquote class="blockquote">
                            <p class="mb-2">
                                You don't have
                                <br>
                                to invade a country in order<br>
                                to be happy
                            </p>
                        </blockquote>
                        <figcaption class="blockquote-footer mt-n2 mb-1 text-white text-opacity-75">Someone famous in <cite title="Source Title">Source Title</cite>
                        </figcaption>
                    </div>
                </div>
                <!-- END card -->

                <!-- BEGIN card -->
                <div class="card text-white border-0 bg-indigo text-center mb-4">
                    <div class="card-body">
                        <blockquote class="blockquote">
                            <p class="mb-2">
                                Imagination is to
                                <br>
                                never pretend to be
                                <br>
                                handicapped
                            </p>
                        </blockquote>
                        <figcaption class="blockquote-footer mt-n2 mb-1 text-white text-opacity-75">Someone famous in <cite title="Source Title">Source Title</cite>
                        </figcaption>
                    </div>
                </div>
                <!-- END card -->

                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">BORDER CARDS</b></div>

                <!-- BEGIN card -->
                <div class="card border-warning text-warning mb-10px">
                    <div class="card-body">
                        <blockquote class="blockquote">
                            <p class="mb-2">Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer posuere erat a ante.</p>
                        </blockquote>
                        <figcaption class="blockquote-footer mt-n2 mb-1 text-orange-700">Someone famous in <cite title="Source Title">Source Title</cite>
                        </figcaption>
                    </div>
                </div>
                <!-- END card -->

                <!-- BEGIN card -->
                <div class="card border-danger text-danger mb-10px">
                    <div class="card-body">
                        <blockquote class="blockquote">
                            <p class="mb-2">Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer posuere erat a ante.</p>
                        </blockquote>
                        <figcaption class="blockquote-footer mt-n2 mb-1 text-red-700">Someone famous in <cite title="Source Title">Source Title</cite>
                        </figcaption>
                    </div>
                </div>
                <!-- END card -->
            </div>
            <!-- END col-3 -->
        </div>
        <!-- END row -->

        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-12">
                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">CARD GROUPS</b></div>
                <!-- BEGIN card-group -->
                <div class="card-group">
                    <!-- BEGIN card -->
                    <div class="card">
                        <img class="card-img-top" src="assets/images/gallery-gallery-6.jpg" alt="Card image cap">
                        <div class="card-body">
                            <h4 class="card-title">Card title</h4>
                            <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>
                            <p class="card-text text-gray">Last updated 3 mins ago</p>
                        </div>
                    </div>
                    <!-- END card -->
                    <!-- BEGIN card -->
                    <div class="card">
                        <img class="card-img-top" src="assets/images/gallery-gallery-7.jpg" alt="Card image cap">
                        <div class="card-body">
                            <h4 class="card-title">Card title</h4>
                            <p class="card-text">This card has supporting text below as a natural lead-in to additional content.</p>
                            <p class="card-text text-gray">Last updated 3 mins ago</p>
                        </div>
                    </div>
                    <!-- END card -->
                    <!-- BEGIN card -->
                    <div class="card">
                        <img class="card-img-top" src="assets/images/gallery-gallery-8.jpg" alt="Card image cap">
                        <div class="card-body">
                            <h4 class="card-title">Card title</h4>
                            <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>
                            <p class="card-text text-gray">Last updated 3 mins ago</p>
                        </div>
                    </div>
                    <!-- END card -->
                    <!-- BEGIN card -->
                    <div class="card">
                        <img class="card-img-top" src="assets/images/gallery-gallery-9.jpg" alt="Card image cap">
                        <div class="card-body">
                            <h4 class="card-title">Card title</h4>
                            <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This card has even longer content than the first to show that equal height action.</p>
                            <p class="card-text text-gray">Last updated 3 mins ago</p>
                        </div>
                    </div>
                    <!-- END card -->
                </div>
                <!-- END card-group -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-12">
                <div class="mb-10px fs-10px mt-20px"><b class="text-dark">CARD COLUMNS</b></div>
                <!-- BEGIN row -->
                <div class="row" data-masonry='{"percentPosition": true }'>
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0">
                            <div class="h-250px rounded-top" style="background-image: url(../assets/images/gallery-11.jpg); background-position: center; background-size: cover; background-repeat: no-repeat;"></div>
                            <div class="card-body">
                                <h5 class="card-title mb-2">Card title that wraps to a new line</h5>
                                <p class="card-text">This is a longer card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0">
                            <div class="card-body">
                                <blockquote class="blockquote mb-0">
                                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer posuere erat a ante.</p>
                                    <footer class="blockquote-footer text-gray">
                                        Someone famous in <cite title="Source Title">Source Title</cite>
                                    </footer>
                                </blockquote>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0 bg-dark text-white">
                            <div class="h-250px rounded-top card-img" style="background-image: url(../assets/images/gallery-10.jpg); background-position: center; background-size: cover; background-repeat: no-repeat;"></div>
                            <div class="card-img-overlay">
                                <h4 class="card-title">Card title</h4>
                                <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>
                                <p class="card-text">Last updated 3 mins ago</p>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0 bg-indigo text-white text-center">
                            <div class="card-body">
                                <blockquote class="blockquote mb-0">
                                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer posuere erat.</p>
                                    <footer class="blockquote-footer text-white text-opacity-75">
                                        Someone famous in <cite title="Source Title">Source Title</cite>
                                    </footer>
                                </blockquote>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0 text-white">
                            <div class="h-250px rounded-top card-img" style="background-image: url(../assets/images/gallery-17.jpg); background-position: center; background-size: cover; background-repeat: no-repeat;"></div>
                            <div class="card-img-overlay">
                                <h4 class="card-title">Card title</h4>
                                <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>
                                <p class="card-text">Last updated 3 mins ago</p>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0 text-white bg-dark text-center">
                            <div class="card-body">
                                <blockquote class="blockquote mb-0">
                                    <p>Fusce finibus sed augue quis volutpat. Duis non cursus felis. Nunc tristique lacinia orci, vel iaculis ipsum pretium at. Nullam ac mattis eros. Quisque a mauris in ex vulputate accumsan.</p>
                                    <footer class="blockquote-footer text-white text-opacity-75">
                                        Someone famous in <cite title="Source Title">Source Title</cite>
                                    </footer>
                                </blockquote>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0">
                            <div class="card-body">
                                <h4 class="card-title">Card title</h4>
                                <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This card has even longer content than the first to show that equal height action.</p>
                                <p class="card-text text-gray">Last updated 3 mins ago</p>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0 text-white">
                            <div class="h-250px rounded-top card-img" style="background-image: url(../assets/images/gallery-13.jpg); background-position: center; background-size: cover; background-repeat: no-repeat;"></div>
                            <div class="card-img-overlay">
                                <h4 class="card-title">Card title</h4>
                                <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>
                                <p class="card-text">Last updated 3 mins ago</p>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0 text-center">
                            <div class="card-body">
                                <h4 class="card-title">Card title</h4>
                                <p class="card-text">This card has supporting text below as a natural lead-in to additional content.</p>
                                <p class="card-text text-gray">Last updated 3 mins ago</p>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                    <!-- BEGIN col-4 -->
                    <div class="col-sm-6 col-lg-4 mb-4">
                        <!-- BEGIN card -->
                        <div class="card border-0">
                            <div class="h-250px rounded-top" style="background-image: url(../assets/images/gallery-14.jpg); background-position: center; background-size: cover; background-repeat: no-repeat;"></div>
                            <div class="card-body">
                                <h4 class="card-title">Card title</h4>
                                <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                            </div>
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-4 -->
                </div>
                <!-- END row -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->

        <hr />
        <h1>Predefined CSS Class</h1>
        <!-- BEGIN nav-tabs -->
        <ul class="nav nav-tabs nav-tabs-inverse">
            <li class="nav-item"><a href="#general-tab" data-bs-toggle="tab" class="nav-link active"><i class="fa fa-fw fa-lg fa-cog"></i><span class="d-none d-xl-inline">General</span></a></li>
            <li class="nav-item"><a href="#width-height-tab" data-bs-toggle="tab" class="nav-link"><i class="fa fa-fw fa-lg fa-arrows-alt-h"></i><span class="d-none d-xl-inline">Width &amp; Height</span></a></li>
            <li class="nav-item"><a href="#text-font-tab" data-bs-toggle="tab" class="nav-link"><i class="fa fa-fw fa-lg fa-text-height"></i><span class="d-none d-xl-inline">Text &amp; Font</span></a></li>
            <li class="nav-item"><a href="#margin-tab" data-bs-toggle="tab" class="nav-link"><i class="fa fa-fw fa-lg fa-arrows-alt"></i><span class="d-none d-xl-inline">Margin</span></a></li>
            <li class="nav-item"><a href="#padding-tab" data-bs-toggle="tab" class="nav-link"><i class="fa fa-fw fa-lg fa-expand"></i><span class="d-none d-xl-inline">Padding</span></a></li>
            <li class="nav-item"><a href="#background-tab" data-bs-toggle="tab" class="nav-link"><i class="fa fa-fw fa-lg fa-paint-brush"></i><span class="d-none d-xl-inline">Background Color</span></a></li>
            <li class="nav-item"><a href="#text-color-tab" data-bs-toggle="tab" class="nav-link"><i class="fa fa-fw fa-lg fa-font text-blue"></i><span class="d-none d-xl-inline">Text Color</span></a></li>
        </ul>
        <!-- END nav-tabs -->
        <!-- BEGIN tab-content -->
        <div class="tab-content rounded-bottom p-3 card rounded-0 border-0">
            <!-- BEGIN tab-pane -->
            <div class="tab-pane fade active show" id="general-tab">
                <h4 class="mb-1"><b>General CSS Class</b></h4>
                <p class="mb-3">
                    All the predefined css classes will override the defined css styling in your classes, UNLESS the <code>!important</code> is declared in your defined css styling.
				
                </p>
                <!-- BEGIN table-responsive -->
                <div class="table-responsive">
                    <table class="table table-bordered table-condensed">
                        <thead>
                            <tr>
                                <th width="15%">Row Space</th>
                                <th width="15%">Table</th>
                                <th width="15%">Float</th>
                                <th width="15%">Border Radius</th>
                                <th width="15%">Display</th>
                                <th width="15%">Overflow</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.row.gx-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.row.gx-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.row.gx-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.row.gx-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.row.gx-5</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.align-baseline</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-top</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-middle</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-bottom</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-text-top</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-text-bottom</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.table-thead-sticky</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.table-tfoot-sticky</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.table-thead-bordered</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.table-tbody-bordered</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.table-tfoot-bordered</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.table-px-{1-20}px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">.table-py-{1-20}px</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.float-start</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.float-end</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.float-none</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.rounded-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.rounded-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.rounded-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.rounded-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.rounded-top</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.rounded-end</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.rounded-bottom</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.rounded-start</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.rounded-circle</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">.rounded-pill</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.d-none</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.d-inline</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.d-inline-block</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.d-block</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.d-grid</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.d-table</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.d-table-cell</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.d-table-row</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.d-flex</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">.d-inline-flex</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.overflow-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.overflow-hidden</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.overflow-visible</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.overflow-scroll</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th width="15%">Flex</th>
                                <th width="15%">Borders</th>
                                <th width="15%">Position</th>
                                <th width="15%">Interactions</th>
                                <th width="15%">Shadows</th>
                                <th width="15%">Visibility</th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.flex-row</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-row-reverse</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-column</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-column-reverse</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.justify-content-start</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.justify-content-end</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.justify-content-center</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.justify-content-between</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.justify-content-around</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.justify-content-evenly</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-items-start</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-items-end</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-items-center</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-items-baseline</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-items-stretch</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-self-start</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-self-end</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-self-center</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-self-baseline</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.align-self-stretch</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-grow-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-grow-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-shrink-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-shrink-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-nowrap</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-wrap</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.flex-wrap-reverse</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">.order-{1|2|3|4|5}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.border</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-top</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-end</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-bottom</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-start</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-top-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-end-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-bottom-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-start-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-primary</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-secondary</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-success</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-danger</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-warning</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-info</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-light</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-dark</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.border-theme</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">.border-white</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.position-static</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.position-relative</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.position-absolute</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.position-fixed</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.position-sticky</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.top-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.top-50</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.top-100</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.end-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.end-50</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.end-100</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.bottom-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.bottom-50</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.bottom-100</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.start-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.start-50</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.start-100</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.translate-middle</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.translate-middle-x</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.translate-middle-y</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.user-select-all</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.user-select-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.user-select-none</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-none</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-auto</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.shadow-none</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.shadow-sm</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.shadow</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.shadow-lg</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">.d-inline-flex</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.visible</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.invisible</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END table-responsive -->
            </div>
            <!-- END tab-pane -->
            <!-- BEGIN tab-pane -->
            <div class="tab-pane fade" id="width-height-tab">
                <h4 class="mb-1"><b>Width &amp; Height CSS Class</b></h4>
                <p class="mb-3">
                    All the predefined css classes will override the defined css styling in your classes, UNLESS the <code>!important</code> is declared in your defined css styling.
				
                </p>
                <!-- BEGIN table-responsive -->
                <div class="table-responsive">
                    <table class="table table-bordered table-condensed">
                        <thead>
                            <tr>
                                <th colspan="3">Width</th>
                                <th colspan="3">Height</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0" width="15%">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.w-100</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-75</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-50</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-25</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.vw-100</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.min-vw-100</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0" width="15%">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.w-5px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-10px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-15px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-20px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-25px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-30px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-35px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-40px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-45px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-50px</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0" width="15%">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.w-100px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-150px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-200px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-250px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-300px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-350px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-400px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-450px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-500px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.w-550px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.w-600px</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0" width="15%">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.h-100</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-75</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-50</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-25</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.vh-100</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.min-vh-100</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0" width="15%">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.h-5px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-10px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-15px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-20px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-25px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-30px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-35px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-40px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-45px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-50px</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0" width="15%">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.h-100px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-150px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-200px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-250px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-300px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-350px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-400px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-450px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-500px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.h-550px</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.h-600px</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END table-responsive -->
            </div>
            <!-- END tab-pane -->
            <!-- BEGIN tab-pane -->
            <div class="tab-pane fade" id="text-font-tab">
                <h4 class="mb-1"><b>Text &amp; Font CSS Class</b></h4>
                <p class="mb-3">
                    All the predefined css classes will override the defined css styling in your classes, UNLESS the <code>!important</code> is declared in your defined css styling.
				
                </p>
                <!-- BEGIN table-responsive -->
                <div class="table-responsive">
                    <table class="table table-bordered table-condensed">
                        <thead>
                            <tr>
                                <th class="w-25">Font Size</th>
                                <th class="w-25">Font Weight</th>
                                <th class="w-25">Text Align</th>
                                <th class="w-25">Text Overflow</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.fs-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fs-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fs-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fs-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fs-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fs-6</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.fs-{1px, 2px... to 80px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.fw-bold</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fw-bolder</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fw-normal</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fw-light</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fw-lighter</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.fw-{100 to 800}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.text-center</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.text-start</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.text-end</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.text-wrap</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.text-nowrap</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.text-ellipsis</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th class="w-25">Line Height</th>
                                <th class="w-25">Italics</th>
                                <th class="w-25">Text decoration</th>
                                <th class="w-25">Reset Color</th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.lh-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.lh-sm</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.lh-base</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">.lh-lg</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.fst-italic</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">.fst-normal</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.text-decoration-underline</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.text-decoration-line-through</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.text-decoration-none</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.reset-link</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th class="w-25">Text Transform</th>
                                <th class="w-25">Word Break</th>
                                <th class="w-25">Monospace</th>
                                <th class="w-25"></th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.text-lowercase</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.text-uppercase</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.text-capitalize</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.text-break</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.font-monospace</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0"></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END table-responsive -->
            </div>
            <!-- END tab-pane -->
            <!-- BEGIN tab-pane -->
            <div class="tab-pane fade" id="margin-tab">
                <h4 class="mb-1"><b>Margin CSS Class</b></h4>
                <p class="mb-3">
                    All the predefined css classes will override the defined css styling in your classes, UNLESS the <code>!important</code> is declared in your defined css styling.
				
                </p>
                <!-- BEGIN table-responsive -->
                <div class="table-responsive">
                    <table class="table table-condensed table-bordered">
                        <thead>
                            <tr>
                                <th width="20%">Margin</th>
                                <th width="20%">Margin Top</th>
                                <th width="20%">Margin Right</th>
                                <th width="20%">Margin Bottom</th>
                                <th width="20%">Margin Left</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.m-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.m-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.m-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.m-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.m-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.m-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.m-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.m-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.m-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.mt-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mt-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mt-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mt-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mt-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mt-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mt-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mt-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.mt-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.me-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.me-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.me-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.me-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.me-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.me-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.me-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.me-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.me-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.mb-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mb-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mb-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mb-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mb-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mb-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mb-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.mb-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.mb-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.ms-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ms-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ms-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ms-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ms-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ms-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ms-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ms-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.ms-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END table-responsive -->
            </div>
            <!-- END tab-pane -->
            <!-- BEGIN tab-pane -->
            <div class="tab-pane fade" id="padding-tab">
                <h4 class="mb-1"><b>Padding CSS Class</b></h4>
                <p class="mb-3">
                    All the predefined css classes will override the defined css styling in your classes, UNLESS the <code>!important</code> is declared in your defined css styling.
				
                </p>
                <!-- BEGIN table-responsive -->
                <div class="table-responsive">
                    <table class="table table-condensed table-bordered">
                        <thead>
                            <tr>
                                <th width="20%">Padding</th>
                                <th width="20%">Padding Top</th>
                                <th width="20%">Padding Right</th>
                                <th width="20%">Padding Bottom</th>
                                <th width="20%">Padding Left</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.p-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.p-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.p-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.p-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.p-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.p-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.p-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.p-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.p-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.pt-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pt-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pt-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pt-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pt-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pt-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pt-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pt-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.pt-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.pe-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pe-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.pe-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.pb-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pb-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pb-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pb-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pb-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pb-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pb-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.pb-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.pb-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed m-0 bg-none">
                                        <tbody>
                                            <tr>
                                                <td nowrap>.ps-0</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ps-1</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ps-2</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ps-3</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ps-4</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ps-5</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ps-auto</td>
                                            </tr>
                                            <tr>
                                                <td nowrap>.ps-{1px, 2px... to 10px}</td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-0">.ps-{15px, 20px... to 50px}</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END table-responsive -->
            </div>
            <!-- END tab-pane -->
            <!-- BEGIN tab-pane -->
            <div class="tab-pane fade" id="background-tab">
                <h4 class="mb-1"><b>Background CSS Class</b></h4>
                <p class="mb-3">
                    All the predefined css classes will override the defined css styling in your classes, UNLESS the <code>!important</code> is declared in your defined css styling.
				
                </p>
                <!-- BEGIN table-responsive -->
                <div class="table-responsive">
                    <table class="table table-condensed table-bordered">
                        <thead>
                            <tr>
                                <th width="20%">Blue</th>
                                <th width="20%">Indigo</th>
                                <th width="20%">Purple</th>
                                <th width="20%">Aqua</th>
                                <th width="20%">Teal</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-500 / .bg-blue</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-blue-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-blue-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-blue w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-blue</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-500 / .bg-indigo</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-indigo-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-indigo-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-indigo w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-indigo</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-500 / .bg-purple</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-purple-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-purple-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-purple w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-purple</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-500 / .bg-cyan</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-cyan-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-cyan-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-cyan w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-cyan</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-500 / .bg-teal</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-teal-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-teal-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-teal w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-teal</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th width="20%">Green</th>
                                <th width="20%">Lime</th>
                                <th width="20%">Orange</th>
                                <th width="20%">Yellow</th>
                                <th width="20%">Red</th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-500 / .bg-green</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-green-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-green-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-green w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-green</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-500 / .bg-lime</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-lime-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-lime-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-lime w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-lime</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-500 / .bg-orange</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-orange-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-orange-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-orange w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-orange</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-500 / .bg-yellow</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-yellow-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-yellow-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-yellow w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-yellow</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-500 / .bg-red</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-red-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-red-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-red w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-red</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th width="20%">Pink</th>
                                <th width="20%">Black</th>
                                <th width="20%">Grey</th>
                                <th width="20%">Silver</th>
                                <th width="20%">White</th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-500 / .bg-pink</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-pink-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-pink-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-pink w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-pink</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-500 / .bg-black</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-black-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-black-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-black w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-black</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-500 / .bg-gray</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gray-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gray-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-gray w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-gray</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0 bg-dark">
                                    <table class="table table-condensed p-0 bg-none mb-0 text-white">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-500 / .bg-silver</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-silver-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-silver-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-silver w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-silver</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0 bg-dark">
                                    <table class="table table-condensed p-0 bg-none mb-0 text-white">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-100 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-200 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-300 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-400 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-500 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-500 / .bg-white</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-600 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-700 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-800 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-white-900 w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-white-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-white w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-white</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th width="20%">Extra</th>
                                <th colspan="4">Custom Background</th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-none w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-none</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-transparent w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-transparent</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-theme w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-theme</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-red-pink w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-red-pink</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-red-pink w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-orange-red</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-yellow-orange w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-yellow-orange</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-yellow-red w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-yellow-red</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-teal-green w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-teal-green</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-yellow-green w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-yellow-green</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-blue-purple w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-blue-purple</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-cyan-blue w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-cyan-blue</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-cyan-purple w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-cyan-purple</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-cyan-indigo w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-cyan-indigo</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-blue-indigo w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-blue-indigo</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-purple-indigo w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-purple-indigo</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <div class="bg-gradient-silver-black w-15px h-15px rounded me-2"></div>
                                                        <div>.bg-gradient-silver-black</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END table-responsive -->
            </div>
            <!-- END tab-pane -->
            <!-- BEGIN tab-pane -->
            <div class="tab-pane fade" id="text-color-tab">
                <h4 class="mb-1"><b>Text Color CSS Class</b></h4>
                <p class="mb-3">
                    All the predefined css classes will override the defined css styling in your classes, UNLESS the <code>!important</code> is declared in your defined css styling.
				
                </p>
                <!-- BEGIN table-responsive -->
                <div class="table-responsive">
                    <table class="table table-condensed table-bordered">
                        <thead>
                            <tr>
                                <th width="20%">Blue</th>
                                <th width="20%">Indigo</th>
                                <th width="20%">Purple</th>
                                <th width="20%">Aqua</th>
                                <th width="20%">Teal</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-500 / .text-blue</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-blue-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-blue-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-500 / .text-indigo</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-indigo-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-indigo-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-500 / .text-purple</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-purple-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-purple-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-500 / .text-cyan</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-cyan-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-cyan-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-500 / .text-teal</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-teal-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-teal-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th width="20%">Green</th>
                                <th width="20%">Lime</th>
                                <th width="20%">Orange</th>
                                <th width="20%">Yellow</th>
                                <th width="20%">Red</th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-500 / .text-green</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-green-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-green-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-500 / .text-lime</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-lime-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-lime-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-500 / .text-orange</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-orange-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-orange-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-500 / .text-yellow</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-yellow-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-yellow-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-500 / .text-red</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-red-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-red-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th width="20%">Pink</th>
                                <th width="20%">Black</th>
                                <th width="20%">Grey</th>
                                <th width="20%">Silver</th>
                                <th width="20%">White</th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-500 / .text-pink</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-pink-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-pink-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-500 / .text-black</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-black-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-black-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-500 / .text-gray</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-gray-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-gray-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0 bg-dark">
                                    <table class="table table-condensed p-0 bg-none mb-0 text-white" data-bs-theme="dark">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-500 / .text-silver</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-silver-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-silver-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0 bg-dark">
                                    <table class="table table-condensed p-0 bg-none mb-0 text-white" data-bs-theme="dark">
                                        <tbody>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-100 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-100</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-200 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-200</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-300 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-300</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-400 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-400</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-500 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-500 / .text-white</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-600 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-600</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-700 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-700</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-800 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-800</div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fa fa-lg fa-font d-flex align-items-center text-white-900 w-15px h-15px rounded me-2"></i>
                                                        <div>.text-white-900</div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <th colspan="2">Extra</th>
                                <th colspan="3">Theme</th>
                            </tr>
                        </tbody>
                        <tbody>
                            <tr class="bg-light">
                                <td class="p-0" colspan="2">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td nowrap class="border-bottom-0">
                                                    <i class="fa fa-5x fa-font text-gradient bg-gradient-orange-red"></i>
                                                    <i class="fa fa-5x fa-font text-gradient bg-gradient-blue-indigo"></i>
                                                    <i class="fa fa-5x fa-font text-gradient bg-gradient-black"></i>
                                                    <br>
                                                    <br>
                                                    .text-gradient<br>
                                                    .bg-gradient-*
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                                <td class="p-0" colspan="3">
                                    <table class="table table-condensed p-0 bg-none mb-0">
                                        <tbody>
                                            <tr>
                                                <td>
                                                    <i class="fa fa-5x fa-font text-theme"></i>
                                                    <i class="fa fa-5x fa-font text-theme-color"></i>
                                                    <br>
                                                    <br>
                                                    .text-theme<br>
                                                    .text-theme-color
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- END table-responsive -->
            </div>
            <!-- END tab-pane -->
        </div>
        <!-- END tab-content -->

        <hr />
        <h1>Gallery</h1>
        <!-- BEGIN #options -->
        <div id="options" class="mb-3">
            <div class="d-flex flex-wrap text-nowrap mb-n1" id="filter" data-option-key="filter">
                <a href="#show-all" class="btn btn-white btn-sm active border-0 me-1 mb-1" data-option-value="*">Show All</a>
                <a href="#gallery-group-1" class="btn btn-white btn-sm border-0 me-1 mb-1" data-option-value=".gallery-group-1">Gallery Group 1</a>
                <a href="#gallery-group-2" class="btn btn-white btn-sm border-0 me-1 mb-1" data-option-value=".gallery-group-2">Gallery Group 2</a>
                <a href="#gallery-group-3" class="btn btn-white btn-sm border-0 me-1 mb-1" data-option-value=".gallery-group-3">Gallery Group 3</a>
                <a href="#gallery-group-4" class="btn btn-white btn-sm border-0 me-1 mb-1" data-option-value=".gallery-group-4">Gallery Group 4</a>
            </div>
        </div>
        <!-- END #options -->
        <!-- BEGIN #gallery -->
        <div id="gallery" class="gallery">
            <!-- BEGIN image -->
            <div class="image gallery-group-1">
                <div class="image-inner">
                    <a href="../assets/images/gallery-1.jpg" data-lightbox="gallery-group-1">
                        <div class="img" style="background-image: url(../assets/images/gallery-1.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #1382 - 3D Arch
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Lorem ipsum dolor sit amet</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">Sean Ngu</a>
                        </div>
                    </div>
                    <div class="desc">
                        Nunc velit urna, aliquam at interdum sit amet, lacinia sit amet ligula. Quisque et erat eros. Aenean auctor metus in tortor placerat, non luctus justo blandit.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-1">
                <div class="image-inner">
                    <a href="../assets/images/gallery-2.jpg" data-lightbox="gallery-group-1">
                        <div class="img" style="background-image: url(../assets/images/gallery-2.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #2343 - Madness Arch
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Fusce aliquet ac quam at tincidunt</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">Camryn Wong</a>
                        </div>
                    </div>
                    <div class="desc">
                        Fusce eu rutrum nisi, ut pretium mi. Sed mollis nisi sed auctor molestie. Vestibulum dictum pharetra leo sed euismod.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-1">
                <div class="image-inner">
                    <a href="../assets/images/gallery-3.jpg" data-lightbox="gallery-group-1">
                        <div class="img" style="background-image: url(../assets/images/gallery-3.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #3452 - Scottwills Arch
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Etiam lobortis egestas nisl</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">Lelouch Wong</a>
                        </div>
                    </div>
                    <div class="desc">
                        Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Vivamus eget ultricies arcu.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-2">
                <div class="image-inner">
                    <a href="../assets/images/gallery-4.jpg" data-lightbox="gallery-group-2">
                        <div class="img" style="background-image: url(../assets/images/gallery-4.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #4123 - Scottwills Pinecone
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Donec mi quis volutpat ornare</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">Richard Leong</a>
                        </div>
                    </div>
                    <div class="desc">
                        Interdum et malesuada fames ac ante ipsum primis in faucibus. Ut et augue luctus libero dignissim sodales, sapien consequat lacinia fringilla.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-2">
                <div class="image-inner">
                    <a href="../assets/images/gallery-5.jpg" data-lightbox="gallery-group-2">
                        <div class="img" style="background-image: url(../assets/images/gallery-5.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #9200 Kariminal Rider
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Donec pretium volutpat ornare</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">Derrick Wong</a>
                        </div>
                    </div>
                    <div class="desc">
                        Interdum et malesuada fames ac ante ipsum primis in faucibus. Ut et augue luctus libero, feugiat sapien consequat lacinia fringilla.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-3">
                <div class="image-inner">
                    <a href="../assets/images/gallery-6.jpg" data-lightbox="gallery-group-3">
                        <div class="img" style="background-image: url(../assets/images/gallery-6.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #1832 Scottwills Autumn
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Mi quis volutpat ornare sodales</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">Apple Tong</a>
                        </div>
                    </div>
                    <div class="desc">
                        Ut et augue luctus libero dignissim sodales. Fusce feugiat sapien consequat lacinia fringilla. Vivamus eget ultricies arcu.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-3">
                <div class="image-inner">
                    <a href="../assets/images/gallery-7.jpg" data-lightbox="gallery-group-3">
                        <div class="img" style="background-image: url(../assets/images/gallery-7.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #0229 Scottwills Autumn 2
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Vestibulum ante ipsum primis</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">Thomas Wong</a>
                        </div>
                    </div>
                    <div class="desc">
                        Interdum et malesuada fames ac ante ipsum primis in faucibus. Ut et augue luctus libero dignissim sodales, sapien consequat lacinia fringilla.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-4">
                <div class="image-inner">
                    <a href="../assets/images/gallery-8.jpg" data-lightbox="gallery-group-4">
                        <div class="img" style="background-image: url(../assets/images/gallery-8.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #5721 Scottwills Snow
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Nunc eget hendrerit nisi sodales</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star active"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">Andy Wong</a>
                        </div>
                    </div>
                    <div class="desc">
                        Ut et augue nisi sodales luctus libero dignissim sodales. Fusce feugiat nisi sodales sapien consequat lacinia fringilla.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-4">
                <div class="image-inner">
                    <a href="../assets/images/gallery-9.jpg" data-lightbox="gallery-group-4">
                        <div class="img" style="background-image: url(../assets/images/gallery-9.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #9921 Scottwills Riverbank
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Nunc eget hendrerit nisi dignissim</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">William Tan</a>
                        </div>
                    </div>
                    <div class="desc">
                        Ut et augue luctus libero dignissim sodales. Fusce feugiat sapien consequat libero dignissim lacinia fringilla.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
            <!-- BEGIN image -->
            <div class="image gallery-group-4">
                <div class="image-inner">
                    <a href="../assets/images/gallery-10.jpg" data-lightbox="gallery-group-4">
                        <div class="img" style="background-image: url(../assets/images/gallery-10.jpg)"></div>
                    </a>
                    <p class="image-caption">
                        #6436 Scottwills Buss
					
                    </p>
                </div>
                <div class="image-info">
                    <h5 class="title">Sed mollis nisi sed auctor</h5>
                    <div class="d-flex align-items-center mb-2">
                        <div class="rating">
                            <span class="star active"></span>
                            <span class="star active"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                            <span class="star"></span>
                        </div>
                        <div class="ms-auto">
                            <small>by</small> <a href="#">David King</a>
                        </div>
                    </div>
                    <div class="desc">
                        Vestibulum dictum pharetra leo sed euismod. Lorem ipsum dolor sit amet, consectetur adipiscing feugiat sapien elit.
					
                    </div>
                </div>
            </div>
            <!-- END image -->
        </div>
        <!-- END #gallery -->
        <hr />
        <h1>Gallery v2</h1>

        <!-- BEGIN gallery-v2 -->
        <div class="gallery-v2" id="gallery">
            <%--<div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-1.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-1-thumb.jpg);"></div>
                </a>
            </div>--%>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-1.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-1-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-2.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-2-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-3.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-3-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-4.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-4-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-5.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-5-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-6.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-6-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-7.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-7-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-8.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-8-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-9.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-9-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-10.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-10-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-11.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-11-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-12.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-12-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-13.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-13-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-14.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-14-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-15.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-15-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-16.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-16-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-17.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-17-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-18.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-18-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-19.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-19-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-20.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-20-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-21.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-21-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-22.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-22-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-23.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-23-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-24.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-24-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-25.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-25-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-26.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-26-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-27.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-27-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-28.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-28-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-29.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-29-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-30.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-30-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-31.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-31-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-32.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-32-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-33.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-33-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-34.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-34-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-35.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-35-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-36.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-36-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-37.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-37-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-38.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-38-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-39.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-39-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-40.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-40-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-41.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-41-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-42.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-42-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-43.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-43-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-44.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-44-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-45.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-45-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-46.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-46-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-47.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-47-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-48.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-48-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-49.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-49-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-50.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-50-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-51.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-51-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-52.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-52-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-53.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-53-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-54.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-54-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-55.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-55-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-56.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-56-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-57.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-57-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-58.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-58-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-59.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-59-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-60.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-60-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-61.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-61-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-62.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-62-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-63.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-63-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-64.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-64-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-65.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-65-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-66.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-66-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-67.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-67-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-68.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-68-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-69.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-69-thumb.jpg);"></div>
                </a>
            </div>
            <div class="gallery">
                <a href="javascript:;" class="ratio ratio-4x3" data-pswp-src="../assets/images/gallery-70.jpg" data-pswp-width="1200" data-pswp-height="800">
                    <div class="bg-size-cover bg-position-center" style="background-image: url(../assets/images/gallery-70-thumb.jpg);"></div>
                </a>
            </div>
        </div>
        <!-- END gallery-v2 -->
        <hr />
        <h1>Widgets</h1>
        <div>


            <span class="btn-group float-end ms-20px  p-2px bg-black bg-opacity-20 rounded">
                <a href="#" class="btn btn-sm btn-white border-0" data-change="widget-theme" data-theme="light"><i class="fa fa-sun text-blue"></i>Light</a>
                <a href="#" class="btn btn-sm btn-white border-0" data-change="widget-theme" data-theme="dark"><i class="fa fa-moon"></i>Dark</a>
            </span>
            <!-- BEGIN row -->
            <div class="row">
                <!-- BEGIN col-4 -->
                <div class="col-lg-12 col-xl-4">
                    <!-- BEGIN row -->
                    <div class="row">
                        <!-- BEGIN col-12 -->
                        <div class="col-xl-12 col-lg-4">
                            <!-- BEGIN widget-list -->
                            <div class="mb-10px mt-10px fs-10px">
                                <a href="#modal-widget-list" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                                <b class="text-body">WIDGET LIST</b>
                            </div>
                            <div class="widget-list rounded mb-4" data-id="widget">
                                <!-- BEGIN widget-list-item -->
                                <div class="widget-list-item">
                                    <div class="widget-list-media">
                                        <img src="assets/images/user-user-12.jpg" width="50" alt="" class="rounded">
                                    </div>
                                    <div class="widget-list-content">
                                        <h4 class="widget-list-title">Christopher Struth</h4>
                                        <p class="widget-list-desc">Bank Transfer</p>
                                    </div>
                                    <div class="widget-list-action">
                                        <a href="#" data-bs-toggle="dropdown" class="text-body text-opacity-50"><i class="fa fa-ellipsis-h fs-14px"></i></a>
                                        <div class="dropdown-menu dropdown-menu-end">
                                            <a href="#" class="dropdown-item">Option 1</a>
                                            <a href="#" class="dropdown-item">Option 2</a>
                                            <a href="#" class="dropdown-item">Option 3</a>
                                            <div class="dropdown-divider"></div>
                                            <a href="#" class="dropdown-item">Option 4</a>
                                        </div>
                                    </div>
                                </div>
                                <!-- END widget-list-item -->
                                <!-- BEGIN widget-list-item -->
                                <div class="widget-list-item">
                                    <div class="widget-list-media">
                                        <img src="assets/images/user-user-13.jpg" width="50" alt="" class="rounded">
                                    </div>
                                    <div class="widget-list-content">
                                        <h4 class="widget-list-title">Janie Flowers</h4>
                                        <p class="widget-list-desc">Bank Transfer</p>
                                    </div>
                                    <div class="widget-list-action">
                                        <a href="#" data-bs-toggle="dropdown" class="text-body text-opacity-50"><i class="fa fa-ellipsis-h fs-14px"></i></a>
                                        <div class="dropdown-menu dropdown-menu-end">
                                            <a href="#" class="dropdown-item">Option 1</a>
                                            <a href="#" class="dropdown-item">Option 2</a>
                                            <a href="#" class="dropdown-item">Option 3</a>
                                            <div class="dropdown-divider"></div>
                                            <a href="#" class="dropdown-item">Option 4</a>
                                        </div>
                                    </div>
                                </div>
                                <!-- END widget-list-item -->
                                <!-- BEGIN widget-list-item -->
                                <div class="widget-list-item">
                                    <div class="widget-list-media">
                                        <img src="assets/images/user-user-14.jpg" width="50" alt="" class="rounded">
                                    </div>
                                    <div class="widget-list-content">
                                        <h4 class="widget-list-title">Janie Flowers</h4>
                                        <p class="widget-list-desc">Bank Transfer</p>
                                    </div>
                                    <div class="widget-list-action">
                                        <a href="#" data-bs-toggle="dropdown" class="text-body text-opacity-50"><i class="fa fa-ellipsis-h fs-14px"></i></a>
                                        <div class="dropdown-menu dropdown-menu-end">
                                            <a href="#" class="dropdown-item">Option 1</a>
                                            <a href="#" class="dropdown-item">Option 2</a>
                                            <a href="#" class="dropdown-item">Option 3</a>
                                            <div class="dropdown-divider"></div>
                                            <a href="#" class="dropdown-item">Option 4</a>
                                        </div>
                                    </div>
                                </div>
                                <!-- END widget-list-item -->
                            </div>
                            <!-- END widget-list -->
                        </div>
                        <!-- END col-12 -->
                        <!-- BEGIN col-12 -->
                        <div class="col-xl-12 col-lg-4">
                            <!-- BEGIN widget-list -->
                            <div class="mb-10px mt-10px fs-10px">
                                <a href="#modal-widget-list-with-icon" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                                <b class="text-body">WIDGET LIST WITH ICON</b>
                            </div>
                            <div class="widget-list rounded mb-4" data-id="widget">
                                <a href="#" class="widget-list-item">
                                    <div class="widget-list-media icon">
                                        <i class="fa fa-plane bg-dark text-white"></i>
                                    </div>
                                    <div class="widget-list-content">
                                        <h4 class="widget-list-title">Airplane Mode</h4>
                                    </div>
                                    <div class="widget-list-action text-end">
                                        <i class="fa fa-angle-right fa-lg text-body text-opacity-30"></i>
                                    </div>
                                </a>
                                <a href="#" class="widget-list-item">
                                    <div class="widget-list-media icon">
                                        <i class="fa fa-wifi bg-dark text-white"></i>
                                    </div>
                                    <div class="widget-list-content">
                                        <h4 class="widget-list-title">Wi-Fi</h4>
                                    </div>
                                    <div class="widget-list-action text-nowrap text-body text-opacity-50 fw-bold text-decoration-none">
                                        Connected
						
                              <i class="fa fa-angle-right fa-lg ms-3 text-body text-opacity-30"></i>
                                    </div>
                                </a>
                                <a href="#" class="widget-list-item">
                                    <div class="widget-list-media icon">
                                        <i class="fab fa-bluetooth bg-indigo text-white"></i>
                                    </div>
                                    <div class="widget-list-content">
                                        <h4 class="widget-list-title">Bluetooth</h4>
                                    </div>
                                    <div class="widget-list-action text-nowrap text-body text-opacity-50 fw-bold text-decoration-none">
                                        On
						
                              <i class="fa fa-angle-right text-body text-opacity-30 fa-lg ms-3"></i>
                                    </div>
                                </a>
                                <a href="#" class="widget-list-item">
                                    <div class="widget-list-media icon">
                                        <i class="fa fa-signal bg-pink text-white"></i>
                                    </div>
                                    <div class="widget-list-content">
                                        <h4 class="widget-list-title">Cellular</h4>
                                    </div>
                                    <div class="widget-list-action text-decoration-none fw-bold">
                                        <i class="fa fa-angle-right text-gray-500 fa-lg"></i>
                                    </div>
                                </a>
                                <a href="#" class="widget-list-item">
                                    <div class="widget-list-media icon">
                                        <i class="fa fa-link bg-yellow text-gray-900"></i>
                                    </div>
                                    <div class="widget-list-content">
                                        <h4 class="widget-list-title">Personal Hotspot</h4>
                                    </div>
                                    <div class="widget-list-action text-nowrap text-body text-opacity-50 fw-bold text-decoration-none">
                                        Off
						
                              <i class="fa fa-angle-right text-body text-opacity-30 fa-lg ms-3"></i>
                                    </div>
                                </a>
                            </div>
                            <!-- END widget-list -->
                        </div>
                        <!-- END col-12 -->
                        <!-- BEGIN col-12 -->
                        <div class="col-xl-12 col-lg-4">
                            <!-- BEGIN widget-chat -->
                            <div class="mb-10px mt-10px fs-10px">
                                <a href="#modal-widget-chat-input" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                                <b class="text-body">WIDGET CHAT</b>
                            </div>
                            <div class="widget-chat rounded mb-4" data-id="widget">
                                <!-- BEGIN widget-chat-header -->
                                <div class="widget-chat-header">
                                    <div class="widget-chat-header-icon">
                                        <i class="fab fa-earlybirds w-30px h-30px fs-20px bg-yellow text-gray-900 d-flex align-items-center justify-content-center rounded"></i>
                                    </div>
                                    <div class="widget-chat-header-content">
                                        <h4 class="widget-chat-header-title">Company Discussion Group</h4>
                                        <p class="widget-chat-header-desc">55 members, 4 online</p>
                                    </div>
                                </div>
                                <!-- END widget-chat-header -->
                                <!-- BEGIN widget-chat-body -->
                                <div class="widget-chat-body" data-scrollbar="true" data-height="235px">
                                    <!-- BEGIN widget-chat-item -->
                                    <div class="widget-chat-item with-media start">
                                        <div class="widget-chat-media">
                                            <img alt="" src="assets/images/user-user-1.jpg">
                                        </div>
                                        <div class="widget-chat-info">
                                            <div class="widget-chat-info-container">
                                                <div class="widget-chat-name text-indigo">Hudson Mendes</div>
                                                <div class="widget-chat-message">Should we plan for a company trip this year?</div>
                                                <div class="widget-chat-time">6:00PM</div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- END widget-chat-item -->
                                    <!-- BEGIN widget-chat-item -->
                                    <div class="widget-chat-item with-media start">
                                        <div class="widget-chat-media">
                                            <img alt="" src="assets/images/user-user-2.jpg">
                                        </div>
                                        <div class="widget-chat-info">
                                            <div class="widget-chat-info-container">
                                                <div class="widget-chat-name text-primary">Sam Sugerman</div>
                                                <div class="widget-chat-message">ok let's do it</div>
                                                <div class="widget-chat-time">6:01PM</div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- END widget-chat-item -->
                                    <!-- BEGIN widget-chat-item -->
                                    <div class="widget-chat-item end">
                                        <div class="widget-chat-info">
                                            <div class="widget-chat-info-container">
                                                <div class="widget-chat-message">i'm ok with it</div>
                                                <div class="widget-chat-time">6:05PM</div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- END widget-chat-item -->
                                    <div class="text-center text-gray-500 m-2 fw-bold">Today</div>
                                    <!-- BEGIN widget-chat-item -->
                                    <div class="widget-chat-item with-media start">
                                        <div class="widget-chat-media">
                                            <img alt="" src="assets/images/user-user-3.jpg">
                                        </div>
                                        <div class="widget-chat-info">
                                            <div class="widget-chat-info-container">
                                                <div class="widget-chat-name text-orange">Jaxon Allwood</div>
                                                <div class="widget-chat-message">
                                                    Here is some images for New Zealand
									
                                          <div class="row gx-1 mt-5px">
                                              <div class="col-md-4">
                                                  <a href="#" class="widget-card widget-card-sm square mb-1">
                                                      <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-51-thumb.jpg)"></div>
                                                  </a>
                                                  <a href="#" class="widget-card widget-card-sm square mb-1">
                                                      <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-52-thumb.jpg)"></div>
                                                  </a>
                                              </div>
                                              <div class="col-md-4">
                                                  <a href="#" class="widget-card widget-card-sm square mb-1">
                                                      <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-53-thumb.jpg)"></div>
                                                  </a>
                                                  <a href="#" class="widget-card widget-card-sm square mb-1">
                                                      <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-54-thumb.jpg)"></div>
                                                  </a>
                                              </div>
                                              <div class="col-md-4">
                                                  <a href="#" class="widget-card widget-card-sm square mb-1">
                                                      <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-59-thumb.jpg)"></div>
                                                  </a>
                                                  <a href="#" class="widget-card widget-card-sm square mb-1">
                                                      <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-60-thumb.jpg)"></div>
                                                  </a>
                                              </div>
                                          </div>
                                                </div>
                                                <div class="widget-chat-time">6:20PM</div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- END widget-chat-item -->
                                </div>
                                <!-- END widget-chat-body -->
                                <!-- BEGIN widget-input -->
                                <div class="widget-input">
                                    <form action="" method="POST" name="">
                                        <div class="widget-input-container">
                                            <div class="widget-input-icon"><a href="#" class="text-body text-opacity-50"><i class="fa fa-camera"></i></a></div>
                                            <div class="widget-input-box">
                                                <input type="text" class="form-control" placeholder="Write a message...">
                                            </div>
                                            <div class="widget-input-icon"><a href="#" class="text-body text-opacity-50"><i class="fa fa-smile"></i></a></div>
                                            <div class="widget-input-divider"></div>
                                            <div class="widget-input-icon"><a href="#" class="text-body text-opacity-50"><i class="fa fa-microphone"></i></a></div>
                                        </div>
                                    </form>
                                </div>
                                <!-- END widget-input -->
                            </div>
                            <!-- END widget-chat -->
                        </div>
                        <!-- END col-12 -->
                        <!-- BEGIN col-12 -->
                        <div class="col-xl-12 col-lg-6">
                            <!-- BEGIN widget-todolist -->
                            <div class="mb-10px mt-10px fs-10px">
                                <a href="#modal-widget-todolist" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                                <b class="text-body">WIDGET TODOLIST</b>
                            </div>
                            <div class="widget-todolist rounded mb-4" data-id="widget">
                                <!-- BEGIN widget-todolist-header -->
                                <div class="widget-todolist-header">
                                    <div class="widget-todolist-header-title">Todolist</div>
                                    <div class="widget-todolist-header-total"><span>0</span><small>Done</small></div>
                                </div>
                                <!-- END widget-todolist-header -->
                                <!-- BEGIN widget-todolist-body -->
                                <div class="widget-todolist-body">
                                    <!-- BEGIN widget-todolist-item -->
                                    <div class="widget-todolist-item">
                                        <div class="widget-todolist-input">
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" id="widget_todolist_1">
                                            </div>
                                        </div>
                                        <div class="widget-todolist-content">
                                            <h6 class="mb-2px">Borrow Tony's travel guide</h6>
                                            <div class="text-body text-opacity-75 fw-bold fs-11px">Vacation in Rome</div>
                                        </div>
                                        <div class="widget-todolist-icon">
                                            <a href="#"><i class="fa fa-question-circle"></i></a>
                                        </div>
                                    </div>
                                    <!-- END widget-todolist-item -->
                                    <!-- BEGIN widget-todolist-item -->
                                    <div class="widget-todolist-item">
                                        <div class="widget-todolist-input">
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" id="widget_todolist_2">
                                            </div>
                                        </div>
                                        <div class="widget-todolist-content">
                                            <h6 class="mb-2px">Finish expense report</h6>
                                            <div class="text-body text-opacity-75 fw-bold fs-11px">Today, 4:00PM, Daily</div>
                                        </div>
                                        <div class="widget-todolist-icon">
                                            <a href="#"><i class="fa fa-question-circle"></i></a>
                                        </div>
                                    </div>
                                    <!-- END widget-todolist-item -->
                                    <!-- BEGIN widget-todolist-item -->
                                    <div class="widget-todolist-item">
                                        <div class="widget-todolist-input">
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" id="widget_todolist_3">
                                            </div>
                                        </div>
                                        <div class="widget-todolist-content">
                                            <h6 class="mb-2px">Confirm conference call for Wednesday</h6>
                                            <div class="text-body text-opacity-75 fw-bold fs-11px">Work</div>
                                        </div>
                                        <div class="widget-todolist-icon">
                                            <a href="#"><i class="fa fa-question-circle"></i></a>
                                        </div>
                                    </div>
                                    <!-- END widget-todolist-item -->
                                    <!-- BEGIN widget-todolist-item -->
                                    <div class="widget-todolist-item">
                                        <div class="widget-todolist-input">
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" id="widget_todolist_4">
                                            </div>
                                        </div>
                                        <div class="widget-todolist-content">
                                            <h6 class="mb-2px"><b class="text-warning">!!</b> Mobile App WIP Presentation</h6>
                                            <div class="text-body text-opacity-75 fw-bold fs-11px">Today, 12:00PM</div>
                                        </div>
                                        <div class="widget-todolist-icon">
                                            <a href="#"><i class="fa fa-question-circle"></i></a>
                                        </div>
                                    </div>
                                    <!-- END widget-todolist-item -->
                                    <!-- BEGIN widget-todolist-item -->
                                    <div class="widget-todolist-item">
                                        <div class="widget-todolist-input">
                                            <i class="fa fa-plus text-body text-opacity-30 fa-fw"></i>
                                        </div>
                                        <div class="widget-todolist-content">
                                            <input type="text" class="form-control border-0 shadow-none rounded-0 p-0 h-20px bg-none" placeholder="Write your task here...">
                                        </div>
                                    </div>
                                    <!-- END widget-todolist-item -->
                                </div>
                                <!-- END widget-todolist-body -->
                            </div>
                            <!-- END widget-todolist -->
                        </div>
                        <!-- END col-12 -->
                        <!-- BEGIN col-12 -->
                        <div class="col-xl-12 col-lg-6">
                            <!-- BEGIN widget-map -->
                            <div class="mb-10px mt-10px fs-10px">
                                <a href="#modal-widget-map" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                                <b class="text-body">WIDGET MAP</b>
                            </div>
                            <div class="widget-map rounded mb-4" data-id="widget">
                                <!-- BEGIN widget-input-container -->
                                <div class="widget-input-container">
                                    <div class="widget-input-icon"><a href="#" class="text-body text-opacity-50" data-id="widget-elm" data-light-class="text-body text-opacity-50" data-dark-class="text-white"><i class="fa fa-ellipsis-v"></i></a></div>
                                    <div class="widget-input-box">
                                        <input type="text" class="form-control" placeholder="Search here">
                                    </div>
                                    <div class="widget-input-icon"><a href="#" class="text-body text-opacity-50" data-id="widget-elm" data-light-class="text-body text-opacity-50" data-dark-class="text-white"><i class="fa fa-microphone"></i></a></div>
                                    <div class="widget-input-divider"></div>
                                    <div class="widget-input-icon"><a href="#" class="text-body text-opacity-50" data-id="widget-elm" data-light-class="text-body text-opacity-50" data-dark-class="text-white"><i class="fa fa-location-arrow"></i></a></div>
                                </div>
                                <!-- END widget-input-container -->
                                <!-- BEGIN widget-map-body -->
                                <div class="widget-map-body">
                                    <iframe class="d-block" src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3153.5650178360584!2d-122.41879278478642!3d37.77679637975903!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x8085809c6c8f4459%3A0xb10ed6d9b5050fa5!2sTwitter+HQ!5e0!3m2!1sen!2smy!4v1524046379645" width="100%" height="230" frameborder="0" style="border: 0" allowfullscreen></iframe>
                                </div>
                                <!-- END widget-map-body -->
                                <!-- BEGIN widget-map-list -->
                                <div class="widget-map-list" data-id="widget">
                                    <div class="widget-list bg-none">
                                        <!-- BEGIN widget-list-item -->
                                        <div class="widget-list-item">
                                            <div class="widget-list-media text-center">
                                                <a href="#"><i class="fab fa-twitter fa-3x"></i></a>
                                            </div>
                                            <div class="widget-list-content">
                                                <h4 class="widget-list-title">Twitter Headquater</h4>
                                                <p class="widget-list-desc">Corporate Office</p>
                                            </div>
                                            <div class="widget-list-action">
                                                <a href="#" data-bs-toggle="dropdown" class="text-body text-opacity-50"><i class="fa fa-angle-right fa-2x"></i></a>
                                            </div>
                                        </div>
                                        <!-- END widget-list-item -->
                                    </div>
                                </div>
                                <!-- END widget-map-list -->
                            </div>
                            <!-- END widget-map -->
                        </div>
                        <!-- END col-12 -->
                    </div>
                    <!-- END row -->
                </div>
                <!-- END col-4 -->
                <!-- BEGIN col-8 -->
                <div class="col-lg-12 col-xl-8">
                    <div class="mb-10px mt-10px fs-10px">
                        <a href="#modal-widget-img-icon" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                        <b class="text-body">WIDGET IMAGE / ICON</b>
                    </div>
                    <!-- BEGIN row -->
                    <div class="row mb-4">
                        <!-- BEGIN col-6 -->
                        <div class="col-sm-6">
                            <div class="d-flex flex-wrap">
                                <div class="widget-icon rounded bg-indigo me-5px mb-5px text-white">
                                    <i class="fab fa-digital-ocean"></i>
                                </div>
                                <div class="widget-icon rounded bg-blue me-5px mb-5px text-white">
                                    <i class="fab fa-twitter"></i>
                                </div>
                                <div class="widget-icon rounded bg-success me-5px mb-5px text-white">
                                    <i class="fab fa-android"></i>
                                </div>
                                <div class="widget-icon rounded bg-warning me-5px mb-5px text-white">
                                    <i class="fab fa-firefox"></i>
                                </div>
                                <div class="widget-icon rounded bg-danger me-5px mb-5px text-white">
                                    <i class="fab fa-google-plus-g"></i>
                                </div>
                                <div class="widget-icon rounded bg-pink me-5px mb-5px text-white">
                                    <i class="fab fa-pinterest"></i>
                                </div>
                            </div>
                            <div class="clearfix">
                                <div class="widget-icon widget-icon-xl user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-id="widget-elm" data-light-class="widget-icon widget-icon-xl user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-dark-class="widget-icon widget-icon-xl user rounded bg-dark float-start me-5px mb-5px text-white text-opacity-50">
                                    <i class="fa fa-user"></i>
                                </div>
                                <div class="widget-icon widget-icon-lg user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-id="widget-elm" data-light-class="widget-icon widget-icon-lg user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-dark-class="widget-icon widget-icon-lg user rounded bg-dark float-start me-5px mb-5px text-white text-opacity-50">
                                    <i class="fa fa-user"></i>
                                </div>
                                <div class="widget-icon user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-id="widget-elm" data-light-class="widget-icon user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-dark-class="widget-icon user rounded bg-dark float-start me-5px mb-5px text-white text-opacity-50">
                                    <i class="fa fa-user"></i>
                                </div>
                                <div class="widget-icon widget-icon-sm user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-id="widget-elm" data-light-class="widget-icon widget-icon-sm user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-dark-class="widget-icon widget-icon-sm user rounded bg-dark float-start me-5px mb-5px text-white text-opacity-50">
                                    <i class="fa fa-user"></i>
                                </div>
                                <div class="widget-icon widget-icon-xs user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-id="widget-elm" data-light-class="widget-icon widget-icon-xs user rounded bg-gray-500 float-start me-5px mb-5px text-white" data-dark-class="widget-icon widget-icon-xs user rounded bg-dark float-start me-5px mb-5px text-white text-opacity-50">
                                    <i class="fa fa-user"></i>
                                </div>
                            </div>
                        </div>
                        <!-- END col-6 -->
                        <!-- BEGIN col-6 -->
                        <div class="col-sm-6">
                            <div class="float-start">
                                <div class="widget-img rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-11-thumb.jpg)"></div>
                                <div class="widget-img rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-12-thumb.jpg)"></div>
                                <div class="widget-img rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-13-thumb.jpg)"></div>
                                <div class="widget-img rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-14-thumb.jpg)"></div>
                                <div class="widget-img rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-15-thumb.jpg)"></div>
                                <div class="widget-img rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-16-thumb.jpg)"></div>
                                <br>
                                <div class="widget-img widget-img-xl rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-21-thumb.jpg)"></div>
                                <div class="widget-img widget-img-lg rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-22-thumb.jpg)"></div>
                                <div class="widget-img widget-img rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-23-thumb.jpg)"></div>
                                <div class="widget-img widget-img-sm rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-24-thumb.jpg)"></div>
                                <div class="widget-img widget-img-xs rounded bg-dark float-start me-5px mb-5px" style="background-image: url(../assets/images/gallery-25-thumb.jpg)"></div>
                            </div>
                        </div>
                        <!-- END col-6 -->
                    </div>
                    <!-- END row -->

                    <div class="mb-10px mt-10px fs-10px">
                        <a href="#modal-widget-card" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                        <b class="text-body">WIDGET CARD</b>
                    </div>
                    <!-- BEGIN row -->
                    <div class="row">
                        <!-- BEGIN col-6 -->
                        <div class="col-sm-6">
                            <!-- BEGIN widget-card -->
                            <a href="#" class="widget-card rounded mb-20px" data-id="widget">
                                <div class="widget-card-cover rounded" style="background-image: url(../assets/images/gallery-portrait-11-thumb.jpg)"></div>
                                <div class="widget-card-content">
                                    <b class="text-white">Download and get free trial.</b>
                                </div>
                                <div class="widget-card-content bottom">
                                    <i class="fab fa-pushed fa-5x text-indigo"></i>
                                    <h4 class="text-white mt-10px"><b>Apple Draw<br>
                                        Photo Booth</b></h4>
                                    <h5 class="fs-12px text-white text-opacity-75 mb-0"><b>EASILY DRAW ON PHOTOS</b></h5>
                                </div>
                            </a>
                            <!-- END widget-card -->
                        </div>
                        <!-- END col-6 -->
                        <!-- BEGIN col-6 -->
                        <div class="col-sm-6">
                            <!-- BEGIN widget-card -->
                            <a href="#" class="widget-card rounded mb-20px" data-id="widget">
                                <div class="widget-card-cover rounded"></div>
                                <div class="widget-card-content">
                                    <h5 class="fs-12px text-body"><b>MAKING A DIFFERENCE</b></h5>
                                    <h4 class="mb-10px text-pink"><b>Apple Heart<br>
                                        Study App</b></h4>
                                    <i class="fa fa-heartbeat fa-5x text-pink text-opacity-50"></i>
                                </div>
                                <div class="widget-card-content bottom">
                                    <b class="text-body">Opt in and help heart research.</b>
                                </div>
                            </a>
                            <!-- END widget-card -->
                        </div>
                        <!-- END col-6 -->
                    </div>
                    <!-- END row -->

                    <div class="mb-10px mt-10px fs-10px">
                        <a href="#modal-widget-card-square" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                        <b class="text-body">WIDGET CARD SQUARE</b>
                    </div>
                    <!-- BEGIN row -->
                    <div class="row">
                        <!-- BEGIN col-3 -->
                        <div class="col-xs-6 col-sm-3">
                            <!-- BEGIN row -->
                            <div class="row gx-1 mb-1">
                                <!-- BEGIN col-6 -->
                                <div class="col-6">
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/login-bg-1-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/login-bg-2-thumb.jpg)"></div>
                                    </a>
                                </div>
                                <!-- END col-6 -->
                                <!-- BEGIN col-6 -->
                                <div class="col-6">
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/login-bg-3-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/login-bg-4-thumb.jpg)"></div>
                                    </a>
                                </div>
                                <!-- END col-6 -->
                            </div>
                            <!-- END row -->
                            <div class="fs-12px fw-bold text-body">Camera Roll</div>
                            <div class="fs-10px fw-bold text-body text-opacity-50 mb-3">2,711</div>
                        </div>
                        <!-- END col-3 -->
                        <!-- BEGIN col-3 -->
                        <div class="col-xs-6 col-sm-3">
                            <a href="#" class="widget-card rounded square mb-5px">
                                <div class="widget-card-cover" style="background-image: url(../assets/images/login-bg-7-thumb.jpg)">
                                    <span class="widget-card-cover-icon"><i class="fa fa-play fa-lg"></i></span>
                                </div>
                            </a>
                            <div class="fs-12px fw-bold text-body pt-2px">Videos</div>
                            <div class="fs-10px fw-bold text-body text-opacity-50 mb-3">31</div>
                        </div>
                        <!-- END col-3 -->
                        <!-- BEGIN col-3 -->
                        <div class="col-xs-6 col-sm-3">
                            <a href="#" class="widget-card rounded square mb-5px">
                                <div class="widget-card-cover" style="background-image: url(../assets/images/login-bg-10-thumb.jpg)">
                                    <div class="d-flex h-100 align-items-center justify-content-center">
                                        <div class="text-center">
                                            <div class="text-white fs-14px"><b>PORTRAITS OF</b></div>
                                            <div class="text-white text-opacity-75 fw-bold">2024</div>
                                        </div>
                                    </div>
                                </div>
                            </a>
                            <div class="fs-12px fw-bold text-body pt-2px">Memory 2024</div>
                            <div class="fs-10px fw-bold text-body text-opacity-50 mb-3">1,239</div>
                        </div>
                        <!-- END col-3 -->
                        <!-- BEGIN col-3 -->
                        <div class="col-xs-6 col-sm-3">
                            <!-- BEGIN row -->
                            <div class="row gx-1 mb-5px">
                                <!-- BEGIN col-3 -->
                                <div class="col-3">
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-1-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-2-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-3-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-4-thumb.jpg)"></div>
                                    </a>
                                </div>
                                <!-- END col-3 -->
                                <!-- BEGIN col-3 -->
                                <div class="col-3">
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-5-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-6-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-7-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-8-thumb.jpg)"></div>
                                    </a>
                                </div>
                                <!-- END col-3 -->
                                <!-- BEGIN col-3 -->
                                <div class="col-3">
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-9-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-10-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-11-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-12-thumb.jpg)"></div>
                                    </a>
                                </div>
                                <!-- END col-3 -->
                                <!-- BEGIN col-3 -->
                                <div class="col-3">
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-13-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-14-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-15-thumb.jpg)"></div>
                                    </a>
                                    <a href="#" class="widget-card rounded square mb-1">
                                        <div class="widget-card-cover" style="background-image: url(../assets/images/gallery-16-thumb.jpg)"></div>
                                    </a>
                                </div>
                                <!-- END col-3 -->
                            </div>
                            <!-- END row -->
                            <div class="fs-12px fw-bold text-body">Albums</div>
                            <div class="fs-10px fw-bold text-body text-opacity-50 mb-15px">8</div>
                        </div>
                        <!-- END col-3 -->
                    </div>
                    <!-- END row -->

                    <div class="mb-10px mt-10px fs-10px">
                        <a href="#modal-widget-stat" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                        <b class="text-body">WIDGET STAT</b>
                    </div>
                    <!-- BEGIN row -->
                    <div class="row gx-2 mb-20px">
                        <!-- BEGIN col-4 -->
                        <div class="col-lg-4 col-sm-6">
                            <div class="widget widget-stats bg-teal mb-7px">
                                <div class="stats-icon stats-icon-lg"><i class="fa fa-globe fa-fw"></i></div>
                                <div class="stats-content">
                                    <div class="stats-title">TODAY'S VISITS</div>
                                    <div class="stats-number">7,842,900</div>
                                    <div class="stats-progress progress">
                                        <div class="progress-bar" style="width: 70.1%;"></div>
                                    </div>
                                    <div class="stats-desc">Better than last week (70.1%)</div>
                                </div>
                            </div>
                        </div>
                        <!-- END col-4 -->
                        <!-- BEGIN col-4 -->
                        <div class="col-lg-4 col-sm-6">
                            <div class="widget widget-stats bg-blue mb-7px">
                                <div class="stats-icon stats-icon-lg"><i class="fa fa-dollar-sign fa-fw"></i></div>
                                <div class="stats-content">
                                    <div class="stats-title">TODAY'S PROFIT</div>
                                    <div class="stats-number">180,200</div>
                                    <div class="stats-progress progress">
                                        <div class="progress-bar" style="width: 40.5%;"></div>
                                    </div>
                                    <div class="stats-desc">Better than last week (40.5%)</div>
                                </div>
                            </div>
                        </div>
                        <!-- END col-4 -->
                        <!-- BEGIN col-4 -->
                        <div class="col-lg-4 col-sm-6">
                            <div class="widget widget-stats bg-purple mb-7px">
                                <div class="stats-icon stats-icon-lg"><i class="fa fa-archive fa-fw"></i></div>
                                <div class="stats-content">
                                    <div class="stats-title">NEW ORDERS</div>
                                    <div class="stats-number">38,900</div>
                                    <div class="stats-progress progress">
                                        <div class="progress-bar" style="width: 76.3%;"></div>
                                    </div>
                                    <div class="stats-desc">Better than last week (76.3%)</div>
                                </div>
                            </div>
                        </div>
                        <!-- END col-4 -->
                        <!-- BEGIN col-4 -->
                        <div class="col-lg-4 col-sm-6">
                            <div class="widget widget-stats bg-dark mb-7px">
                                <div class="stats-icon stats-icon-lg"><i class="fa fa-comment-alt fa-fw"></i></div>
                                <div class="stats-content">
                                    <div class="stats-title">NEW COMMENTS</div>
                                    <div class="stats-number">3,988</div>
                                    <div class="stats-progress progress">
                                        <div class="progress-bar" style="width: 54.9%;"></div>
                                    </div>
                                    <div class="stats-desc">Better than last week (54.9%)</div>
                                </div>
                            </div>
                        </div>
                        <!-- END col-4 -->
                        <!-- BEGIN col-4 -->
                        <div class="col-lg-4 col-sm-6">
                            <div class="widget widget-stats bg-orange mb-7px">
                                <div class="stats-icon stats-icon-lg"><i class="fa fa-file-alt fa-fw"></i></div>
                                <div class="stats-content">
                                    <div class="stats-title">PENDING INVOICE</div>
                                    <div class="stats-number">20</div>
                                    <div class="stats-progress progress">
                                        <div class="progress-bar" style="width: 23.5%;"></div>
                                    </div>
                                    <div class="stats-desc">More than last week (23.5%)</div>
                                </div>
                            </div>
                        </div>
                        <!-- END col-4 -->
                        <!-- BEGIN col-4 -->
                        <div class="col-lg-4 col-sm-6">
                            <div class="widget widget-stats bg-pink mb-7px">
                                <div class="stats-icon stats-icon-lg"><i class="fa fa-exclamation-triangle fa-fw"></i></div>
                                <div class="stats-content">
                                    <div class="stats-title">ERROR LOG</div>
                                    <div class="stats-number">5</div>
                                    <div class="stats-progress progress">
                                        <div class="progress-bar" style="width: 10.5%;"></div>
                                    </div>
                                    <div class="stats-desc">More than last week (10.5%)</div>
                                </div>
                            </div>
                        </div>
                        <!-- END col-4 -->
                    </div>
                    <!-- END row -->

                    <div class="mb-10px mt-10px fs-10px">
                        <a href="#modal-widget-chart" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                        <b class="text-body">WIDGET CHART</b>
                    </div>
                    <!-- BEGIN widget-chart -->
                    <div class="widget rounded mb-4" data-id="widget">
                        <!-- BEGIN widget-header -->
                        <div class="widget-header">
                            <h4 class="widget-header-title">Audience Overview</h4>
                            <div class="widget-header-icon"><a href="#" class="text-body text-opacity-50"><i class="fa fa-fw fa-upload"></i></a></div>
                            <div class="widget-header-icon"><a href="#" class="text-body text-opacity-50"><i class="fa fa-fw fa-cog"></i></a></div>
                        </div>
                        <!-- END widget-header -->
                        <!-- BEGIN widget-content -->
                        <div class="row m-0">
                            <div class="col widget-chart-content">
                                <div id="nv-stacked-area-chart" style="height: 108%"></div>
                            </div>
                            <div class="col-lg-4 p-3">
                                <div class="widget-chart-info">
                                    <h4 class="widget-chart-info-title">Total sales</h4>
                                    <p class="widget-chart-info-desc">Lorem ipsum dolor sit consectetur adipiscing elit.</p>
                                    <div class="widget-chart-info-progress">
                                        <b>Monthly Plan</b>
                                        <span class="float-end">70%</span>
                                    </div>
                                    <div class="progress h-10px">
                                        <div class="progress-bar progress-bar-striped progress-bar-animated rounded-pill" style="width: 70%;"></div>
                                    </div>
                                </div>
                                <hr>
                                <div class="widget-chart-info">
                                    <h4 class="widget-chart-info-title">Task progress</h4>
                                    <p class="widget-chart-info-desc">Vestibulum sollicitudin in lectus a cursus.</p>
                                    <div class="widget-chart-info-progress">
                                        <b>Marketing Research</b>
                                        <span class="float-end">74%</span>
                                    </div>
                                    <div class="progress h-10px mb-15px">
                                        <div class="progress-bar progress-bar-striped progress-bar-animated rounded-pill bg-indigo" style="width: 74%"></div>
                                    </div>
                                    <div class="widget-chart-info-progress">
                                        <b>Mobile App Development</b>
                                        <span class="float-end">25%</span>
                                    </div>
                                    <div class="progress h-10px mb-15px">
                                        <div class="progress-bar progress-bar-striped progress-bar-animated rounded-pill bg-green" style="width: 25%"></div>
                                    </div>
                                    <div class="widget-chart-info-progress">
                                        <b>Website Redesign</b>
                                        <span class="float-end">95%</span>
                                    </div>
                                    <div class="progress h-10px">
                                        <div class="progress-bar progress-bar-striped progress-bar-animated rounded-pill bg-orange" style="width: 95%"></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- END widget-content -->
                    </div>
                    <!-- END widget-chart -->

                    <div class="mb-10px mt-10px fs-10px">
                        <a href="#modal-widget-table" class="float-end text-body text-opacity-50 text-decoration-none me-3px fw-bold" data-bs-toggle="modal">source code</a>
                        <b class="text-body">WIDGET TABLE</b>
                    </div>
                    <!-- BEGIN widget-table -->
                    <div class="table-responsive">
                        <!-- BEGIN widget-table -->
                        <table class="table table-bordered widget-table rounded" data-id="widget">
                            <thead>
                                <tr class="text-nowrap">
                                    <th width="1%">Image</th>
                                    <th>Product Info</th>
                                    <th>Price</th>
                                    <th>Qty</th>
                                    <th>Total</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>
                                        <img src="assets/images/product-product-6.png" width="100">
                                    </td>
                                    <td>
                                        <h5 class="mb-1">Mavic Pro Combo</h5>
                                        <p class="fs-11px fw-bold text-body text-opacity-50 mb-3">Portable yet powerful, the Mavic Pro is your personal drone, ready to go with you everywhere.</p>
                                        <div class="progress h-10px rounded-pill mb-5px">
                                            <div class="progress-bar progress-bar-striped progress-bar-animated bg-orange fs-10px fw-bold" style="width: 30%;">30%</div>
                                        </div>
                                        <div class="clearfix fs-10px">
                                            status: 
							
                                  <b class="text-body">Shipped</b>
                                        </div>
                                    </td>
                                    <td class="text-nowrap">
                                        <b class="text-body">$999</b><br>
                                        <small><del>$1,202</del></small>
                                    </td>
                                    <td>1</td>
                                    <td>999.00</td>
                                    <td>
                                        <a href="#" class="btn btn-default btn-sm w-80px rounded-pill">Edit</a>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <img src="assets/images/product-product-7.png" width="100">
                                    </td>
                                    <td>
                                        <h5 class="mb-1">Inspire 2</h5>
                                        <p class="fs-11px fw-bold text-body text-opacity-50 mb-3">Cinematic aerial performance for filmmakers.</p>
                                        <div class="progress h-10px rounded-pill mb-5px">
                                            <div class="progress-bar progress-bar-striped progress-bar-animated bg-success fs-10px fw-bold" style="width: 100%;">100%</div>
                                        </div>
                                        <div class="clearfix fs-10px">
                                            status: 
							
                                  <b class="text-body">received</b>
                                        </div>
                                    </td>
                                    <td class="text-nowrap">
                                        <b class="text-body">$999</b><br>
                                        <small><del>$1,202</del></small>
                                    </td>
                                    <td>1</td>
                                    <td>999.00</td>
                                    <td>
                                        <a href="#" class="btn btn-default btn-sm w-80px rounded-pill">Edit</a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <!-- END widget-table -->
                    </div>
                    <!-- END table-responsive -->
                </div>
                <!-- END col-8 -->
            </div>
            <!-- END row -->


            <!-- BEGIN #modal-widget-todolist -->
            <div class="modal fade" id="modal-widget-map">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget Map</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-map -->

            <!-- BEGIN #modal-widget-todolist -->
            <div class="modal fade" id="modal-widget-todolist">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget Todolist</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-todolist -->

            <!-- BEGIN #modal-widget-chat-input -->
            <div class="modal fade" id="modal-widget-chat-input">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget Chat &amp; Input</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-chat-input -->

            <!-- BEGIN #modal-widget-list -->
            <div class="modal fade" id="modal-widget-list">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget List</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-list -->

            <!-- BEGIN #modal-widget-list-with-icon -->
            <div class="modal fade" id="modal-widget-list-with-icon">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget List with Icon</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-list -->

            <!-- BEGIN #modal-widget-img-icon -->
            <div class="modal fade" id="modal-widget-img-icon">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget Image / Icon</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-img-icon -->

            <!-- BEGIN #modal-widget-card -->
            <div class="modal fade" id="modal-widget-card">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget List Card</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-card -->

            <!-- BEGIN #modal-widget-card-square -->
            <div class="modal fade" id="modal-widget-card-square">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget List Card Square</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-card-square -->

            <!-- BEGIN #modal-widget-stat -->
            <div class="modal fade" id="modal-widget-stat">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget Stat</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-stat -->

            <!-- BEGIN #modal-widget-chart -->
            <div class="modal fade" id="modal-widget-chart">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget Chart</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-chart -->

            <!-- BEGIN #modal-widget-table -->
            <div class="modal fade" id="modal-widget-table">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title">Widget Table</h4>
                            <a href="#" data-bs-dismiss="modal" class="btn-close"></a>
                        </div>
                        <div class="modal-footer">
                            <a href="#" data-bs-dismiss="modal" class="btn btn-default">Close</a>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END #modal-widget-table -->
        </div>

        <hr />
        <h1>Dashboard v3</h1>

        <!-- BEGIN daterange-filter -->
        <div class="d-sm-flex align-items-center mb-3">
            <span class="btn btn-dark me-2 text-truncate" id="daterange-filter">
                <i class="fa fa-calendar fa-fw text-white text-opacity-50 ms-n1"></i>
                <span>1 Jun 2024 - 7 Jun 2024</span>
                <b class="caret ms-1 opacity-5"></b>
            </span>
            <div class="text-gray-600 fw-bold mt-2 mt-sm-0">compared to <span id="daterange-prev-date">24 Mar-30 Apr 2024</span></div>
        </div>
        <!-- END daterange-filter -->
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN card -->
                <div class="card border-0 mb-3 overflow-hidden bg-gray-800 text-white">
                    <!-- BEGIN card-body -->
                    <div class="card-body">
                        <!-- BEGIN row -->
                        <div class="row">
                            <!-- BEGIN col-7 -->
                            <div class="col-xl-7 col-lg-8">
                                <!-- BEGIN title -->
                                <div class="mb-3 text-gray-500">
                                    <b>TOTAL SALES</b>
                                    <span class="ms-2">
                                        <i class="fa fa-info-circle" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-title="Total sales" data-bs-placement="top" data-bs-content="Net sales (gross sales minus discounts and returns) plus taxes and shipping. Includes orders from all sales channels."></i>
                                    </span>
                                </div>
                                <!-- END title -->
                                <!-- BEGIN total-sales -->
                                <div class="d-flex mb-1">
                                    <h2 class="mb-0">$<span data-animation="number" data-value="64559.25">0.00</span></h2>
                                    <div class="ms-auto mt-n1 mb-n1">
                                        <div id="total-sales-sparkline"></div>
                                    </div>
                                </div>
                                <!-- END total-sales -->
                                <!-- BEGIN percentage -->
                                <div class="mb-3 text-gray-500">
                                    <i class="fa fa-caret-up"></i><span data-animation="number" data-value="33.21">0.00</span>% compare to last week
								
                                </div>
                                <!-- END percentage -->
                                <hr class="bg-white bg-opacity-50">
                                <!-- BEGIN row -->
                                <div class="row text-truncate">
                                    <!-- BEGIN col-6 -->
                                    <div class="col-6">
                                        <div class=" text-gray-500">Total sales order</div>
                                        <div class="fs-18px mb-5px fw-bold" data-animation="number" data-value="1568">0</div>
                                        <div class="progress h-5px rounded-3 bg-gray-900 mb-5px">
                                            <div class="progress-bar progress-bar-striped rounded-right bg-teal" data-animation="width" data-value="55%" style="width: 0%"></div>
                                        </div>
                                    </div>
                                    <!-- END col-6 -->
                                    <!-- BEGIN col-6 -->
                                    <div class="col-6">
                                        <div class=" text-gray-500">Avg. sales per order</div>
                                        <div class="fs-18px mb-5px fw-bold">$<span data-animation="number" data-value="41.20">0.00</span></div>
                                        <div class="progress h-5px rounded-3 bg-gray-900 mb-5px">
                                            <div class="progress-bar progress-bar-striped rounded-right" data-animation="width" data-value="55%" style="width: 0%"></div>
                                        </div>
                                    </div>
                                    <!-- END col-6 -->
                                </div>
                                <!-- END row -->
                            </div>
                            <!-- END col-7 -->
                            <!-- BEGIN col-5 -->
                            <div class="col-xl-5 col-lg-4 align-items-center d-flex justify-content-center">
                                <img src="assets/images/svg-img-1.svg" height="150px" class="d-none d-lg-block">
                            </div>
                            <!-- END col-5 -->
                        </div>
                        <!-- END row -->
                    </div>
                    <!-- END card-body -->
                </div>
                <!-- END card -->
            </div>
            <!-- END col-6 -->
            <!-- BEGIN col-6 -->
            <div class="col-xl-6">
                <!-- BEGIN row -->
                <div class="row">
                    <!-- BEGIN col-6 -->
                    <div class="col-sm-6">
                        <!-- BEGIN card -->
                        <div class="card border-0 text-truncate mb-3 bg-gray-800 text-white">
                            <!-- BEGIN card-body -->
                            <div class="card-body">
                                <!-- BEGIN title -->
                                <div class="mb-3 text-gray-500">
                                    <b class="mb-3">CONVERSION RATE</b>
                                    <span class="ms-2"><i class="fa fa-info-circle" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-title="Conversion Rate" data-bs-placement="top" data-bs-content="Percentage of sessions that resulted in orders from total number of sessions." data-original-title="" title=""></i></span>
                                </div>
                                <!-- END title -->
                                <!-- BEGIN conversion-rate -->
                                <div class="d-flex align-items-center mb-1">
                                    <h2 class="text-white mb-0"><span data-animation="number" data-value="2.19">0.00</span>%</h2>
                                    <div class="ms-auto">
                                        <div id="conversion-rate-sparkline"></div>
                                    </div>
                                </div>
                                <!-- END conversion-rate -->
                                <!-- BEGIN percentage -->
                                <div class="mb-4 text-gray-500 ">
                                    <i class="fa fa-caret-down"></i><span data-animation="number" data-value="0.50">0.00</span>% compare to last week
								
                                </div>
                                <!-- END percentage -->
                                <!-- BEGIN info-row -->
                                <div class="d-flex mb-2">
                                    <div class="d-flex align-items-center">
                                        <i class="fa fa-circle text-red fs-8px me-2"></i>
                                        Added to cart
									
                                    </div>
                                    <div class="d-flex align-items-center ms-auto">
                                        <div class="text-gray-500 small"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="262">0</span>%</div>
                                        <div class="w-50px text-end ps-2 fw-bold"><span data-animation="number" data-value="3.79">0.00</span>%</div>
                                    </div>
                                </div>
                                <!-- END info-row -->
                                <!-- BEGIN info-row -->
                                <div class="d-flex mb-2">
                                    <div class="d-flex align-items-center">
                                        <i class="fa fa-circle text-warning fs-8px me-2"></i>
                                        Reached checkout
									
                                    </div>
                                    <div class="d-flex align-items-center ms-auto">
                                        <div class="text-gray-500 small"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="11">0</span>%</div>
                                        <div class="w-50px text-end ps-2 fw-bold"><span data-animation="number" data-value="3.85">0.00</span>%</div>
                                    </div>
                                </div>
                                <!-- END info-row -->
                                <!-- BEGIN info-row -->
                                <div class="d-flex">
                                    <div class="d-flex align-items-center">
                                        <i class="fa fa-circle text-lime fs-8px me-2"></i>
                                        Sessions converted
									
                                    </div>
                                    <div class="d-flex align-items-center ms-auto">
                                        <div class="text-gray-500 small"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="57">0</span>%</div>
                                        <div class="w-50px text-end ps-2 fw-bold"><span data-animation="number" data-value="2.19">0.00</span>%</div>
                                    </div>
                                </div>
                                <!-- END info-row -->
                            </div>
                            <!-- END card-body -->
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-6 -->
                    <!-- BEGIN col-6 -->
                    <div class="col-sm-6">
                        <!-- BEGIN card -->
                        <div class="card border-0 text-truncate mb-3 bg-gray-800 text-white">
                            <!-- BEGIN card-body -->
                            <div class="card-body">
                                <!-- BEGIN title -->
                                <div class="mb-3 text-gray-500">
                                    <b class="mb-3">STORE SESSIONS</b>
                                    <span class="ms-2"><i class="fa fa-info-circle" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-title="Store Sessions" data-bs-placement="top" data-bs-content="Number of sessions on your online store. A session is a period of continuous activity from a visitor." data-original-title="" title=""></i></span>
                                </div>
                                <!-- END title -->
                                <!-- BEGIN store-session -->
                                <div class="d-flex align-items-center mb-1">
                                    <h2 class="text-white mb-0"><span data-animation="number" data-value="70719">0</span></h2>
                                    <div class="ms-auto">
                                        <div id="store-session-sparkline"></div>
                                    </div>
                                </div>
                                <!-- END store-session -->
                                <!-- BEGIN percentage -->
                                <div class="mb-4 text-gray-500 ">
                                    <i class="fa fa-caret-up"></i><span data-animation="number" data-value="9.5">0.00</span>% compare to last week
								
                                </div>
                                <!-- END percentage -->
                                <!-- BEGIN info-row -->
                                <div class="d-flex mb-2">
                                    <div class="d-flex align-items-center">
                                        <i class="fa fa-circle text-teal fs-8px me-2"></i>
                                        Mobile
									
                                    </div>
                                    <div class="d-flex align-items-center ms-auto">
                                        <div class="text-gray-500 small"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="25.7">0.00</span>%</div>
                                        <div class="w-50px text-end ps-2 fw-bold"><span data-animation="number" data-value="53210">0</span></div>
                                    </div>
                                </div>
                                <!-- END info-row -->
                                <!-- BEGIN info-row -->
                                <div class="d-flex mb-2">
                                    <div class="d-flex align-items-center">
                                        <i class="fa fa-circle text-blue fs-8px me-2"></i>
                                        Desktop
									
                                    </div>
                                    <div class="d-flex align-items-center ms-auto">
                                        <div class="text-gray-500 small"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="16.0">0.00</span>%</div>
                                        <div class="w-50px text-end ps-2 fw-bold"><span data-animation="number" data-value="11959">0</span></div>
                                    </div>
                                </div>
                                <!-- END info-row -->
                                <!-- BEGIN info-row -->
                                <div class="d-flex">
                                    <div class="d-flex align-items-center">
                                        <i class="fa fa-circle text-cyan fs-8px me-2"></i>
                                        Tablet
									
                                    </div>
                                    <div class="d-flex align-items-center ms-auto">
                                        <div class="text-gray-500 small"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="7.9">0.00</span>%</div>
                                        <div class="w-50px text-end ps-2 fw-bold"><span data-animation="number" data-value="5545">0</span></div>
                                    </div>
                                </div>
                                <!-- END info-row -->
                            </div>
                            <!-- END card-body -->
                        </div>
                        <!-- END card -->
                    </div>
                    <!-- END col-6 -->
                </div>
                <!-- END row -->
            </div>
            <!-- END col-6 -->
        </div>
        <!-- END row -->
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-8 -->
            <div class="col-xl-8 col-lg-6">
                <!-- BEGIN card -->
                <div class="card border-0 mb-3 bg-gray-800 text-white">
                    <div class="card-body">
                        <div class="mb-3 text-gray-500 "><b>VISITORS ANALYTICS</b> <span class="ms-2"><i class="fa fa-info-circle" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-title="Top products with units sold" data-bs-placement="top" data-bs-content="Products with the most individual units sold. Includes orders from all sales channels." data-original-title="" title=""></i></span></div>
                        <div class="row">
                            <div class="col-xl-3 col-4">
                                <h3 class="mb-1"><span data-animation="number" data-value="127.1">0</span>K</h3>
                                <div>New Visitors</div>
                                <div class="text-gray-500 small text-truncate"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="25.5">0.00</span>% from previous 7 days</div>
                            </div>
                            <div class="col-xl-3 col-4">
                                <h3 class="mb-1"><span data-animation="number" data-value="179.9">0</span>K</h3>
                                <div>Returning Visitors</div>
                                <div class="text-gray-500 small text-truncate"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="5.33">0.00</span>% from previous 7 days</div>
                            </div>
                            <div class="col-xl-3 col-4">
                                <h3 class="mb-1"><span data-animation="number" data-value="766.8">0</span>K</h3>
                                <div>Total Page Views</div>
                                <div class="text-gray-500 small text-truncate"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="0.323">0.00</span>% from previous 7 days</div>
                            </div>
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <div style="height: 269px">
                            <div id="visitors-line-chart" class="widget-chart-full-width" data-bs-theme="dark" style="height: 254px"></div>
                        </div>
                    </div>
                </div>
                <!-- END card -->
            </div>
            <!-- END col-8 -->
            <!-- BEGIN col-4 -->
            <div class="col-xl-4 col-lg-6">
                <!-- BEGIN card -->
                <div class="card border-0 mb-3 bg-gray-800 text-white">
                    <div class="card-body">
                        <div class="mb-2 text-gray-500">
                            <b>SESSION BY LOCATION</b>
                            <span class="ms-2"><i class="fa fa-info-circle" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-title="Total sales" data-bs-placement="top" data-bs-content="Net sales (gross sales minus discounts and returns) plus taxes and shipping. Includes orders from all sales channels."></i></span>
                        </div>
                        <div id="visitors-map" class="mb-2" style="height: 200px"></div>
                        <div>
                            <div class="d-flex align-items-center text-white mb-2">
                                <div class="widget-img widget-img-xs rounded bg-dark me-2 w-40px" style="background-image: url(../assets/images/us.jpg)"></div>
                                <div class="d-flex w-100">
                                    <div>United States</div>
                                    <div class="ms-auto text-gray-500"><span data-animation="number" data-value="39.85">0.00</span>%</div>
                                </div>
                            </div>
                            <div class="d-flex align-items-center text-white mb-2">
                                <div class="widget-img widget-img-xs rounded bg-dark me-2 w-40px" style="background-image: url(../assets/images/cn.jpg)"></div>
                                <div class="d-flex w-100">
                                    <div>China</div>
                                    <div class="ms-auto text-gray-500"><span data-animation="number" data-value="14.23">0.00</span>%</div>
                                </div>
                            </div>
                            <div class="d-flex align-items-center text-white mb-2">
                                <div class="widget-img widget-img-xs rounded bg-dark me-2 w-40px" style="background-image: url(../assets/images/de.jpg)"></div>
                                <div class="d-flex w-100">
                                    <div>Germany</div>
                                    <div class="ms-auto text-gray-500"><span data-animation="number" data-value="12.83">0.00</span>%</div>
                                </div>
                            </div>
                            <div class="d-flex align-items-center text-white mb-2">
                                <div class="widget-img widget-img-xs rounded bg-dark me-2 w-40px" style="background-image: url(../assets/images/fr.jpg)"></div>
                                <div class="d-flex w-100">
                                    <div>France</div>
                                    <div class="ms-auto text-gray-500"><span data-animation="number" data-value="11.14">0.00</span>%</div>
                                </div>
                            </div>
                            <div class="d-flex align-items-center text-white mb-0">
                                <div class="widget-img widget-img-xs rounded bg-dark me-2 w-40px" style="background-image: url(../assets/images/jp.jpg)"></div>
                                <div class="d-flex w-100">
                                    <div>Japan</div>
                                    <div class="ms-auto text-gray-500"><span data-animation="number" data-value="10.75">0.00</span>%</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END card -->
            </div>
            <!-- END col-4 -->
        </div>
        <!-- END row -->
        <!-- BEGIN row -->
        <div class="row">
            <!-- BEGIN col-4 -->
            <div class="col-xl-4 col-lg-6">
                <!-- BEGIN card -->
                <div class="card border-0 mb-3 bg-gray-900 text-white">
                    <!-- BEGIN card-body -->
                    <div class="card-body" style="background: no-repeat bottom right; background-image: url(../assets/images/img-4.svg); background-size: auto 60%;">
                        <!-- BEGIN title -->
                        <div class="mb-3 text-gray-500 ">
                            <b>SALES BY SOCIAL SOURCE</b>
                            <span class="text-gray-500 ms-2"><i class="fa fa-info-circle" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-title="Sales by social source" data-bs-placement="top" data-bs-content="Total online store sales that came from a social referrer source."></i></span>
                        </div>
                        <!-- END title -->
                        <!-- BEGIN sales -->
                        <h3 class="mb-10px">$<span data-animation="number" data-value="55547.89">0.00</span></h3>
                        <!-- END sales -->
                        <!-- BEGIN percentage -->
                        <div class="text-gray-500 mb-1px"><i class="fa fa-caret-up"></i><span data-animation="number" data-value="45.76">0.00</span>% increased</div>
                        <!-- END percentage -->
                    </div>
                    <!-- END card-body -->
                    <!-- BEGIN widget-list -->
                    <div class="widget-list rounded-bottom" data-bs-theme="dark">
                        <!-- BEGIN widget-list-item -->
                        <a href="#" class="widget-list-item rounded-0 pt-3px">
                            <div class="widget-list-media icon">
                                <i class="fab fa-apple bg-indigo text-white"></i>
                            </div>
                            <div class="widget-list-content">
                                <div class="widget-list-title">Apple Store</div>
                            </div>
                            <div class="widget-list-action text-nowrap text-gray-500">
                                $<span data-animation="number" data-value="34840.17">0.00</span>
                            </div>
                        </a>
                        <!-- END widget-list-item -->
                        <!-- BEGIN widget-list-item -->
                        <a href="#" class="widget-list-item">
                            <div class="widget-list-media icon">
                                <i class="fab fa-facebook-f bg-blue text-white"></i>
                            </div>
                            <div class="widget-list-content">
                                <div class="widget-list-title">Facebook</div>
                            </div>
                            <div class="widget-list-action text-nowrap text-gray-500">
                                $<span data-animation="number" data-value="12502.67">0.00</span>
                            </div>
                        </a>
                        <!-- END widget-list-item -->
                        <!-- BEGIN widget-list-item -->
                        <a href="#" class="widget-list-item">
                            <div class="widget-list-media icon">
                                <i class="fab fa-twitter bg-info text-white"></i>
                            </div>
                            <div class="widget-list-content">
                                <div class="widget-list-title">Twitter</div>
                            </div>
                            <div class="widget-list-action text-nowrap text-gray-500">
                                $<span data-animation="number" data-value="4799.20">0.00</span>
                            </div>
                        </a>
                        <!-- END widget-list-item -->
                        <!-- BEGIN widget-list-item -->
                        <a href="#" class="widget-list-item">
                            <div class="widget-list-media icon">
                                <i class="fab fa-google bg-red text-white"></i>
                            </div>
                            <div class="widget-list-content">
                                <div class="widget-list-title">Google Adwords</div>
                            </div>
                            <div class="widget-list-action text-nowrap text-gray-500">
                                $<span data-animation="number" data-value="3405.85">0.00</span>
                            </div>
                        </a>
                        <!-- END widget-list-item -->
                        <!-- BEGIN widget-list-item -->
                        <a href="#" class="widget-list-item pb-3px rounded-bottom">
                            <div class="widget-list-media icon">
                                <i class="fab fa-instagram bg-pink text-white"></i>
                            </div>
                            <div class="widget-list-content">
                                <div class="widget-list-title">Instagram</div>
                            </div>
                            <div class="widget-list-action text-nowrap text-gray-500">
                                $<span data-animation="number" data-value="0.00">0.00</span>
                            </div>
                        </a>
                        <!-- END widget-list-item -->
                    </div>
                    <!-- END widget-list -->
                </div>
                <!-- END card -->
            </div>
            <!-- END col-4 -->
            <!-- END col-4 -->
            <!-- BEGIN col-4 -->
            <div class="col-xl-4 col-lg-6">
                <!-- BEGIN card -->
                <div class="card border-0 mb-3 bg-gray-800 text-white">
                    <!-- BEGIN card-body -->
                    <div class="card-body">
                        <!-- BEGIN title -->
                        <div class="mb-3 text-gray-500">
                            <b>TOP PRODUCTS BY UNITS SOLD</b>
                            <span class="ms-2 "><i class="fa fa-info-circle" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-title="Top products with units sold" data-bs-placement="top" data-bs-content="Products with the most individual units sold. Includes orders from all sales channels."></i></span>
                        </div>
                        <!-- END title -->
                        <!-- BEGIN product -->
                        <div class="d-flex align-items-center mb-15px">
                            <div class="widget-img rounded-3 me-10px bg-white p-3px w-30px">
                                <div class="h-100 w-100" style="background: url(../assets/images/product-8.jpg) center no-repeat; background-size: auto 100%;"></div>
                            </div>
                            <div class="text-truncate">
                                <div>Apple iPhone XR (2024)</div>
                                <div class="text-gray-500">$799.00</div>
                            </div>
                            <div class="ms-auto text-center">
                                <div class="fs-13px"><span data-animation="number" data-value="195">0</span></div>
                                <div class="text-gray-500 fs-10px">sold</div>
                            </div>
                        </div>
                        <!-- END product -->
                        <!-- BEGIN product -->
                        <div class="d-flex align-items-center mb-15px">
                            <div class="widget-img rounded-3 me-10px bg-white p-3px w-30px">
                                <div class="h-100 w-100" style="background: url(../assets/images/product-9.jpg) center no-repeat; background-size: auto 100%;"></div>
                            </div>
                            <div class="text-truncate">
                                <div>Apple iPhone XS (2024)</div>
                                <div class="text-gray-500">$1,199.00</div>
                            </div>
                            <div class="ms-auto text-center">
                                <div class="fs-13px"><span data-animation="number" data-value="185">0</span></div>
                                <div class="text-gray-500 fs-10px">sold</div>
                            </div>
                        </div>
                        <!-- END product -->
                        <!-- BEGIN product -->
                        <div class="d-flex align-items-center mb-15px">
                            <div class="widget-img rounded-3 me-10px bg-white p-3px w-30px">
                                <div class="h-100 w-100" style="background: url(../assets/images/product-10.jpg) center no-repeat; background-size: auto 100%;"></div>
                            </div>
                            <div class="text-truncate">
                                <div>Apple iPhone XS Max (2024)</div>
                                <div class="text-gray-500">$3,399</div>
                            </div>
                            <div class="ms-auto text-center">
                                <div class="fs-13px"><span data-animation="number" data-value="129">0</span></div>
                                <div class="text-gray-500 fs-10px">sold</div>
                            </div>
                        </div>
                        <!-- END product -->
                        <!-- BEGIN product -->
                        <div class="d-flex align-items-center mb-15px">
                            <div class="widget-img rounded-3 me-10px bg-white p-3px w-30px">
                                <div class="h-100 w-100" style="background: url(../assets/images/product-11.jpg) center no-repeat; background-size: auto 100%;"></div>
                            </div>
                            <div class="text-truncate">
                                <div>Huawei Y5 (2024)</div>
                                <div class="text-gray-500">$99.00</div>
                            </div>
                            <div class="ms-auto text-center">
                                <div class="fs-13px"><span data-animation="number" data-value="96">0</span></div>
                                <div class="text-gray-500 fs-10px">sold</div>
                            </div>
                        </div>
                        <!-- END product -->
                        <!-- BEGIN product -->
                        <div class="d-flex align-items-center">
                            <div class="widget-img rounded-3 me-10px bg-white p-3px w-30px">
                                <div class="h-100 w-100" style="background: url(../assets/images/product-12.jpg) center no-repeat; background-size: auto 100%;"></div>
                            </div>
                            <div class="text-truncate">
                                <div>Huawei Nova 4 (2024)</div>
                                <div class="text-gray-500">$499.00</div>
                            </div>
                            <div class="ms-auto text-center">
                                <div class="fs-13px"><span data-animation="number" data-value="55">0</span></div>
                                <div class="text-gray-500 fs-10px">sold</div>
                            </div>
                        </div>
                        <!-- END product -->
                    </div>
                    <!-- END card-body -->
                </div>
                <!-- END card -->
            </div>
            <!-- END col-4 -->
            <!-- BEGIN col-4 -->
            <div class="col-xl-4 col-lg-6">
                <!-- BEGIN card -->
                <div class="card border-0 mb-3 bg-gray-800 text-white">
                    <!-- BEGIN card-body -->
                    <div class="card-body">
                        <!-- BEGIN title -->
                        <div class="mb-3 text-gray-500 ">
                            <b>MARKETING CAMPAIGN</b>
                            <span class="ms-2"><i class="fa fa-info-circle" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-title="Marketing Campaign" data-bs-placement="top" data-bs-content="Campaign that run for getting more returning customers."></i></span>
                        </div>
                        <!-- END title -->
                        <!-- BEGIN row -->
                        <div class="row align-items-center pb-1px">
                            <!-- BEGIN col-4 -->
                            <div class="col-4">
                                <div class="h-100px d-flex align-items-center justify-content-center">
                                    <img src="assets/images/svg-img-2.svg" class="mw-100 mh-100">
                                </div>
                            </div>
                            <!-- END col-4 -->
                            <!-- BEGIN col-8 -->
                            <div class="col-8">
                                <div class="mb-2px text-truncate">Email Marketing Campaign</div>
                                <div class="mb-2px  text-gray-500  small">Mon 12/6 - Sun 18/6</div>
                                <div class="d-flex align-items-center mb-2px">
                                    <div class="flex-grow-1">
                                        <div class="progress h-5px rounded-pill bg-white bg-opacity-10">
                                            <div class="progress-bar progress-bar-striped bg-indigo" data-animation="width" data-value="80%" style="width: 0%"></div>
                                        </div>
                                    </div>
                                    <div class="ms-2 small w-30px text-center"><span data-animation="number" data-value="80">0</span>%</div>
                                </div>
                                <div class="text-gray-500 small mb-15px text-truncate">
                                    57.5% people click the email
								
                                </div>
                                <a href="#" class="btn btn-xs btn-indigo fs-10px ps-2 pe-2">View campaign</a>
                            </div>
                            <!-- END col-8 -->
                        </div>
                        <!-- END row -->
                        <hr class=" bg-white bg-opacity-20 mt-20px mb-20px">
                        <!-- BEGIN row -->
                        <div class="row align-items-center">
                            <!-- BEGIN col-4 -->
                            <div class="col-4">
                                <div class="h-100px d-flex align-items-center justify-content-center">
                                    <img src="assets/images/svg-img-3.svg" class="mw-100 mh-100">
                                </div>
                            </div>
                            <!-- END col-4 -->
                            <!-- BEGIN col-8 -->
                            <div class="col-8">
                                <div class="mb-2px text-truncate">Facebook Marketing Campaign</div>
                                <div class="mb-2px  text-gray-500  small">Sat 10/6 - Sun 18/6</div>
                                <div class="d-flex align-items-center mb-2px">
                                    <div class="flex-grow-1">
                                        <div class="progress h-5px rounded-pill bg-white bg-opacity-10">
                                            <div class="progress-bar progress-bar-striped bg-warning" data-animation="width" data-value="60%" style="width: 0%"></div>
                                        </div>
                                    </div>
                                    <div class="ms-2 small w-30px text-center"><span data-animation="number" data-value="60">0</span>%</div>
                                </div>
                                <div class="text-gray-500 small mb-15px text-truncate">
                                    +124k visitors from facebook
								
                                </div>
                                <a href="#" class="btn btn-xs btn-warning fs-10px ps-2 pe-2">View campaign</a>
                            </div>
                            <!-- END col-8 -->
                        </div>
                        <!-- END row -->
                    </div>
                    <!-- END card-body -->
                </div>
                <!-- END card -->
            </div>
            <!-- END col-4 -->
        </div>
        <!-- END row -->


        <hr />
        <h1>Highcharts</h1>
        <div class="row">
            <!-- BEGIN col-4 -->
            <div class="col-xl-6">
                <figure class="highcharts-figure">
                    <div id="ColumnGraphcontainer"></div>
                </figure>
            </div>
            <div class="col-xl-6">
                <figure class="highcharts-figure">
                    <div id="ColumnStackGraphcontainer"></div>

                </figure>
            </div>
        </div>
        <div class="row">
            <!-- BEGIN col-4 -->
            <div class="col-xl-6">
                <figure class="highcharts-figure">
                    <div id="DonutGraphcontainer"></div>
                </figure>
            </div>
            <div class="col-xl-6">
                <figure class="highcharts-figure">
                    <div id="DonutDrilldownGraphcontainer"></div>

                </figure>
            </div>
        </div>
        <div class="row">
            <!-- BEGIN col-4 -->
            <div class="col-xl-6">
                <figure class="highcharts-figure">
                    <div id="Columncontainer"></div>
                </figure>
            </div>
            <div class="col-xl-6">
                <figure class="highcharts-figure">
                    <div id="ColumnComparisionGraphcontainer"></div>
                </figure>
            </div>
        </div>
        <div class="row col-xl-12">
            <%--<div class="col-xl-12">--%>
            <figure class="highcharts-figure">
                <div id="areaGraphcontainer"></div>
            </figure>
            <%--</div>--%>
        </div>


    </div>
    <!-- END #content -->
    <script>

        $(function () {

            //// Using jQuery to listen for the "change" event
            //$('.date_picker_Month_asp').on('change', function () {
            //    alert('Selected Month-Year: ' + $(this).val());
            //}); 
            // Use `blur` to capture when the field loses focus
            //$('.date_picker_Month_asp').on('blur', function () {
            //    alert('Selected Month-Year: ' + $(this).val());

            //});

            //// Alternatively, use `keyup` event if the user manually types in the field
            //$('.date_picker_Month_asp').on('keyup', function () {
            //    alert('Selected Month-Year: ' + $(this).val());
            //});


            //var pathName = window.location.pathname; // Get the path, e.g., "/home.aspx"
            //var FormUrl = pathName.substring(pathName.lastIndexOf('/') + 1); // Extract "home.aspx"
            //// Example: Store the active menu URL in sessionStorage
            //sessionStorage.setItem("activeMenuUrl", FormUrl); // Replace with your logic
            //sessionStorage.setItem("activeMenuId", "Home_1");
            // This would be in the child page's script (e.g., addrole.aspx)
            /* sessionStorage.setItem("activeMenuId", "Nested_SubMenu");*/
            // Add functionality to the clear icon
            const clearIcon = document.querySelector('.clear-icon');
            const dateInput = document.querySelector('.datepicker-default');
            const clearIcon1 = document.querySelector('.clear-icon1');
            //const dateInput = document.querySelector('.datepicker-disabled-past');
            const clearIcon2 = document.querySelector('.clear-icon2');
            const clearIcon3 = document.querySelector('.clear-icon3');
            const clearIcon4 = document.querySelector('.clear-icon4');
            const clearIcon5 = document.querySelector('.clear-icon5');
            const clearIcon6 = document.querySelector('.clear-icon6');
            //const dateInput2 = document.querySelector('.input-daterange');

            clearIcon.addEventListener('click', () => {
                //dateInput = document.querySelector('.datepicker-default');
                dateInput.value = ''; // Clear the input field
                $('.datepicker-default').datepicker('update', ''); // Clear the datepicker selection
            });
            clearIcon1.addEventListener('click', () => {
                const dateInput1 = document.querySelector('.datepicker-disabled-past');
                dateInput1.value = ''; // Clear the input field
                $('.datepicker-disabled-past').datepicker('update', ''); // Clear the datepicker selection
            });

            clearIcon3.addEventListener('click', () => {
                const dateInput2 = document.querySelector('.timepicker');
                dateInput2.value = ''; // Clear the input field
                //$('.timepicker').timepicker('update', ''); // Clear the datepicker selection
            });
            clearIcon2.addEventListener('click', () => {
                document.querySelector('.input-daterange [name="start"]').value = '';
                document.querySelector('.input-daterange [name="end"]').value = '';
                $('.input-daterange').datepicker('update', ''); // Reset the datepicker UI
            });
            clearIcon4.addEventListener('click', () => {
                const dateInput1 = document.querySelector('.datepicker-disabled-past');
                dateInput1.value = ''; // Clear the input field
                $('.monthYearPicker').datepicker('update', ''); // Clear the datepicker selection
            });
            clearIcon5.addEventListener('click', () => {
                const dateInput1 = document.querySelector('.date_picker_Month');
                dateInput1.value = ''; // Clear the input field
                $('.date_picker_Month').datepicker('update', ''); // Clear the datepicker selection
            });
            clearIcon6.addEventListener('click', () => {
                const dateInput1 = document.querySelector('.monthYearPicker');
                dateInput1.value = ''; // Clear the input field
                $('.monthYearPicker').datepicker('update', ''); // Clear the datepicker selection
            });


            // Hansontable Search By Column
            // Initialize Handsontable
            const HansontableSearchByColumncontainer = document.querySelector('#hotTable');
            const SearchByColumnhot = new Handsontable(HansontableSearchByColumncontainer, {
                data: [
                    { brand: 'Jetpulse', model: 'Racing Socks', price: 30, sellDate: 'Oct 11, 2023', sellTime: '01:23 AM', inStock: false },
                    { brand: 'Gigabox', model: 'HL Mountain Frame', price: 1890.9, sellDate: 'May 3, 2023', sellTime: '11:27 AM', inStock: false },
                    { brand: 'Camido', model: 'Cycling Cap', price: 130.1, sellDate: 'Mar 27, 2023', sellTime: '03:17 AM', inStock: true },
                    { brand: 'Chatterpoint', model: 'Road Tire Tube', price: 59, sellDate: 'Aug 28, 2023', sellTime: '08:01 AM', inStock: true },
                    { brand: 'Eidel', model: 'HL Road Tire', price: 279.99, sellDate: 'Oct 2, 2023', sellTime: '01:23 AM', inStock: true },
                ],
                columns: [
                    { title: 'Brand', type: 'text', data: 'brand' },
                    { title: 'Model', type: 'text', data: 'model' },
                    { title: 'Price', type: 'numeric', data: 'price', numericFormat: { pattern: '$ 0,0.00', culture: 'en-US' } },
                    { title: 'Date', type: 'date', data: 'sellDate', dateFormat: 'MMM D, YYYY', correctFormat: true, className: 'htRight' },
                    { title: 'Time', type: 'time', data: 'sellTime', timeFormat: 'hh:mm A', correctFormat: true, className: 'htRight' },
                    { title: 'In stock', type: 'checkbox', data: 'inStock', className: 'htCenter' },
                ],
                filters: true,
                // enable the column menu for all columns
                // but display only the 'Filter by value' list and the 'OK' and 'Cancel' buttons
                dropdownMenu: {
                    items: {
                        filter_by_value: {
                            // hide the 'Filter by value' list from all columns but the first one
                            hidden() {
                                return this.getSelectedRangeLast().to.col > 0;
                            },
                        },
                        filter_action_bar: {
                            // hide the 'OK' and 'Cancel' buttons from all columns but the first one
                            hidden() {
                                return this.getSelectedRangeLast().to.col > 0;
                            },
                        },
                        clear_column: {
                            // hide the 'Clear column' menu item from the first column
                            hidden() {
                                return this.getSelectedRangeLast().to.col < 1;
                            },
                        },
                    },
                },
                //dropdownMenu: true,
                colHeaders: true,
                rowHeaders: true,
                width: '100%',
                height: 'auto',
                stretchH: 'all', // Stretch columns to fill the table width
                licenseKey: 'non-commercial-and-evaluation',
            });

            // Add filtering functionality
            document.querySelector('#filterField').addEventListener('keyup', function (event) {
                const columnSelector = document.querySelector('#columns');
                const columnValue = columnSelector.value;
                const filtersPlugin = SearchByColumnhot.getPlugin('filters');

                filtersPlugin.removeConditions(Number(columnValue));
                filtersPlugin.addCondition(Number(columnValue), 'contains', [event.target.value]);
                filtersPlugin.filter();
            });

            // Clear filter functionality
            document.querySelector('#clearFilter').addEventListener('click', function () {
                const filtersPlugin = SearchByColumnhot.getPlugin('filters');
                filtersPlugin.clearConditions();
                filtersPlugin.filter();
                document.querySelector('#filterField').value = '';
            });

            // Handson Table Caluclation Sheet


            const dataSheet1 = [
                ['10.26', null, 'Sum', '=SUM(A:A)'],
                ['20.12', null, 'Average', '=AVERAGE(A:A)'],
                ['30.01', null, 'Median', '=MEDIAN(A:A)'],
                ['40.29', null, 'MAX', '=MAX(A:A)'],
                ['50.18', null, 'MIN', '=MIN(A1:A5)'],
            ];

            const dataSheet2 = [
                ['Is A1 in Sheet1 > 10?', '=IF(Sheet1!A1>10,"TRUE","FALSE")'],
                ['Is A:A in Sheet > 150?', '=IF(SUM(Sheet1!A:A)>150,"TRUE","FALSE")'],
                ['How many blank cells are in the Sheet1?', '=COUNTBLANK(Sheet1!A1:D5)'],
                ['Generate a random number', '=RAND()'],
                ['Number of sheets in this workbook', '=SHEETS()'],
            ];

            // create an external HyperFormula instance
            const hyperformulaInstance = HyperFormula.buildEmpty({
                // to use an external HyperFormula instance,
                // initialize it with the `'internal-use-in-handsontable'` license key
                licenseKey: 'internal-use-in-handsontable',
            });

            const CellCaluclationsexample1container1 = document.querySelector('#CellCaluclationsexample1');

            new Handsontable(CellCaluclationsexample1container1, {
                data: dataSheet1,
                colHeaders: true,
                rowHeaders: true,
                height: 'auto',
                formulas: {
                    engine: hyperformulaInstance,
                    sheetName: 'Sheet1',
                },
                autoWrapRow: true,
                autoWrapCol: true,
                stretchH: 'all', // Stretch columns to fill the table width
                licenseKey: 'non-commercial-and-evaluation',
            });

            const CellCaluclationsexample2container2 = document.querySelector('#CellCaluclationsexample2');

            new Handsontable(CellCaluclationsexample2container2, {
                data: dataSheet2,
                colHeaders: true,
                rowHeaders: true,
                height: 'auto',
                formulas: {
                    engine: hyperformulaInstance,
                    sheetName: 'Sheet2',
                },
                autoWrapRow: true,
                autoWrapCol: true,
                stretchH: 'all', // Stretch columns to fill the table width
                licenseKey: 'non-commercial-and-evaluation',
            });
            // Handson Table Caluclation Formulas

            const dataCaluclation = [
                ['150', '643', '0.32', '11', '=A1*(B1*C1)+D1'],
                ['172', '474', '0.51', '11', '=A2*(B2*C2)+D2'],
                ['188', '371', '0.59', '11', '=A3*(B3*C3)+D3'],
                ['162', '731', '0.21', '10', '=A4*(B4*C4)+D4'],
                ['133', '682', '0.81', '9', '=A5*(B5*C5)+D5'],
                ['87', '553', '0.66', '10', '=A6*(B6*C6)+D6'],
                ['26', '592', '0.62', '11', '=A7*(B7*C7)+D7'],
                ['110', '461', '0.73', '9', '=A8*(B8*C8)+D8'],
                ['50', '346', '0.52', '15', '=A9*(B9*C9)+D9'],
                ['160', '423', '0.82', '11', '=A10*(B10*C10)+D10'],
                ['30', '216', '0.26', '9', '=A11*(B11*C11)+D11'],
                ['39', '473', '0.44', '5', '=A12*(B12*C12)+D12'],
                ['96', '490', '0.43', '5', '=A13*(B13*C13)+D13'],
                ['108', '176', '0.71', '7', '=A14*(B14*C14)+D14'],
                ['46', '586', '0.01', '14', '=A15*(B15*C15)+D15'],
                ['97', '514', '0.7', '14', '=A16*(B16*C16)+D16'],
                ['161', '717', '0.01', '13', '=A17*(B17*C17)+D17'],
                ['58', '123', '0.4', '8', '=A18*(B18*C18)+D18'],
                ['92', '739', '0.76', '14', '=A19*(B19*C19)+D19'],
                ['5', '320', '0.52', '13', '=A20*(B20*C20)+D20'],
                ['158', '480', '0.65', '5', '=A21*(B21*C21)+D21'],
                ['121', '373', '0.66', '8', '=A22*(B22*C22)+D22'],
                ['61', '704', '0.95', '7', '=A23*(B23*C23)+D23'],
                ['155', '452', '0.71', '10', '=A24*(B24*C24)+D24'],
                ['162', '693', '0.73', '11', '=A25*(B25*C25)+D25'],
                ['46', '75', '0.14', '15', '=A26*(B26*C26)+D26'],
                ['47', '691', '0.58', '15', '=A27*(B27*C27)+D27'],
                ['104', '346', '0.04', '7', '=A28*(B28*C28)+D28'],
                ['101', '717', '0.87', '5', '=A29*(B29*C29)+D29'],
                ['150', '487', '0.26', '15', '=A30*(B30*C30)+D30'],
                ['42', '465', '0.09', '14', '=A31*(B31*C31)+D31'],
                ['144', '337', '0.72', '7', '=A32*(B32*C32)+D32'],
                ['195', '138', '0.3', '6', '=A33*(B33*C33)+D33'],
                ['199', '717', '0.16', '6', '=A34*(B34*C34)+D34'],
                ['110', '236', '0.91', '9', '=A35*(B35*C35)+D35'],
                ['51', '351', '0.81', '13', '=A36*(B36*C36)+D36'],
                ['69', '221', '0.64', '9', '=A37*(B37*C37)+D37'],
                ['53', '125', '0.28', '12', '=A38*(B38*C38)+D38'],
                ['168', '428', '0.68', '9', '=A39*(B39*C39)+D39'],
                ['58', '361', '0.36', '5', '=A40*(B40*C40)+D40'],
                ['152', '213', '0.13', '13', '=A41*(B41*C41)+D41'],
                ['66', '431', '0.93', '10', '=A42*(B42*C42)+D42'],
                ['112', '108', '0.5', '14', '=A43*(B43*C43)+D43'],
                ['50', '127', '0.7', '7', '=A44*(B44*C44)+D44'],
                ['31', '200', '0.15', '14', '=A45*(B45*C45)+D45'],
                ['132', '654', '0.81', '8', '=A46*(B46*C46)+D46'],
                ['45', '438', '0.79', '6', '=A47*(B47*C47)+D47'],
                ['197', '615', '0.63', '7', '=A48*(B48*C48)+D48'],
                ['190', '592', '0.37', '8', '=A49*(B49*C49)+D49'],
                ['184', '419', '0.78', '8', '=A50*(B50*C50)+D50'],
                ['169', '58', '0.13', '7', '=A51*(B51*C51)+D51'],
                ['152', '324', '0.58', '5', '=A52*(B52*C52)+D52'],
                ['182', '713', '0.53', '5', '=A53*(B53*C53)+D53'],
                ['141', '576', '0.63', '12', '=A54*(B54*C54)+D54'],
                ['169', '429', '0.14', '13', '=A55*(B55*C55)+D55'],
                ['39', '694', '0.98', '13', '=A56*(B56*C56)+D56'],
                ['71', '361', '0.3', '13', '=A57*(B57*C57)+D57'],
                ['148', '540', '0.89', '6', '=A58*(B58*C58)+D58'],
                ['116', '52', '0.3', '7', '=A59*(B59*C59)+D59'],
                ['96', '395', '0.28', '7', '=A60*(B60*C60)+D60'],
                ['35', '222', '0.86', '13', '=A61*(B61*C61)+D61'],
                ['16', '430', '0.8', '8', '=A62*(B62*C62)+D62'],
                ['194', '357', '0.72', '9', '=A63*(B63*C63)+D63'],
                ['24', '498', '0.7', '7', '=A64*(B64*C64)+D64'],
                ['170', '142', '0.52', '5', '=A65*(B65*C65)+D65'],
                ['184', '614', '0.68', '9', '=A66*(B66*C66)+D66'],
                ['153', '524', '0.15', '9', '=A67*(B67*C67)+D67'],
                ['88', '620', '0.39', '15', '=A68*(B68*C68)+D68'],
                ['57', '452', '0.11', '6', '=A69*(B69*C69)+D69'],
                ['62', '493', '0.03', '11', '=A70*(B70*C70)+D70'],
                ['123', '431', '0.75', '15', '=A71*(B71*C71)+D71'],
                ['77', '113', '0.63', '12', '=A72*(B72*C72)+D72'],
                ['199', '208', '0.07', '6', '=A73*(B73*C73)+D73'],
                ['149', '514', '0.42', '12', '=A74*(B74*C74)+D74'],
                ['191', '334', '0.78', '13', '=A75*(B75*C75)+D75'],
                ['150', '643', '0.32', '11', '=A76*(B76*C76)+D76'],
                ['130', '721', '0.62', '5', '=A77*(B77*C77)+D77'],
                ['179', '517', '0.1', '8', '=A78*(B78*C78)+D78'],
                ['98', '31', '0.01', '10', '=A79*(B79*C79)+D79'],
                ['175', '509', '0.7', '11', '=A80*(B80*C80)+D80'],
                ['11', '569', '0.37', '7', '=A81*(B81*C81)+D81'],
                ['184', '630', '0.19', '6', '=A82*(B82*C82)+D82'],
                ['27', '165', '0.51', '13', '=A83*(B83*C83)+D83'],
                ['186', '417', '0.85', '15', '=A84*(B84*C84)+D84'],
                ['20', '741', '0.76', '11', '=A85*(B85*C85)+D85'],
                ['153', '640', '0.28', '6', '=A86*(B86*C86)+D86'],
                ['161', '542', '0.43', '14', '=A87*(B87*C87)+D87'],
                ['98', '344', '0.77', '6', '=A88*(B88*C88)+D88'],
                ['30', '400', '0.71', '13', '=A89*(B89*C89)+D89'],
                ['73', '91', '0.78', '8', '=A90*(B90*C90)+D90'],
                ['158', '72', '0.66', '12', '=A91*(B91*C91)+D91'],
                ['122', '35', '0.32', '15', '=A92*(B92*C92)+D92'],
                ['33', '99', '0.92', '9', '=A93*(B93*C93)+D93'],
                ['107', '538', '0.75', '10', '=A94*(B94*C94)+D94'],
                ['15', '563', '0.32', '6', '=A95*(B95*C95)+D95'],
                ['168', '572', '0.71', '6', '=A96*(B96*C96)+D96'],
                ['135', '217', '0.49', '12', '=A97*(B97*C97)+D97'],
                ['11', '595', '0.03', '13', '=A98*(B98*C98)+D98'],
                ['41', '739', '0.88', '11', '=A99*(B99*C99)+D99'],
                ['144', '289', '0.87', '13', '=A100*(B100*C100)+D100'],
                ['Sum', 'Average', 'Average', 'Sum', 'Sum'],
                [
                    '=SUM(A1:A100)',
                    '=AVERAGE(B1:B100)',
                    '=AVERAGE(C1:C100)',
                    '=SUM(D1:D100)',
                    '=SUM(E1:E100)',
                ],
            ];

            const handsontableCellCaluclationsexamplecontainer = document.querySelector('#handsontableCellCaluclationsexample');

            new Handsontable(handsontableCellCaluclationsexamplecontainer, {
                data: dataCaluclation,
                formulas: {
                    engine: HyperFormula,
                },
                colHeaders: ['Qty', 'Unit price', 'Discount', 'Freight', 'Total due (fx)'],
                fixedRowsBottom: 2,
                stretchH: 'all',
                height: 500,
                autoWrapRow: true,
                autoWrapCol: true,
                menubar: true,
                columnSorting: true,
                // enable filtering
                filters: true,
                // enable the column menu, but display only the filter menu items
                dropdownMenu: ['filter_by_condition', 'filter_by_value', 'filter_action_bar'],
                licenseKey: 'non-commercial-and-evaluation',
            });

            //Handson Table Merg Cells
            // generate an array of arrays with dummy data
            const dataval = new Array(100) // number of rows
                .fill(null)
                .map((_, row) =>
                    new Array(50) // number of columns
                        .fill(null)
                        .map((_, column) => `${row}, ${column}`)
                );

            const handsontableMergCellsexamplecontainer = document.querySelector('#handsontableMergCellsexample');

            new Handsontable(handsontableMergCellsexamplecontainer, {
                data: dataval,
                height: 320,
                colWidths: 47,
                rowHeaders: true,
                colHeaders: true,
                contextMenu: true,
                mergeCells: [
                    { row: 1, col: 1, rowspan: 3, colspan: 3 },
                    { row: 3, col: 4, rowspan: 2, colspan: 2 },
                    { row: 5, col: 6, rowspan: 3, colspan: 3 },
                ],
                autoWrapRow: true,
                autoWrapCol: true,
                licenseKey: 'non-commercial-and-evaluation',
            });


            // Handson Table Merg Cells example 2

            const container = document.querySelector('#handsontableMergCellsexample1');

            new Handsontable(container, {
                data: dataval,
                colWidths: 100,
                height: 320,
                rowHeaders: true,
                colHeaders: true,
                contextMenu: true,
                licenseKey: 'non-commercial-and-evaluation',
                mergeCells: [
                    { row: 1, col: 1, rowspan: 3, colspan: 3 },
                    { row: 3, col: 4, rowspan: 2, colspan: 2 },
                ],
                className: 'htCenter',
                cell: [
                    { row: 0, col: 0, className: 'htRight' },
                    { row: 1, col: 1, className: 'htLeft htMiddle' },
                    { row: 3, col: 4, className: 'htLeft htBottom' },
                ],
                afterSetCellMeta(row, col, key, val) {
                    //console.log('cell meta changed', row, col, key, val);
                },
                autoWrapRow: true,
                autoWrapCol: true,
            });

            //Handson Table Get Data
            // Initialize Handsontable
            const handsontableHandsonTableGetDataForSelectedFeildexamplecontainer = document.querySelector('#handsontableHandsonTableGetDataForSelectedFeildexample');
            const hot = new Handsontable(handsontableHandsonTableGetDataForSelectedFeildexamplecontainer, {
                data: [
                    ['A1', 'B1', 'C1', 'D1', 'E1', 'F1', 'G1', 'H1', 'I1'],
                    ['A2', 'B2', 'C2', 'D2', 'E2', 'F2', 'G2', 'H2', 'I2'],
                    ['A3', 'B3', 'C3', 'D3', 'E3', 'F3', 'G3', 'H3', 'I3'],
                    ['A4', 'B4', 'C4', 'D4', 'E4', 'F4', 'G4', 'H4', 'I4'],
                    ['A5', 'B5', 'C5', 'D5', 'E5', 'F5', 'G5', 'H5', 'I5'],
                    ['A6', 'B6', 'C6', 'D6', 'E6', 'F6', 'G6', 'H6', 'I6'],
                    ['A7', 'B7', 'C7', 'D7', 'E7', 'F7', 'G7', 'H7', 'I7'],
                    ['A8', 'B8', 'C8', 'D8', 'E8', 'F8', 'G8', 'H8', 'I8'],
                    ['A9', 'B9', 'C9', 'D9', 'E9', 'F9', 'G9', 'H9', 'I9'],
                ],
                width: '100%',
                height: 'auto',
                colWidths: 100,
                rowHeights: 23,
                rowHeaders: true,
                colHeaders: true,
                outsideClickDeselects: false,
                selectionMode: 'multiple',
                autoWrapRow: true,
                autoWrapCol: true,
                stretchH: 'all', // Stretch columns to fill the table width
                licenseKey: 'non-commercial-and-evaluation',
            });

            const getButton = document.querySelector('#getButton');
            const output = document.querySelector('#output');

            getButton.addEventListener('click', () => {
                const selected = hot.getSelected() || [];
                let data = [];

                if (selected.length === 1) {
                    data = hot.getData(...selected[0]);
                } else {
                    for (let i = 0; i < selected.length; i += 1) {
                        data.push(hot.getData(...selected[i]));
                    }
                }

                output.innerText = JSON.stringify(data);
            });

            const HandsonTableCellRangeSelectionexamplecontainer = document.querySelector('#HandsonTableCellRangeSelectionexample');
            const hot1 = new Handsontable(HandsonTableCellRangeSelectionexamplecontainer, {
                data: [
                    ['A1', 'B1', 'C1', 'D1', 'E1', 'F1', 'G1', 'H1', 'I1'],
                    ['A2', 'B2', 'C2', 'D2', 'E2', 'F2', 'G2', 'H2', 'I2'],
                    ['A3', 'B3', 'C3', 'D3', 'E3', 'F3', 'G3', 'H3', 'I3'],
                    ['A4', 'B4', 'C4', 'D4', 'E4', 'F4', 'G4', 'H4', 'I4'],
                    ['A5', 'B5', 'C5', 'D5', 'E5', 'F5', 'G5', 'H5', 'I5'],
                    ['A6', 'B6', 'C6', 'D6', 'E6', 'F6', 'G6', 'H6', 'I6'],
                    ['A7', 'B7', 'C7', 'D7', 'E7', 'F7', 'G7', 'H7', 'I7'],
                    ['A8', 'B8', 'C8', 'D8', 'E8', 'F8', 'G8', 'H8', 'I8'],
                    ['A9', 'B9', 'C9', 'D9', 'E9', 'F9', 'G9', 'H9', 'I9'],
                ],
                width: '100%',
                height: 'auto',
                colWidths: 100,
                rowHeights: 23,
                rowHeaders: true,
                colHeaders: true,
                selectionMode: 'multiple',
                autoWrapRow: true,
                autoWrapCol: true,
                stretchH: 'all', // Stretch columns to fill the table width
                licenseKey: 'non-commercial-and-evaluation',
            });

            const selectOption = document.querySelector('#selectOption');

            selectOption.addEventListener('change', (event) => {
                const value = event.target.value;
                const first = value.split(' ')[0].toLowerCase();

                hot1.updateSettings({ selectionMode: first });
            });

            // Handsontable Column With search Filter

            const handsontableOnColumnSearchexamplecontainer = document.querySelector('#handsontableOnColumnSearchexample');
            handsontableOnColumnSearchexamplecontainer.classList.add('handsontable-search-example');
            const handsontableOnColumnSearchhot = new Handsontable(handsontableOnColumnSearchexamplecontainer, {
                data: [
                    { brand: 'Jetpulse', model: 'Racing Socks', price: 30, sellDate: 'Oct 11, 2023', sellTime: '01:23 AM', inStock: false },
                    { brand: 'Gigabox', model: 'HL Mountain Frame', price: 1890.9, sellDate: 'May 3, 2023', sellTime: '11:27 AM', inStock: false },
                    { brand: 'Camido', model: 'Cycling Cap', price: 130.1, sellDate: 'Mar 27, 2023', sellTime: '03:17 AM', inStock: true },
                    { brand: 'Chatterpoint', model: 'Road Tire Tube', price: 59, sellDate: 'Aug 28, 2023', sellTime: '08:01 AM', inStock: true },
                    { brand: 'Eidel', model: 'HL Road Tire', price: 279.99, sellDate: 'Oct 2, 2023', sellTime: '01:23 AM', inStock: true },
                ],
                columns: [
                    { title: 'Brand', type: 'text', data: 'brand', readOnly: true },
                    { title: 'Model', type: 'text', data: 'model', readOnly: true },
                    {
                        title: 'Price',
                        type: 'numeric',
                        data: 'price',
                        readOnly: true,
                        numericFormat: { pattern: '$ 0,0.00', culture: 'en-US' }
                    },
                    {
                        title: 'Date',
                        type: 'date',
                        data: 'sellDate',
                        readOnly: true,
                        dateFormat: 'MMM D, YYYY',
                        correctFormat: true,
                        className: 'htRight'
                    },
                    {
                        title: 'Time',
                        type: 'time',
                        data: 'sellTime',
                        readOnly: true,
                        timeFormat: 'hh:mm A',
                        correctFormat: true,
                        className: 'htRight'
                    },
                    {
                        title: 'In stock',
                        type: 'checkbox',
                        data: 'inStock',
                        readOnly: true,
                        className: 'htCenter'
                    },
                ],
                columnSorting: true,
                filters: true,
                // enable the column menu, but display only the filter menu items
                dropdownMenu: ['filter_by_condition', 'filter_by_value', 'filter_action_bar'],
                /*      dropdownMenu: true,*/
                height: 'auto',
                autoWrapRow: true,
                autoWrapCol: true,
                manualColumnMove: true,
                licenseKey: 'non-commercial-and-evaluation',
                readOnly: true, // All table cells are read-only
                disableVisualSelection: true, // Disable cell selection
                manualColumnResize: false,
                // Disable any handsontable default behavior for focusing on cells or moving to next cells
                afterGetColHeader(col, TH) {
                    if (col >= 0) {
                        let header = TH.querySelector('.handsontableInput');
                        if (!header) {
                            // Create the input box
                            const input = document.createElement('input');
                            input.type = 'text';
                            input.placeholder = `Search ${this.getColHeader(col)}`;
                            input.className = 'handsontableInput form-control';
                            input.style.fontSize = '12px';

                            // Style adjustments for the search icon
                            input.style.backgroundImage = "url('data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 fill=%22none%22 viewBox=%220 0 24 24%22 stroke=%22currentColor%22%3E%3Cpath stroke-linecap=%22round%22 stroke-linejoin=%22round%22 stroke-width=%222%22 d=%22M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z%22/%3E%3C/svg%3E')";
                            input.style.backgroundRepeat = 'no-repeat';
                            input.style.backgroundPosition = '10px center'; // Align the icon
                            input.style.backgroundSize = '16px'; // Set the icon size
                            input.style.paddingLeft = '35px'; // Add space for the icon

                            // Prevent Handsontable from handling keydown events
                            input.addEventListener('keydown', (e) => {
                                e.stopImmediatePropagation(); // Prevent Handsontable focus shift
                            });

                            // Handle filtering logic
                            input.addEventListener('input', (e) => {
                                const query = e.target.value.trim().toLowerCase();
                                const filtersPlugin = handsontableOnColumnSearchhot.getPlugin('filters');

                                // Clear and apply new filter
                                filtersPlugin.removeConditions(col);
                                if (query !== '') {
                                    filtersPlugin.addCondition(col, 'contains', [query]);
                                }
                                filtersPlugin.filter(); // Apply filtering
                            });

                            // Prevent Handsontable from selecting cells when search box is focused
                            input.addEventListener('focus', () => {
                                handsontableOnColumnSearchhot.deselectCell();
                            });

                            // Append the input box to the column header
                            TH.appendChild(input);
                        }
                    }
                },
                // Ensures focus stays outside Handsontable cells
                beforeChange: function (changes, source) {
                    if (source === 'edit' || source === 'filter') {
                        return false;  // Prevents cell focus changes
                    }
                },
            });





            // Handsontable Column With Show And Filter Only
            const handsontableColumnsShowFilterItemsOnlyexamplecontainer = document.querySelector('#handsontableColumnsShowFilterItemsOnlyexample');

            new Handsontable(handsontableColumnsShowFilterItemsOnlyexamplecontainer, {
                data: [
                    {
                        brand: 'Jetpulse',
                        model: 'Racing Socks',
                        price: 30,
                        sellDate: 'Oct 11, 2023',
                        sellTime: '01:23 AM',
                        inStock: false,
                    },
                    {
                        brand: 'Gigabox',
                        model: 'HL Mountain Frame',
                        price: 1890.9,
                        sellDate: 'May 3, 2023',
                        sellTime: '11:27 AM',
                        inStock: false,
                    },
                    {
                        brand: 'Camido',
                        model: 'Cycling Cap',
                        price: 130.1,
                        sellDate: 'Mar 27, 2023',
                        sellTime: '03:17 AM',
                        inStock: true,
                    },
                    {
                        brand: 'Chatterpoint',
                        model: 'Road Tire Tube',
                        price: 59,
                        sellDate: 'Aug 28, 2023',
                        sellTime: '08:01 AM',
                        inStock: true,
                    },
                    {
                        brand: 'Eidel',
                        model: 'HL Road Tire',
                        price: 279.99,
                        sellDate: 'Oct 2, 2023',
                        sellTime: '01:23 AM',
                        inStock: true,
                    },
                ],
                columns: [
                    {
                        title: 'Brand',
                        type: 'text',
                        data: 'brand',
                    },
                    {
                        title: 'Model',
                        type: 'text',
                        data: 'model',
                    },
                    {
                        title: 'Price',
                        type: 'numeric',
                        data: 'price',
                        numericFormat: {
                            pattern: '$ 0,0.00',
                            culture: 'en-US',
                        },
                    },
                    {
                        title: 'Date',
                        type: 'date',
                        data: 'sellDate',
                        dateFormat: 'MMM D, YYYY',
                        correctFormat: true,
                        className: 'htRight',
                    },
                    {
                        title: 'Time',
                        type: 'time',
                        data: 'sellTime',
                        timeFormat: 'hh:mm A',
                        correctFormat: true,
                        className: 'htRight',
                    },
                    {
                        title: 'In stock',
                        type: 'checkbox',
                        data: 'inStock',
                        className: 'htCenter',
                    },
                ],
                // enable filtering
                filters: true,
                // enable the column menu, but display only the filter menu items
                dropdownMenu: ['filter_by_condition', 'filter_by_value', 'filter_action_bar'],
                height: 'auto',
                autoWrapRow: true,
                autoWrapCol: true,
                stretchH: 'all', // Stretch columns to fill the table width
                licenseKey: 'non-commercial-and-evaluation',
            });
            // Handsontable Column With Menu
            const handsontableColumnsWithMenuexamplecontainer = document.querySelector('#handsontableColumnsWithMenuexample');

            new Handsontable(handsontableColumnsWithMenuexamplecontainer, {
                data: [
                    ['A1', 'B1', 'C1', 'D1', 'E1', 'F1', 'G1'],
                    ['A2', 'B2', 'C2', 'D2', 'E2', 'F2', 'G2'],
                    ['A3', 'B3', 'C3', 'D3', 'E3', 'F3', 'G3'],
                ],
                // enable filtering
                filters: true,
                colHeaders: true,
                dropdownMenu: true,
                height: 'auto',
                autoWrapRow: true,
                autoWrapCol: true,
                columnSorting: true,
                stretchH: 'all',
                manualColumnMove: true,
                licenseKey: 'non-commercial-and-evaluation',
            });
            // Handsontable Column Width
            const handsontableColumnsWidthexamplecontainer = document.querySelector('#handsontableColumnsWidthexample');

            new Handsontable(handsontableColumnsWidthexamplecontainer, {
                data: [
                    ['A1', 'B1', 'C1', 'D1', 'E1'],
                    ['A2', 'B2', 'C2', 'D2', 'E2'],
                    ['A3', 'B3', 'C3', 'D3', 'E3'],
                    ['A4', 'B4', 'C4', 'D4', 'E4'],
                    ['A5', 'B5', 'C5', 'D5', 'E5'],
                ],
                width: '100%',
                height: 'auto',
                stretchH: 'all', // Stretch columns to fill the table width
                colHeaders: true,
                rowHeaders: true,
                colWidths: [50, 100, 200, 400],
                manualColumnResize: true,
                autoWrapRow: true,
                autoWrapCol: true,
                // make the entire grid read-only
                readOnly: true,
                manualColumnMove: true,
                licenseKey: 'non-commercial-and-evaluation',
            });

            //Freeze Columns in handsontable
            // Generate an array of arrays with dummy data
            const data1 = new Array(100) // Number of rows
                .fill(null)
                .map((_, row) =>
                    new Array(50) // Number of columns
                        .fill(null)
                        .map((_, column) => `${row}, ${column}`)
                );

            const handsontableFreezeColumnsexamplecontainer = document.querySelector('#handsontableFreezeColumnsexample');

            const rowsOnSinglePage = 15; // Rows per page
            let currentStartPage = 1; // Tracks the current starting page
            let afterFilterSet = data1; // Filtered dataset placeholder
            const pages = document.querySelector('.pages');

            // Initialize Handsontable
            var fixed_Rows = 3;
            var fixed_column = 2;
            const hotPagination = new Handsontable(handsontableFreezeColumnsexamplecontainer, {
                data: data1,
                colWidths: 100,
                width: '100%',
                height: 'auto',
                rowHeaders: true,
                colHeaders: true,
                fixedColumnsStart: fixed_column,
                fixedRowsTop: fixed_Rows,
                menubar: true,
                columnSorting: true,
                // enable filtering
                filters: true,
                // enable the column menu, but display only the filter menu items
                dropdownMenu: ['filter_by_condition', 'filter_by_value', 'filter_action_bar'],
                autoWrapRow: true,
                autoWrapCol: true,
                licenseKey: 'non-commercial-and-evaluation',
                hiddenRows: { rows: getHiddenRows(1), indicators: false },
                cells: function (row, col) {
                    // Apply styles to the fixed rows
                    if (row < fixed_Rows || col < fixed_column) { // For first 2 rows (fixed rows)
                        return { className: 'fixed-row' };
                    }
                },
            });

            // After filter event (if filtering is applied)
            hotPagination.updateSettings({
                afterFilter: function () {
                    afterFilterSet = hotPagination.getData();
                    updatePaginationControls(currentStartPage); // Reinitialize controls after filtering
                },
            });

            // Function to calculate hidden rows
            function getHiddenRows(page) {
                const startRow = (page - 1) * rowsOnSinglePage;
                const endRow = page * rowsOnSinglePage;

                const hiddenRows = [];
                for (let i = 0; i < afterFilterSet.length; i++) {
                    if (i < startRow || i >= endRow) {
                        hiddenRows.push(i);
                    }
                }
                return hiddenRows;
            }

            // Function to create pagination controls
            function updatePaginationControls(startPage) {
                const totalPages = Math.ceil(afterFilterSet.length / rowsOnSinglePage);
                const endPage = Math.min(startPage + 5, totalPages); // Show up to 6 pages

                // Clear existing pagination controls
                pages.innerHTML = '';

                // Add "Previous" button
                const prevDiv = document.createElement('div');
                prevDiv.className = `page-item ms-auto ${startPage === 1 ? 'disabled' : ''}`;

                const prevLink = document.createElement('a');
                prevLink.className = 'page-link rounded-pill px-3';
                prevLink.href = '#';
                prevLink.innerHTML = 'Previous';
                prevLink.addEventListener('click', (e) => {
                    e.preventDefault();
                    if (startPage > 1) {
                        updatePaginationControls(startPage - 1);
                    }
                });

                prevDiv.appendChild(prevLink);
                pages.appendChild(prevDiv);

                // Generate visible page buttons
                for (let i = startPage; i <= endPage; i++) {
                    const pageDiv = document.createElement('div');
                    pageDiv.className = `page-item ${i === currentStartPage ? 'active' : ''}`;

                    const pageLink = document.createElement('a');
                    pageLink.className = 'page-link rounded-pill px-3';
                    pageLink.href = '#';
                    pageLink.innerHTML = i;

                    pageLink.addEventListener('click', (e) => {
                        e.preventDefault();
                        showPage(i);
                    });

                    pageDiv.appendChild(pageLink);
                    pages.appendChild(pageDiv);
                }

                // Add "Next" button
                const nextDiv = document.createElement('div');
                nextDiv.className = `page-item me-auto ${startPage + 5 >= totalPages ? 'disabled' : ''
                    }`;

                const nextLink = document.createElement('a');
                nextLink.className = 'page-link rounded-pill px-3';
                nextLink.href = '#';
                nextLink.innerHTML = 'Next';
                nextLink.addEventListener('click', (e) => {
                    e.preventDefault();
                    if (startPage + 5 < totalPages) {
                        updatePaginationControls(startPage + 1);
                    }
                });

                nextDiv.appendChild(nextLink);
                pages.appendChild(nextDiv);
            }

            // Function to display a specific page
            function showPage(page) {
                currentStartPage = page; // Update the current page
                hotPagination.updateSettings({
                    hiddenRows: { rows: getHiddenRows(page), indicators: false },
                });
                updatePaginationControls(Math.max(1, page - 5)); // Adjust pagination range
            }

            // Initialize pagination controls
            updatePaginationControls(1);




            /// handsontable Freeze With Oncolumn Search sexample
            const handsontableColumnssearchInColumnsexamplecontainer = document.querySelector('#handsontableColumnssearchInColumnsexample');

            new Handsontable(handsontableColumnssearchInColumnsexamplecontainer, {
                data: [
                    {
                        brand: 'Jetpulse',
                        model: 'Racing Socks',
                        price: 30,
                        sellDate: 'Oct 11, 2023',
                        sellTime: '01:23 AM',
                        inStock: false,
                    },
                    {
                        brand: 'Gigabox',
                        model: 'HL Mountain Frame',
                        price: 1890.9,
                        sellDate: 'May 3, 2023',
                        sellTime: '11:27 AM',
                        inStock: false,
                    },
                    {
                        brand: 'Camido',
                        model: 'Cycling Cap',
                        price: 130.1,
                        sellDate: 'Mar 27, 2023',
                        sellTime: '03:17 AM',
                        inStock: true,
                    },
                    {
                        brand: 'Chatterpoint',
                        model: 'Road Tire Tube',
                        price: 59,
                        sellDate: 'Aug 28, 2023',
                        sellTime: '08:01 AM',
                        inStock: true,
                    },
                    {
                        brand: 'Eidel',
                        model: 'HL Road Tire',
                        price: 279.99,
                        sellDate: 'Oct 2, 2023',
                        sellTime: '01:23 AM',
                        inStock: true,
                    },
                ],
                columns: [
                    {
                        title: 'Brand',
                        type: 'text',
                        data: 'brand',
                    },
                    {
                        title: 'Model',
                        type: 'text',
                        data: 'model',
                    },
                    {
                        title: 'Price',
                        type: 'numeric',
                        data: 'price',
                        numericFormat: {
                            pattern: '$ 0,0.00',
                            culture: 'en-US',
                        },
                    },
                    {
                        title: 'Date',
                        type: 'date',
                        data: 'sellDate',
                        dateFormat: 'MMM D, YYYY',
                        correctFormat: true,
                        className: 'htRight',
                    },
                    {
                        title: 'Time',
                        type: 'time',
                        data: 'sellTime',
                        timeFormat: 'hh:mm A',
                        correctFormat: true,
                        className: 'htRight',
                    },
                    {
                        title: 'In stock',
                        type: 'checkbox',
                        data: 'inStock',
                        className: 'htCenter',
                    },
                ],
                // enable filtering for all columns
                filters: true,
                // enable the column menu for all columns
                // but display only the 'Filter by value' list and the 'OK' and 'Cancel' buttons
                dropdownMenu: {
                    items: {
                        filter_by_value: {
                            // hide the 'Filter by value' list from all columns but the first one
                            hidden() {
                                return this.getSelectedRangeLast().to.col > 0;
                            },
                        },
                        filter_action_bar: {
                            // hide the 'OK' and 'Cancel' buttons from all columns but the first one
                            hidden() {
                                return this.getSelectedRangeLast().to.col > 0;
                            },
                        },
                        clear_column: {
                            // hide the 'Clear column' menu item from the first column
                            hidden() {
                                return this.getSelectedRangeLast().to.col < 1;
                            },
                        },
                    },
                },
                // `afterGetColHeader()` is a Handsontable hook
                // it's fired after Handsontable appends information about a column header to the table header
                afterGetColHeader(col, TH) {
                    // remove the column menu button from the 'Brand', 'Price', and 'Date' columns
                    if (col > 1) {
                        const button = TH.querySelector('.changeType');

                        if (!button) {
                            return;
                        }

                        button.parentElement.removeChild(button);
                    }
                },
                height: 'auto',
                example: 'exampleEnableFilterInColumns',
                autoWrapRow: true,
                autoWrapCol: true,
                stretchH: 'all', // Stretch columns to fill the table width
                licenseKey: 'non-commercial-and-evaluation',
            });




            // Murged Colum handsontable
            const handsontableMurgeColumnsexamplecontainer = document.querySelector('#handsontableMurgeColumnsexample');

            new Handsontable(handsontableMurgeColumnsexamplecontainer, {
                data: [
                    ['A1', 'B1', 'C1', 'D1', 'E1', 'F1', 'G1', 'H1', 'I1', 'J1'],
                    ['A2', 'B2', 'C2', 'D2', 'E2', 'F2', 'G2', 'H2', 'I2', 'J2'],
                    ['A3', 'B3', 'C3', 'D3', 'E3', 'F3', 'G3', 'H3', 'I3', 'J3'],
                    ['A4', 'B4', 'C4', 'D4', 'E4', 'F4', 'G4', 'H4', 'I4', 'J4'],
                    ['A5', 'B5', 'C5', 'D5', 'E5', 'F5', 'G5', 'H5', 'I5', 'J5'],
                ],
                colHeaders: true,
                rowHeaders: true,
                height: 'auto',
                nestedHeaders: [
                    ['A', { label: 'B', colspan: 8 }, 'C'],
                    ['D', { label: 'E', colspan: 4 }, { label: 'F', colspan: 4 }, 'G'],
                    [
                        'H',
                        { label: 'I', colspan: 2 },
                        { label: 'J', colspan: 2 },
                        { label: 'K', colspan: 2 },
                        { label: 'L', colspan: 2 },
                        'M',
                    ],
                    ['N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W'],
                ],

                autoWrapRow: true,
                autoWrapCol: true,
                stretchH: 'all', // Stretch columns to fill the table width
                licenseKey: 'non-commercial-and-evaluation',
            });
            const containerhandsontableMurgeColumnsexample1 = document.querySelector('#handsontableMurgeColumnsexample1');

            new Handsontable(containerhandsontableMurgeColumnsexample1, {
                data: [
                    ['A1', 'B1', 'C1', 'D1', 'E1', 'F1', 'G1', 'H1', 'I1', 'J1'],
                    ['A2', 'B2', 'C2', 'D2', 'E2', 'F2', 'G2', 'H2', 'I2', 'J2'],
                    ['A3', 'B3', 'C3', 'D3', 'E3', 'F3', 'G3', 'H3', 'I3', 'J3'],
                    ['A4', 'B4', 'C4', 'D4', 'E4', 'F4', 'G4', 'H4', 'I4', 'J4'],
                    ['A5', 'B5', 'C5', 'D5', 'E5', 'F5', 'G5', 'H5', 'I5', 'J5'],
                ],
                colHeaders: true,
                rowHeaders: true,
                colWidths: '100%',
                height: 'auto',
                stretchH: 'all', // Stretch columns to fill the table width
                nestedHeaders: [
                    ['A', { label: 'B', colspan: 8 }, 'C'],
                    ['D', { label: 'E', colspan: 4 }, { label: 'F', colspan: 4 }, 'G'],
                    [
                        'H',
                        { label: 'I', colspan: 2 },
                        { label: 'J', colspan: 2 },
                        { label: 'K', colspan: 2 },
                        { label: 'L', colspan: 2 },
                        'M',
                    ],
                    ['N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W'],
                ],
                collapsibleColumns: [
                    { row: -4, col: 1, collapsible: true },
                    { row: -3, col: 1, collapsible: true },
                    { row: -2, col: 1, collapsible: true },
                    { row: -2, col: 3, collapsible: true },
                ],
                autoWrapRow: true,
                autoWrapCol: true,
                licenseKey: 'non-commercial-and-evaluation',
            });


            const DataContainer = document.querySelector('#exampleSortDifferentTypes');

            new Handsontable(DataContainer, {
                data: [
                    {
                        model: 'Racing Socks',
                        size: 'S',
                        price: 30,
                        sellDate: 'Oct 11, 2023',
                        sellTime: '01:23 AM',
                        inStock: false,
                        color: 'Black',
                        email: '8576@all.xyz',
                    },
                    {
                        model: 'HL Mountain Shirt',
                        size: 'XS',
                        price: 1890.9,
                        sellDate: 'May 3, 2023',
                        sellTime: '11:27 AM',
                        inStock: false,
                        color: 'White',
                        email: 'tayn@all.xyz',
                    },
                    {
                        model: 'Cycling Cap',
                        size: 'L',
                        price: 130.1,
                        sellDate: 'Mar 27, 2023',
                        sellTime: '03:17 AM',
                        inStock: true,
                        color: 'Green',
                        email: '6lights@far.com',
                    },
                    {
                        model: 'Ski Jacket',
                        size: 'M',
                        price: 59,
                        sellDate: 'Aug 28, 2023',
                        sellTime: '08:01 AM',
                        inStock: true,
                        color: 'Blue',
                        email: 'raj@fq1my2c.com',
                    },
                    {
                        model: 'HL Goggles',
                        size: 'XL',
                        price: 279.99,
                        sellDate: 'Oct 2, 2023',
                        sellTime: '13:23 AM',
                        inStock: true,
                        color: 'Black',
                        email: 'da@pdc.ga',
                    },
                ],
                columns: [
                    {
                        title: 'Model<br>(text)',
                        // set the type of the 'Model' column
                        type: 'text',
                        data: 'model',
                    },
                    {
                        title: 'Price<br>(numeric)',
                        // set the type of the 'Price' column
                        type: 'numeric',
                        data: 'price',
                        numericFormat: {
                            pattern: '$ 0,0.00',
                            culture: 'en-US',
                        },
                    },
                    {
                        title: 'Sold on<br>(date)',
                        // set the type of the 'Date' column
                        type: 'date',
                        data: 'sellDate',
                        dateFormat: 'MMM D, YYYY',
                        correctFormat: true,
                        className: 'htRight',
                    },
                    {
                        title: 'Time<br>(time)',
                        // set the type of the 'Time' column
                        type: 'time',
                        data: 'sellTime',
                        timeFormat: 'hh:mm A',
                        correctFormat: true,
                        className: 'htRight',
                    },
                    {
                        title: 'In stock<br>(checkbox)',
                        // set the type of the 'In stock' column
                        type: 'checkbox',
                        data: 'inStock',
                        className: 'htCenter',
                    },
                    {
                        title: 'Size<br>(dropdown)',
                        // set the type of the 'Size' column
                        type: 'dropdown',
                        data: 'size',
                        source: ['XS', 'S', 'M', 'L', 'XL'],
                        className: 'htCenter',
                    },
                    {
                        title: 'Color<br>(autocomplete)',
                        // set the type of the 'Size' column
                        type: 'autocomplete',
                        data: 'color',
                        source: ['White', 'Black', 'Yellow', 'Blue', 'Green'],
                        className: 'htCenter',
                    },
                    {
                        title: 'Email<br>(password)',
                        // set the type of the 'Email' column
                        type: 'password',
                        data: 'email',
                    },
                ],
                columnSorting: true,
                height: 'auto',
                stretchH: 'all',
                autoWrapRow: true,
                autoWrapCol: true,
                licenseKey: 'non-commercial-and-evaluation',
            });
            const DataContainer1 = document.getElementById("handsontable");

            const data = [
                ["Tesla", "USA", "Elon Musk", "01-01-2023", "ORD123", true, 10],
                ["SpaceX", "USA", "Elon Musk", "15-02-2023", "ORD124", false, 5],
                ["Amazon", "USA", "Jeff Bezos", "01-03-2023", "ORD125", true, 15],
            ];

            new Handsontable(DataContainer1, {
                data,
                maxHeight: 450,
                colWidths: [170, 156, 222, 130, 130, 120, 120],
                colHeaders: [
                    "Company name",
                    "Country",
                    "Name",
                    "Sell date",
                    "Order ID",
                    "In stock",
                    "Qty",
                ],
                columns: [
                    { data: 0, type: "text" },
                    { data: 1, type: "text" },
                    { data: 2, type: "text" },
                    {
                        data: 3,
                        type: "date",
                        dateFormat: 'DD-MM-YYYY',
                        allowInvalid: false,
                    },
                    { data: 4, type: "text" },
                    {
                        data: 5,
                        type: "checkbox",
                        className: "htCenter",
                    },
                    {
                        data: 6,
                        type: "numeric",
                    },
                ],
                dropdownMenu: true,
                contextMenu: true,
                multiColumnSorting: true,
                filters: true,
                rowHeaders: true,
                licenseKey: "non-commercial-and-evaluation",
            });

            // Data retrieved from https://yearbook.enerdata.net/electricity/world-electricity-production-statistics.html
            Highcharts.chart('ColumnStackGraphcontainer', {
                chart: {
                    type: 'column',
                    options3d: {
                        enabled: true,
                        alpha: 15,
                        beta: 15,
                        viewDistance: 25,
                        depth: 40
                    }
                },

                title: {
                    text: ' Electricity production in countries, grouped by continent',
                    align: 'left'
                },

                xAxis: {
                    labels: {
                        skew3d: true,
                        style: {
                            fontSize: '16px'
                        }
                    }
                },

                yAxis: {
                    allowDecimals: false,
                    min: 0,
                    title: {
                        text: 'TWh',
                        skew3d: true,
                        style: {
                            fontSize: '16px'
                        }
                    }
                },

                tooltip: {
                    headerFormat: '<b>{point.key}</b><br>',
                    pointFormat: '<span style="color:{series.color}">\u25CF</span> ' +
                        '{series.name}: {point.y} / {point.stackTotal}'
                },

                plotOptions: {
                    series: {
                        pointStart: 2018
                    },
                    column: {
                        stacking: 'normal',
                        depth: 40
                    }
                },

                series: [{
                    name: 'South Korea',
                    data: [590, 582, 571, 606, 625],
                    stack: 'Asia'
                }, {
                    name: 'Germany',
                    data: [643, 612, 572, 588, 578],
                    stack: 'Europe'
                }, {
                    name: 'Saudi Arabia',
                    data: [378, 367, 363, 408, 433],
                    stack: 'Asia'
                }, {
                    name: 'France',
                    data: [582, 571, 533, 555, 473],
                    stack: 'Europe'
                }]
            });

            Highcharts.chart('DonutGraphcontainer', {
                chart: {
                    type: 'pie',
                    options3d: {
                        enabled: true,
                        alpha: 45,
                        beta: 0
                    }
                },
                title: {
                    text: '3D Donut Chart Example'
                },
                plotOptions: {
                    pie: {
                        innerSize: '50%', // Adjust this value to create a donut effect
                        depth: 45,
                        dataLabels: {
                            enabled: true,
                            format: '{point.name}: {point.y}'
                        }
                    }
                },
                series: [{
                    name: 'Share',
                    data: [
                        { name: 'Chrome', y: 61.41 },
                        { name: 'Internet Explorer', y: 11.84 },
                        { name: 'Firefox', y: 10.85 },
                        { name: 'Edge', y: 4.67 },
                        { name: 'Safari', y: 4.54 },
                        { name: 'Other', y: 6.69 }
                    ]
                }]
            });

            Highcharts.chart('DonutDrilldownGraphcontainer', {
                chart: {
                    type: 'pie',
                    options3d: {
                        enabled: true,
                        alpha: 45,
                        beta: 0
                    }
                },
                title: {
                    text: '3D Donut Chart with Drilldown Example'
                },
                plotOptions: {
                    pie: {
                        innerSize: '50%', // Adjust this value to create a donut effect
                        depth: 45,
                        dataLabels: {
                            enabled: true,
                            format: '{point.name}: {point.y}'
                        },
                        point: {
                            events: {
                                click: function () {
                                    var drilldownData = this.drilldownData;
                                    if (drilldownData) {
                                        this.series.chart.addSeriesAsDrilldown(this, {
                                            name: drilldownData.name,
                                            id: drilldownData.id,
                                            data: drilldownData.data
                                        });
                                    }
                                }
                            }
                        }
                    }
                },
                series: [{
                    name: 'Main Categories',
                    data: [
                        { name: 'Chrome', y: 61.41, drilldown: 'chrome' },
                        { name: 'Internet Explorer', y: 11.84, drilldown: 'ie' },
                        { name: 'Firefox', y: 10.85, drilldown: 'firefox' },
                        { name: 'Edge', y: 4.67, drilldown: 'edge' },
                        { name: 'Safari', y: 4.54, drilldown: 'safari' },
                        { name: 'Other', y: 6.69, drilldown: 'other' }
                    ]
                }],
                drilldown: {
                    series: [{
                        id: 'chrome',
                        name: 'Chrome Versions',
                        data: [
                            ['v65.0', 20.0],
                            ['v64.0', 25.0],
                            ['v63.0', 15.0]
                        ]
                    }, {
                        id: 'ie',
                        name: 'IE Versions',
                        data: [
                            ['v11.0', 10.0],
                            ['v10.0', 1.0]
                        ]
                    }, {
                        id: 'firefox',
                        name: 'Firefox Versions',
                        data: [
                            ['v58.0', 5.0],
                            ['v57.0', 5.0]
                        ]
                    }, {
                        id: 'edge',
                        name: 'Edge Versions',
                        data: [
                            ['v16', 4.0],
                            ['v15', 0.67]
                        ]
                    }, {
                        id: 'safari',
                        name: 'Safari Versions',
                        data: [
                            ['v11.0', 3.0],
                            ['v10.1', 1.54]
                        ]
                    }, {
                        id: 'other',
                        name: 'Other Browsers',
                        data: [
                            ['Browser A', 3.0],
                            ['Browser B', 3.69]
                        ]
                    }]
                }
            });
            Highcharts.chart('Columncontainer', {
                chart: {
                    type: 'column',
                    options3d: {
                        enabled: true,
                        alpha: 10,
                        beta: 30,
                        depth: 250,
                        viewDistance: 25
                    }
                },
                title: {
                    text: 'Monthly Expenditure (3D Column Chart)'
                },
                xAxis: {
                    categories: ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December']
                },
                yAxis: {
                    title: {
                        text: 'Expenditure ($)'
                    }
                },
                plotOptions: {
                    column: {
                        depth: 25,
                        dataLabels: {
                            enabled: true,
                            format: '${point.y}'
                        }
                    }
                },
                series: [{
                    name: 'Expenditure',
                    data: [500, 700, 800, 600, 900, 1100, 950, 1200, 1300, 1500, 1400, 1600] // Example expenditure data
                }]
            });
            Highcharts.chart('ColumnComparisionGraphcontainer', {
                chart: {
                    type: 'column',
                    options3d: {
                        enabled: true,
                        alpha: 10,
                        beta: 30,
                        depth: 250,
                        viewDistance: 25
                    }
                },
                title: {
                    text: 'Quarterly Actual vs Estimated Expenditure (3D Column Chart)'
                },
                xAxis: {
                    categories: ['Q1', 'Q2', 'Q3', 'Q4'] // Quarterly categories
                },
                yAxis: {
                    title: {
                        text: 'Expenditure ($)'
                    }
                },
                plotOptions: {
                    column: {
                        depth: 25,
                        dataLabels: {
                            enabled: true,
                            format: '${point.y}'
                        }
                    }
                },
                series: [{
                    name: 'Actual',
                    data: [1500, 2000, 2500, 3000], // Actual quarterly values
                    color: '#7cb5ec' // Color for actual values
                }, {
                    name: 'Estimated',
                    data: [1600, 2100, 2400, 2900], // Estimated quarterly values
                    color: '#434348' // Color for estimated values
                }]
            });
            Highcharts.chart('ColumnGraphcontainer', {
                chart: {
                    type: 'column',
                    options3d: {
                        enabled: true,
                        alpha: 10,
                        beta: 30,
                        depth: 250,
                        viewDistance: 25,
                        frame: {
                            back: { size: 1, color: 'rgba(255, 255, 255, 0.1)' },
                            front: { size: 1, color: 'rgba(255, 255, 255, 0.1)' },
                            side: { size: 1, color: 'rgba(255, 255, 255, 0.1)' }
                        }
                    }
                },
                title: {
                    text: '3D Column Chart Comparison'
                },
                xAxis: {
                    categories: ['Category 1', 'Category 2', 'Category 3']
                },
                yAxis: {
                    title: {
                        text: 'Values'
                    }
                },
                series: [{
                    name: 'Series 1',
                    data: [5, 3, 4]
                }, {
                    name: 'Series 2',
                    data: [2, 2, 3]
                }, {
                    name: 'Series 3',
                    data: [3, 4, 4]
                }]
            });
            Highcharts.chart('areaGraphcontainer', {
                chart: {
                    type: 'area',
                    options3d: {
                        enabled: true,
                        alpha: 10,
                        beta: 20,
                        depth: 250,
                        viewDistance: 25
                    }
                },
                title: {
                    text: 'Monthly Actual, Estimated, and Predicted Expenditure (3D Area Chart)'
                },
                xAxis: {
                    categories: ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December']
                },
                yAxis: {
                    title: {
                        text: 'Expenditure ($)'
                    }
                },
                plotOptions: {
                    area: {
                        stacking: 'normal', // Use 'normal' for stacked area chart
                        depth: 25,
                        dataLabels: {
                            enabled: true,
                            format: '${point.y}'
                        }
                    }
                },
                series: [{
                    name: 'Actual',
                    data: [500, 700, 800, 600, 900, 1100, 950, 1200, 1300, 1400, 1600, 1700], // Actual values
                    color: '#7cb5ec' // Color for actual values
                }, {
                    name: 'Estimated',
                    data: [550, 750, 850, 650, 950, 1050, 1000, 1250, 1350, 1450, 1550, 1650], // Estimated values
                    color: '#434348' // Color for estimated values
                }, {
                    name: 'Predicted',
                    data: [600, 800, 900, 700, 1000, 1200, 1100, 1300, 1400, 1500, 1600, 1800], // Predicted values
                    color: '#90ed7d' // Color for predicted values
                }]
            });
        });
    </script>
</asp:Content>

