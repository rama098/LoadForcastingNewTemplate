<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="AddIFPointEntityDetails_Changed.aspx.cs" Inherits="AddIFPointEntityDetails_Changed" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="JSFOLDER/AddIFPoint.js"></script>
    <style>
        .modal-xxl {
            --bs-modal-width: 1324px;
        }

        @media (min-width: 576px) {
            .fake {
                --bs-modal-margin: 10.75rem;
                --bs-modal-box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
                margin-left: 103px !important;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="form-content">
        <div class="panel panel-inverse">
            <div class="panel-heading">
                <h4 class="panel-title">Add IF Point Or Entity Details<b class="badge d-inline-flex align-items-center p-0 ms-1">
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
                <div class="">
                    <div class="panel panel-inverse panel-with-tabs" data-sortable-id="ui-unlimited-tabs-1">
                        <div class="panel-heading p-0">
                            <div class="tab-overflow">
                                <ul class="nav nav-tabs nav-tabs-inverse" role="tablist">
                                    <li class="nav-item prev-button"><a href="#" data-click="prev-tab" class="nav-link text-primary"><i class="fa fa-arrow-left"></i></a></li>
                                    <%--prev-button--%>
                                    <li class="nav-item" role="presentation"><a href="#AddEntity-tab" data-bs-toggle="tab" class="nav-link active" aria-selected="false" tabindex="-1" role="tab">Add Entity / Interface Point</a></li>
                                    <li class="nav-item" role="presentation"><a href="#AddMeter_Details_tab" data-bs-toggle="tab" class="nav-link" aria-selected="false" tabindex="-1" role="tab">Meter Details</a></li>
                                    <li class="nav-item" role="presentation"><a href="#AddReplacementMeter" data-bs-toggle="tab" class="nav-link" arial-selected="false" tabindex="-1" role="tab">Replacement Meter</a></li>
                                    <li class="nav-item" role="presentation"><a href="#AddGenerator" data-bs-toggle="tab" class="nav-link" arial-selected="false" tabindex="-1" role="tab">Add Generator</a></li>
                                    <li class="nav-item" role="presentation"><a href="#AddMeterConstant" data-bs-toggle="tab" class="nav-link" arial-selected="false" tabindex="-1" role="tab">Meter Constant Change</a></li>

                                    <li class="nav-item" role="presentation"><a href="#Checkmeter-tab" data-bs-toggle="tab" class="nav-link" aria-selected="false" tabindex="-1" role="tab">Check Meter</a></li>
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
                        <div class="tab-pane fade active show" id="AddEntity-tab">
                            <fieldset>
                                <div class="row">
                                    <div class="col-4">
                                        <label class="form-label">Escom:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlEscom" onchange="ChangeEscom(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Kptcl Zone:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlZone" onchange="ChangeEscom(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Kptcl Circle:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlCircle" onchange="ChangeEscom(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Kptcl Division:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlDivision" onchange="ChangeEscom(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Kptcl Sub-Station Name:</label>
                                        <select class="default-select2" id="ddlSubStation" onchange="ChangeStation(this)"></select>
                                    </div>
                                    <div class="col-4">
                                        <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'consumer');">Click Here & Add</a><label class="form-label">Consumer Type:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlConsumer" onchange="OnchangeConsumer(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4 hide" id="Generation">
                                        <a href="#" onclick="ActiveModal(event,'genType');" class="alert-link SpColor">Click Here & Add</a><label class="form-label">Generation Type:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlGenerationType"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4 hide" id="EHTType">
                                        <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'Eht');">Click Here & Add</a><label class="form-label">EHT Type:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlEHTType"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label" id="ChangeLabel"></label>
                                        <input id="txtEntity" class="form-control" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Date of Commision for Entity:</label>
                                        <input id="txtDate" class="form-control datepicker-autoClose_future" data-date-format="dd-mm-yyyy" placeholder="Choose Date" />
                                    </div>
                                    <div class="col-4 hide mt-4" id="idStnCode">
                                        <label class="form-label">Station Code: <span class="badge bg-blue-600" id="StnCode"></span></label>
                                    </div>
                                    <div class="col-4 hide mt-4" id="idvol">
                                        <label class="form-label">Voltage: <span class="badge bg-blue-600" id="vol"></span></label>
                                    </div>
                                    <div class="col-4 hide mt-4" id="idStnDate">
                                        <label class="form-label">Station Date of Commission: <span class="badge bg-blue-600" id="StnDate"></span></label>
                                    </div>
                                    <div class="col-4 hide mt-4" id="idStnMVA">
                                        <label class="form-label">Station Capacity in MVA: <span class="badge bg-blue-600" id="StnMVA"></span></label>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Voltage:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlVoltage" onchange="onChangeVol(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4 hide" id="Capacity">
                                        <label class="form-label">Capacity (MW):<span class="SpColor">*</span></label>
                                        <input id="txtCapcity" class="form-control nospace" placeholder="Enter Capacity" onkeypress="return isNumberKey(event);" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4 hide" id="WOPR">
                                        <label class="form-label">WB/OA/PPA/REDSM/OHTERS:</label>
                                        <select class="SlectBox form-control selected" placeholder="-- Select Option --" multiple="multiple" id="ss" onchange="OnChangeSelect(this);">
                                            <option value="WB">WB</option>
                                            <option value="OA">OA</option>
                                            <option value="PPA">PPA</option>
                                            <option value="REDSM">REDSM</option>
                                            <option value="OTHERS">OTHERS</option>
                                        </select>
                                    </div>
                                    <div class="col-4" id="PPA" style="display: none;">
                                        <label class="form-label">PPA Related Escom</label>
                                        <select class="SlectBox form-control" placeholder="-- Select Option --" id="PPASelect" multiple="multiple">
                                            <option value="BESCOM">BESCOM</option>
                                            <option value="HESCOM">HESCOM</option>
                                            <option value="GESCOM">GESCOM</option>
                                            <option value="CESCOM">CESCOM</option>
                                            <option value="MESCOM">MESCOM</option>
                                        </select>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Address:</label>
                                        <textarea id="txtAddress" class="form-control" placeholder="Enter Address" maxlength="200"></textarea>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Contact No:</label>
                                        <input id="txtContact" class="form-control nospace" maxlength="10" onkeypress="return isNumber(event)" onchange="validatePhoneNumber(this)" placeholder="Enter Contact Number" />
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Email Id:</label>
                                        <input id="txtEmail" class="form-control nospace" placeholder="Enter Email Id" onchange="validateEmail(this)" />
                                    </div>
                                    <div class="col-4 hide" id="Lati">
                                        <label class="form-label">Latitudes:</label>
                                        <input id="txtLatitude" class="form-control nospace" placeholder="Enter Latitudes" onkeypress="return isFloatNumber(this,event);" />
                                    </div>
                                    <div class="col-4 hide" id="Long">
                                        <label class="form-label">Longitudes:</label>
                                        <input id="txtLongitudes" class="form-control nospace" placeholder="Enter Longitudes" onkeypress="return isFloatNumber(this,event);" />
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Remarks:<span class="SpColor">*</span></label>
                                        <textarea id="txtRemarks" class="form-control" maxlength="500" placeholder="Enter Remarks"></textarea>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="text-end mt-4">
                                    <button id="btnSave8" class="btn btn-primary" value="Save" type="button" onclick="SaveAll(this);"></button>
                                    <button id="btnView8" class="btn btn-secondary" type="button" onclick="BindEnityDetails();">View</button>
                                    <button id="btnClear8" class="btn btn-danger" type="button" onclick="clearFields('btnClear8');">Clear</button>
                                </div>
                            </fieldset>
                        </div>
                        <div class="tab-pane fade" id="AddGenerator">
                            <fieldset>
                                <div class="row">
                                    <div class="col-4">
                                        <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'gen');">Click Here & Add</a>
                                        <label class="form-label">Generation Name's:<span class="SpColor">*</span></label>
                                        <select id="ddlGenerationName" class="default-select2" onchange="onChnageGenerationName();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4" id="idGenetype">
                                        <a href="#" onclick="ActiveModal(event,'genType');" class="alert-link SpColor">Click Here & Add</a><label class="form-label">Generation Type:<span class="SpColor">*</span></label>
                                        <select id="ddlGeneType" class="default-select2" onchange="onChangeGenerationType();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="GenStn">
                                        <a href="#" onclick="ActiveModal(event,'genStn');" class="alert-link SpColor">Click Here & Add</a><label class="form-label">Generation Station:<span class="SpColor">*</span></label>
                                        <select id="ddlGenerationStn" class="default-select2" onchange="onChangeGenStn();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="idType">
                                        <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'unitAux');">Click Here & Add</a>
                                        <label class="form-label">Type:<span class="SpColor">*</span></label>
                                        <select id="ddlUnitType" class="default-select2" onchange="onChangeUnit();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="idUnits">
                                        <a href="#" onclick="ActiveModal(event,'unit');" class="alert-link SpColor">Click Here & Add</a>
                                        <label class="form-label">Units:<span class="SpColor">*</span></label>
                                        <select id="ddlUnits" class="default-select2" onchange="OnChnageUnits();"></select>
                                        <span class="validation"></span>

                                    </div>

                                    <div class="col-4 hide" id="idZone">
                                        <label class="form-label">Zone: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlZoneGen" onchange="onChangeEntity('ddlZoneGen');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idCircle">
                                        <label class="form-label">Circle: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlCircleGen" onchange="onChangeEntity('ddlCircleGen');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idDiv">
                                        <label class="form-label">Division: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlDivisionGen" onchange="onChangeEntity('ddlDivisionGen');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idStn">
                                        <label class="form-label">Station :<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlStationGen"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idLineName">
                                        <label class="form-label">Line Name:<span class="SpColor">*</span></label>
                                        <input id="txtLineName" class="form-control nospace" />
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idLineCode">
                                        <label class="form-label">Line Code:<span class="SpColor">*</span></label>
                                        <input id="txtLineCode" class="form-control nospace" />
                                        <span class="validation"></span>

                                    </div>

                                    <div class="col-4">
                                        <label class="form-label">Voltage:<span class="SpColor">*</span></label>
                                        <select class="default-select2 form-control" id="ddlVoltageGen"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Meter Date of Commission:<span class="SpColor">*</span></label>
                                        <input id="txtMDate" class="form-control datepicker-autoClose_future nospace" data-date-format="dd-mm-yyyy" placeholder="Choose Date" />
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="idCap">
                                        <label class="form-label">Capacity (MW):<span class="SpColor">*</span></label>
                                        <input id="txtCapacity" class="form-control nospace" placeholder="Enter Capacity in MW" onkeypress="return isFloatNumber(this,event);" />
                                        <span class="validation"></span>

                                    </div>
                                </div>
                                <div class="row mt-4" id="mainMeterDiv">
                                    <h1 class="text-center">Main Meter</h1>
                                    <div class="p-3 border border-dark rounded-4">
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Main Meter (SLNO):<span class="SpColor">*</span></label>
                                                <input id="txtMainMeter" class="form-control nospace" onchange="CheckMainMeter();" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">MF (MM):<span class="SpColor">*</span></label>
                                                <input id="txtMf" class="form-control nospace" onkeypress="return isFloatNumber(this,event);" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">(ABT/non-ABT/DLMS)Meter Type (MM): </label>
                                                <input id="txtAbt" class="form-control nospace" />
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Meter Make(MM):<span class="SpColor">*</span> </label>
                                                <select class="default-select2" id="ddlMeterMake"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4" id="idImp">
                                                <div>
                                                    <div class="form-check mt-4">
                                                        <input class="form-check-input" type="checkbox" id="inlineRadio1" name="rdoStatus" value="R">
                                                        <label class="form-label" for="inlineRadio1">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row mt-4" id="checkMeterDiv">
                                    <h1 class="text-center">Check Meter</h1>
                                    <div class="p-3 border border-dark rounded-4">
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Check Meter (Slno):</label>
                                                <input id="txtChkMeter" class="form-control nospace" onchange="CheckMTR();" />
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">MF (CM):</label>
                                                <input id="txtMfCM" class="form-control nospace" onkeypress="return isFloatNumber(this,event);" />
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">(ABT/non-ABT/DLMS)Meter Type (CM): </label>
                                                <input id="txtAbtCM" class="form-control nospace" />
                                            </div>
                                            <div class="col-4">
                                                <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'mtrMake');">Click Here & Add</a>
                                                <label class="form-label">Meter Make (CM):</label>
                                                <select class="default-select2" id="ddlMeterCheckCM"></select>
                                            </div>
                                            <div class="col-4" id="idImp1">
                                                <div>
                                                    <div class="form-check mt-4">
                                                        <input class="form-check-input" type="checkbox" id="inlineRadio2" name="rdoStatus1" value="R">
                                                        <label class="form-label" for="inlineRadio2">Imp  <i class="bi bi-arrow-right"></i>Exp</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row mt-4">
                                    <div class="col-4">
                                        <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'ct');">Click Here & Add</a><label class="form-label">CT Ratio:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlCtRation"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'pt');">Click Here & Add</a><label class="form-label">PT Ratio:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlPtRatio"></select>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                            </fieldset>
                            <div class="text-end">
                                <button id="btnSave9" class="btn btn-primary" type="button" value="Save" onclick="SaveAll(this);"></button>
                                <button id="btnView9" class="btn btn-secondary" type="button" onclick="View9();">View</button>
                                <button id="btnClear9" class="btn btn-danger" type="button" onclick="clearFields('btnClear9');">Clear</button>
                            </div>
                        </div>
                        <!-- Check Meter Tab -->
                        <div class="tab-pane fade" id="Checkmeter-tab">
                            <div class="panel panel-inverse">
                                <div class="panel-heading">
                                    <h4 class="panel-title">Add Check Meter
                          <b class="badge d-inline-flex align-items-center p-0 ms-1"></b>
                                    </h4>
                                </div>
                            </div>

                            <fieldset>
                                <div class="row">
                                    <div class="col-4">
                                        <label class="form-label">Kptcl Zone:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlZonechkmtr" onchange="ChangeEscom(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Kptcl Circle:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlCirclechkmetr" onchange="ChangeEscom(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Kptcl Division:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlDivisionchkmtr" onchange="ChangeEscom(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Type of Consumer:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlconsumerchkmeter" onchange="ChangeEscom(this)"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4" id="idsubstion">
                                        <label class="form-label">Sub-Station:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlSubStationchkmtr" onchange="ChangeEscom(this)"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4" id="identity">
                                        <label class="form-label">Entity Name:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlentitychkmtr" onchange="ChangeEscom(this)"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Main Meter:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlmaincheck" onchange="ChangeEscom(this)"></select>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                            </fieldset>
                            <br />

                            <!-- Check Meter Details Tab -->
                            <div class="tab-content" id="Checkmeterdetails">

                                <div class="tab-pane fade active show" id="idcheckmeterdetails-tab" role="tabpanel">
                                    <div class="panel panel-inverse">
                                        <div class="panel-heading">
                                            <h4 class="panel-title">Check Meter Details
                                                <b class="badge d-inline-flex align-items-center p-0 ms-1"></b>
                                            </h4>
                                        </div>
                                    </div>
                                </div>


                                <fieldset>
                                    <div class="row">
                                        <div class="col-4">
                                            <label class="form-label">Check Meter:<span class="SpColor">*</span></label>
                                            <input id="txtcheckmeter" class="form-control remove-Validation" oninput="this.value = this.value.trimStart();" placeholder="Enter Check Meter" />
                                            <span class="validation"></span>
                                        </div>
                                        <div class="col-4">
                                            <label class="form-label">MF (Meter Constant):<span class="SpColor">*</span></label>
                                            <input id="txtmf" class="form-control remove-Validation" type="number" step="any" placeholder="Meter Constant" />
                                            <span class="validation"></span>
                                        </div>
                                        <div class="col-4">
                                            <label class="form-label">CT Ratio's:<span class="SpColor">*</span></label>
                                            <select class="default-select2" id="ddlctratiochkmetr" onchange="ChangeEscom(this);"></select>
                                            <span class="validation"></span>
                                        </div>
                                        <div class="col-4">
                                            <label class="form-label">PT Ratio's:<span class="SpColor">*</span></label>
                                            <select class="default-select2" id="ddlptratiochkmetr" onchange="ChangeEscom(this)"></select>
                                            <span class="validation"></span>
                                        </div>

                                        <div class="col-4" id="idchkmtr">
                                            <div>
                                                <div class="form-check mt-4">
                                                    <input class="form-check-input" type="checkbox" id="checkckmeter" name="rdoStatuschkmtr" value="R">
                                                    <label class="form-label" for="checkckmeter">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-4">
                                            <label class="form-label">Date Of Commission:<span class="SpColor">*</span></label>
                                            <input id="txtDatecomchkmetr" class="form-control datepicker-autoClose_future" onkeypress="return false" data-date-format="dd-mm-yyyy" placeholder="Choose Date" />
                                            <span class="validation"></span>
                                        </div>
                                        <div class="col-4">
                                            <label class="form-label">Remarks:<span class="SpColor">*</span></label>
                                            <textarea id="txtremarkchkmeter" class="form-control remove-Validation" rows="4" maxlength="500" placeholder="Enter Remarks... Note: Character limit is 500 letters!"></textarea>
                                            <span class="validation"></span>
                                        </div>
                                    </div>

                                    <div class="text-end mt-4">
                                        <button id="btnSavechkmeter" class="btn btn-primary" value="Save" type="button" onclick="SaveAll(this)">Save</button>
                                        <button id="btnclearchkmeter" class="btn btn-danger" type="button" onclick="clearFields('btnclearchkmeter');">Clear</button>
                                    </div>
                                </fieldset>
                            </div>

                        </div>
                        <div class="tab-pane fade" id="AddMeter_Details_tab">
                            <fieldset>
                                <div class="row">
                                    <div class="col-4">
                                        <label class="form-label">Zone:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlZone_meter_Details" onchange="ChangeDropDowns(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Circle:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlCircle_meter_Details" onchange="ChangeDropDowns(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Division:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlDivision_meter_Details" onchange="ChangeDropDowns(this);"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Type Of Consumer :<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlTypeConscm" onchange="Binding_IP_POINT_Entity_MD();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4 hide" id="divSubStation">
                                        <label class="form-label">Sub-Station :<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlSubIdcm" onchange="change_substation();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">ENTITY/IF POINT:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlIfPointscm" onchange="IFPointOnchange('ddlIfPointscm');"></select>
                                        <span class="validation"></span>
                                    </div>

                                </div>
                                <div class="row hide" id="StnDetails">
                                    <div class="col-3 mt-3">
                                        <label class="form-label">Voltage Class : <span class="badge bg-blue-700" id="lblVol"></span></label>
                                    </div>
                                    <div class="col-3 mt-3">
                                        <label class="form-label">Station Name : <span class="badge bg-blue-700" id="lblStationName"></span></label>
                                    </div>
                                    <div class="col-3 mt-3">
                                        <label class="form-label">Station Date of Commission : <span class="badge bg-blue-700" id="lblStnDate"></span></label>
                                    </div>
                                    <div class="col-3 mt-3">
                                        <label class="form-label">Capacity : <span class="badge bg-blue-700" id="lblCapacity"></span></label>
                                    </div>
                                </div>
                                <div class="row hide mt-3" id="exitsDetail">
                                </div>
                                <div class="row mt-4 hide" id="idRRNODrop">
                                    <div class="col-4">
                                        <label class="form-label">Select No of  RRNo's:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlRRNo">
                                            <option value="0">-- Select RRNo --</option>
                                            <option value="1">1</option>
                                            <option value="2">2</option>
                                            <option value="3">3</option>
                                            <option value="4">4</option>
                                            <option value="5">5</option>
                                            <option value="6">6</option>
                                        </select>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="row mt-4 hide" id="repeaterscells">
                                </div>
                                <div class="row" id="updateRRNO">
                                    <div class="col-4">
                                        <label class="form-label">RRNo: <span class="SpColor">*</span></label>
                                        <input id="txtRRNOEdit" class="form-control" onchange="onchangeRRno(this);" />
                                    </div>
                                </div>
                                <div id="AnotherTwoOption">
                                    <div class="row" id="MainMeter">
                                        <div class="col-4">
                                            <div class="form-check mt-4">
                                                <input class="form-check-input" type="checkbox" id="inlineRadioMainMeter" name="rdoStatus1" value="R" disabled="disabled" checked="checked">
                                                <label class="form-label" for="inlineRadio2">Main Meter </label>
                                            </div>
                                        </div>
                                        <div class="p-3 border border-dark rounded-4 mt-3" id="MainMeterDiv">
                                            <div class="row">
                                                <div class="col-4">
                                                    <label class="form-label">Main Meter Number :<span class="SpColor">*</span></label>
                                                    <input id="txtMainMeterNum" class="form-control nospace" onchange="onchangeMainMtr(this);" />
                                                    <span class="validation"></span>
                                                </div>
                                                <div class="col-4">
                                                    <label class="form-label">MF (Meter Constant) :<span class="SpColor">*</span></label>
                                                    <input id="txtMfMeter" class="form-control nospace" type="number" step="any" />
                                                    <span class="validation"></span>

                                                </div>
                                                <div class="col-4">
                                                    <div>
                                                        <div class="form-check mt-4">
                                                            <input class="form-check-input" type="checkbox" id="checMainmeter1" name="rdoStatus1" value="R">
                                                            <label class="form-label" for="inlineRadio2">Imp  <i class="bi bi-arrow-right"></i>Exp</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row" id="CheckMeter">
                                        <div class="col-4">
                                            <div class="form-check mt-4">
                                                <input class="form-check-input" type="checkbox" id="inlineRadioChkMeter" name="rdoStatus1" value="R" checked="checked" onchange="CheckMeterOnchange(this);">
                                                <label class="form-label" for="inlineRadio2">Check Meter </label>
                                            </div>
                                        </div>
                                        <div class="p-3 border border-dark rounded-4 mt-3" id="CheckMeterDiv">
                                            <div class="row">
                                                <div class="col-4">
                                                    <label class="form-label">Check Meter Number :</label>
                                                    <input id="txtCheckMeterNum" class="form-control nospace" onchange="onchangeChkMtr1(this);" />
                                                </div>
                                                <div class="col-4">
                                                    <label class="form-label">Check MF (Meter Constant) :</label>
                                                    <input id="txtCheckMf" class="form-control nospace" type="number" step="any" />
                                                </div>
                                                <div class="col-4">
                                                    <div>
                                                        <div class="form-check mt-4">
                                                            <input class="form-check-input" type="checkbox" id="checkckmeter1" name="rdoStatuschkmtr" value="R">
                                                            <label class="form-label" for="checkckmeter">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-4">
                                            <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'ct');">Click Here & Add</a><label class="form-label">CT Ratio's : <span class="SpColor">*</span></label>
                                            <select id="ddlCtRationMeter" class="default-select2"></select>
                                            <span class="validation"></span>

                                        </div>
                                        <div class="col-4">
                                            <a href="#" onclick="ActiveModal(event,'pt');" class="alert-link SpColor">Click Here & Add</a><label class="form-label">PT Ratio's :<span class="SpColor">*</span></label>
                                            <select class="default-select2" id="ddlPtRatioMeter"></select>
                                            <span class="validation"></span>

                                        </div>
                                        <div class="col-4">
                                            <label class="form-label">Meter Date Of commission :<span class="SpColor">*</span></label>
                                            <input id="txtMeterDateCom" class="form-control datepicker-autoClose_future nospace" data-date-format="dd-MM-yyyy" />
                                            <span class="validation"></span>

                                        </div>
                                        <div class="col-4">
                                            <a href="#" class="alert-link SpColor" onclick="ActiveModal(event,'mtrMake');">Click Here & Add</a><label class="form-label">Meter Make Type :<span class="SpColor">*</span></label>
                                            <select class="default-select2" id="ddlMeterMakeType"></select>
                                            <span class="validation"></span>

                                        </div>
                                        <div class="col-4">
                                            <label class="form-label">Remarks :<span class="SpColor">*</span></label>
                                            <input id="txtRemakrsRep1" class="form-control" />
                                            <span class="validation"></span>

                                        </div>
                                    </div>
                                </div>
                                <div class="row hide" id="remarks">
                                    <div class="col-4">
                                        <label class="form-label">Remarks:<span class="SpColor">*</span></label>
                                        <input id="txtRemarksRep" class="form-control" />
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="text-end mt-4">
                                    <button id="btnSave10" class="btn btn-primary" value="Save" type="button" onclick="SaveAll(this)"></button>
                                    <button id="btnView10" class="btn btn-secondary" type="button" onclick="BindMeterDetails();">View</button>
                                    <button id="btnClear10" class="btn btn-danger" type="button" onclick="clearFields('btnClear10')">Clear</button>
                                </div>
                            </fieldset>
                        </div>
                        <div class="tab-pane fade" id="AddReplacementMeter">
                            <fieldset>
                                <div class="row">
                                    <div class="col-3" id="StatusRP">
                                        <div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" id="inifpiontRP" name="rdoStatusRP" value="IFPOINT" checked onchange="onChangeinifpointRP()">
                                                <label class="form-check-label" for="inifpiont">IFPOINT</label>
                                            </div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" id="inkpclRP" name="rdoStatusRP" value="KPCL" onchange="onChangeinkpclRP()">
                                                <label class="form-check-label" for="inkpcl">KPCL</label>
                                            </div>
                                        </div>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-4" id="idGeneNameMCRP">
                                        <label class="form-label">Generation Name's:<span class="SpColor">*</span></label>
                                        <select id="ddlGenerationNameMCRP" class="default-select2" onchange="onChnageGenerationNameMCRP();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4" id="idGenetypeMCRP">
                                        <label class="form-label">Generation Type:<span class="SpColor">*</span></label>
                                        <select id="ddlGeneTypeMCRP" class="default-select2" onchange="onChangeGenerationTypeMCRP();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="GenStnMCRP">
                                        <label class="form-label">Generation Station:<span class="SpColor">*</span></label>
                                        <select id="ddlGenerationStnMCRP" class="default-select2" onchange="onChangeGenstaMCRP();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="idTypeMCRP">
                                        <label class="form-label">Type:<span class="SpColor">*</span></label>
                                        <select id="ddlUnitTypeMCRP" class="default-select2" onchange="onChangeUnitMCRP();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="idUnitsMCRP">
                                        <label class="form-label">Units:<span class="SpColor">*</span></label>
                                        <select id="ddlUnitsMCRP" class="default-select2" onchange="Binding_kpclMainCheckMeterRP();"></select>
                                        <span class="validation"></span>

                                    </div>

                                    <div class="col-4 hide" id="idZoneMCRP">
                                        <label class="form-label">Zone: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlZoneGenMCRP" onchange="onChangeEntityMCRP('ddlZoneGenMCRP');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idCircleMCRP">
                                        <label class="form-label">Circle: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlCircleGenMCRP" onchange="onChangeEntityMCRP('ddlCircleGenMCRP');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idDivMCRP">
                                        <label class="form-label">Division: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlDivisionGenMCRP" onchange="onChangeEntityMCRP('ddlDivisionGenMCRP');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idConMCRP">
                                        <label class="form-label">Consumer Type:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlConsumerMCRP" onchange="Binding_IP_POINT_EntityRP();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4 hide" id="idStnMCRP">
                                        <label class="form-label">Sub-Station :<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlStationGenMCRP" onchange="Binding_IP_POINT_EntityRP();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="identityRP">
                                        <label class="form-label">ENTITY/IF POINT:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlIfPointsMCRP" onchange="Binding_MainCheckMeterRP();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Main/Check Meter:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlmmcmMCRP"></select>
                                        <span class="validation"></span>
                                    </div>

                                    <div class="col-4">
                                        <label class="form-label">Final AI(Active Import(KWH)):<span class="SpColor">*</span></label>
                                        <input id="txtfinalaiRP" class="form-control" onkeypress="return isFloatNumber(this,event);" placeholder="Enter AI" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Final AE(Active Export(KWH)):<span class="SpColor">*</span></label>
                                        <input id="txtfinalaeRP" class="form-control" onkeypress="return isFloatNumber(this,event);" placeholder="Enter AI" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Date of Meter Expiry:<span class="SpColor">*</span></label>
                                        <input id="txtMDateMCRPexp" class="form-control datepicker-autoClose" data-date-format="dd-mm-yyyy" placeholder="Choose Date" />
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Remarks:<span class="SpColor">*</span></label>
                                        <textarea id="txtRemarksMCRPexp" class="form-control" maxlength="500" placeholder="Enter Remarks"></textarea>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Block:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlblockRPexp"></select>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="row mt-4">
                                    <h1 class="text-center">Replacement Meter Constant</h1>
                                    <div class="p-3 border border-dark rounded-4">
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Replaced Main/Check Meter No:<span class="SpColor">*</span></label>
                                                <input id="txtmeternoRP" class="form-control" onchange="CheckMainMeterRP();" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">MF (Meter Constant):<span class="SpColor">*</span></label>
                                                <input id="txtMfMCRP" class="form-control" onkeypress="return isFloatNumber(this,event);" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Meter Make(MM):<span class="SpColor">*</span> </label>
                                                <select class="default-select2" id="ddlMeterMakeRP"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">CT Ratio:<span class="SpColor">*</span></label>
                                                <select class="default-select2" id="ddlCtRationMCRP"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">PT Ratio:<span class="SpColor">*</span></label>
                                                <select class="default-select2" id="ddlPtRatioMCRP"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Initial AI(Active Import(KWH)):<span class="SpColor">*</span></label>
                                                <input id="txtinitialaiRP" class="form-control" onkeypress="return isFloatNumber(this,event);" placeholder="Enter AI" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Initial AE(Active Export(KWH)):<span class="SpColor">*</span></label>
                                                <input id="txtinitialaeRP" class="form-control" onkeypress="return isFloatNumber(this,event);" placeholder="Enter AI" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Meter Date of Commission:<span class="SpColor">*</span></label>
                                                <input id="txtMDateMCRP" class="form-control datepicker-autoClose" data-date-format="dd-mm-yyyy" placeholder="Choose Date" />
                                                <span class="validation"></span>

                                            </div>
                                            <div class="col-4">
                                                <label class="form-label"><a class="alert-link SpColor" onclick="ADDMeterFaulty()">CLICK HERE & ADD</a>Meter Faulty Type:<span class="SpColor">*</span></label>
                                                <select class="default-select2" id="ddlmeterfaultyRP"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Meter Faulty Reason:</label>
                                                <input id="txtmeterfaultyRP" class="form-control" />
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Block:<span class="SpColor">*</span></label>
                                                <select class="default-select2" id="ddlblockRP"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4" id="idImpMCCRP">
                                                <div>
                                                    <div class="form-check mt-4">
                                                        <input class="form-check-input" type="checkbox" id="inlineRadio1MCRP" name="rdoStatusMCRP" value="R">
                                                        <label class="form-label" for="inlineRadio1">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Remarks:<span class="SpColor">*</span></label>
                                                <textarea id="txtRemarksMCRP" class="form-control" maxlength="500" placeholder="Enter Remarks"></textarea>
                                                <span class="validation"></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </fieldset>
                            <br />
                            <div class="text-end">
                                <button id="btnSaveMCRP" class="btn btn-primary" type="button" value="Save"></button>
                            </div>
                            <div class="row mt-4" id="meterfaultyRP" style="display: none">
                                <h1 class="text-center">Add Meter Faulty Type</h1>
                                <div class="p-3 border border-dark rounded-4">
                                    <div class="row">
                                        <div class="col-3">
                                            <label class="form-label">ADD Meter Faulty Type:<span class="SpColor">*</span></label>
                                            <input id="id_meterfaulty" class="form-control" />
                                        </div>

                                    </div>
                                    <div class="text-end">
                                        <button id="btnSave_meterfaulty" class="btn btn-primary" type="button" onclick="btnSave_meterfaulty">Save</button>
                                        <a class="btn btn-white" onclick="ADDMeterFaultyClose()">Close</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="tab-pane fade" id="AddMeterConstant">
                            <fieldset>
                                <div class="row">
                                    <div class="col-3" id="Status">
                                        <div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" id="inifpiont" name="rdoStatusMMC" value="IFPOINT" checked onchange="onChangeinifpoint()">
                                                <label class="form-check-label" for="inifpiont">IFPOINT</label>
                                            </div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" id="inkpcl" name="rdoStatusMMC" value="KPCL" onchange="onChangeinkpcl()">
                                                <label class="form-check-label" for="inkpcl">KPCL</label>
                                            </div>
                                        </div>
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-4" id="idGeneNameMC">
                                        <label class="form-label">Generation Name's:<span class="SpColor">*</span></label>
                                        <select id="ddlGenerationNameMC" class="default-select2" onchange="onChnageGenerationNameMC();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4" id="idGenetypeMC">
                                        <label class="form-label">Generation Type:<span class="SpColor">*</span></label>
                                        <select id="ddlGeneTypeMC" class="default-select2" onchange="onChangeGenerationTypeMC();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="GenStnMC">
                                        <label class="form-label">Generation Station:<span class="SpColor">*</span></label>
                                        <select id="ddlGenerationStnMC" class="default-select2" onchange="onChangeGenstaMC();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="idTypeMC">
                                        <label class="form-label">Type:<span class="SpColor">*</span></label>
                                        <select id="ddlUnitTypeMC" class="default-select2" onchange="onChangeUnitMC();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4" id="idUnitsMC">
                                        <label class="form-label">Units:<span class="SpColor">*</span></label>
                                        <select id="ddlUnitsMC" class="default-select2" onchange="Binding_kpclMainCheckMeter();"></select>
                                        <span class="validation"></span>

                                    </div>

                                    <div class="col-4 hide" id="idZoneMC">
                                        <label class="form-label">Zone: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlZoneGenMC" onchange="onChangeEntityMC('ddlZoneGenMC');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idCircleMC">
                                        <label class="form-label">Circle: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlCircleGenMC" onchange="onChangeEntityMC('ddlCircleGenMC');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idDivMC">
                                        <label class="form-label">Division: <span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlDivisionGenMC" onchange="onChangeEntityMC('ddlDivisionGenMC');"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="idConMC">
                                        <label class="form-label">Consumer Type:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlConsumerMC" onchange="Binding_IP_POINT_Entity();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4 hide" id="idStnMC">
                                        <label class="form-label">Sub-Station :<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlStationGenMC" onchange="Binding_IP_POINT_Entity();"></select>
                                        <span class="validation"></span>

                                    </div>
                                    <div class="col-4 hide" id="identityMtr">
                                        <label class="form-label">ENTITY/IF POINT:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlIfPointsMC" onchange="Binding_MainCheckMeter();"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Main/Check Meter:<span class="SpColor">*</span></label>
                                        <select class="default-select2" id="ddlmmcmMC"></select>
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Final AI(Active Import(KWH)):<span class="SpColor">*</span></label>
                                        <input id="txtfinalai" class="form-control" onkeypress="return isFloatNumber(this,event);" placeholder="Enter AI" />
                                        <span class="validation"></span>
                                    </div>
                                    <div class="col-4">
                                        <label class="form-label">Final AE(Active Export(KWH)):<span class="SpColor">*</span></label>
                                        <input id="txtfinalae" class="form-control" onkeypress="return isFloatNumber(this,event);" placeholder="Enter AI" />
                                        <span class="validation"></span>
                                    </div>
                                </div>
                                <div class="row mt-4">
                                    <h1 class="text-center">Replacement Meter Constant</h1>
                                    <div class="p-3 border border-dark rounded-4">
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">MF (Meter Constant):<span class="SpColor">*</span></label>
                                                <input id="txtMfMC" class="form-control" onkeypress="return isFloatNumber(this,event);" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">CT Ratio:<span class="SpColor">*</span></label>
                                                <select class="default-select2" id="ddlCtRationMC"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">PT Ratio:<span class="SpColor">*</span></label>
                                                <select class="default-select2" id="ddlPtRatioMC"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Initial AI(Active Import(KWH)):<span class="SpColor">*</span></label>
                                                <input id="txtinitialai" class="form-control" onkeypress="return isFloatNumber(this,event);" placeholder="Enter AI" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Initial AE(Active Export(KWH)):<span class="SpColor">*</span></label>
                                                <input id="txtinitialae" class="form-control" onkeypress="return isFloatNumber(this,event);" placeholder="Enter AI" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Date of Meter Constant Changed:<span class="SpColor">*</span></label>
                                                <input id="txtMDateMC" class="form-control datepicker-autoClose" data-date-format="dd-mm-yyyy" placeholder="Choose Date" />
                                                <span class="validation"></span>

                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Block:<span class="SpColor">*</span></label>
                                                <select class="default-select2" id="ddlblock"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4" id="idImpMCC">
                                                <div>
                                                    <div class="form-check mt-4">
                                                        <input class="form-check-input" type="checkbox" id="inlineRadio1MC" name="rdoStatusMC" value="R">
                                                        <label class="form-label" for="inlineRadio1">Imp <i class="bi bi-arrow-right"></i>Exp</label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Remarks:<span class="SpColor">*</span></label>
                                                <textarea id="txtRemarksMC" class="form-control" maxlength="500" placeholder="Enter Remarks"></textarea>
                                                <span class="validation"></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </fieldset>
                            <br />
                            <div class="text-end">
                                <button id="btnSaveMC" class="btn btn-primary" type="button" value="Save"></button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="text-dark">
                <div class="modal fade" id="IF_modal" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">IF Point Details </h4>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody">
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Escom: <span id="spEscom" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            Zone: <span id="spZone" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>

                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Circle: <span id="spCircle" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            Division: <span id="spDivision" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Station: <span id="spStation" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Voltage: <span id="spVoltage" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Consumer Type: <span id="spConsumer" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Enity Name: <span id="spEntity" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Date of Commission: <span id="spDate" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Generation Type: <span id="spGenType" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Capacity(MW): <span id="spCapacity" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">WB/OA/PPA/REDSM/OTHERS: <span id="spWOPR" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">PPA Related Escom: <span id="spPPA" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">EHT Type: <span id="spEHT" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Contact No: <span id="spContact" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Email Id: <span id="spEmail" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Latitudes: <span id="spLat" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Longitudes: <span id="spLong" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Address: <span id="spAddress" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Remarks: <span id="spRemarks" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button id="btnSave-modal" class="btn btn-primary" type="button" onclick="Save_Update_delete_Data('#AddEntity-tab')">Save</button>
                                <a href="javascript:;" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="Generator_modal" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Kptcl Details </h4>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody1">

                                <div class="row">
                                    <div class="col-6 mt-3">
                                        <label class="form-label">Generation Name: <span id="spGen" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGeneType">
                                        <label class="form-label">Generation Type: <span id="spGeneType" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGeneStn">
                                        <label class="form-label">Generation Station: <span id="spGenStation" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGenType">
                                        <label class="form-label">Type: <span id="spType" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGenUnits">
                                        <label class="form-label">Units: <span id="spUnit" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGeneZone">
                                        <label class="form-label">Zone: <span id="spGenZone" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGeneCir">
                                        <label class="form-label">Circle: <span id="spGenCircle" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGeneDiv">
                                        <label class="form-label">Division: <span id="spGenDivision" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGenStn">
                                        <label class="form-label">Station: <span id="spgStation1" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idLine">
                                        <label class="form-label">Line Name: <span id="spLineName" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGenLineCode">
                                        <label class="form-label">Line Code: <span id="spLineCode" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3" id="idGenCap">
                                        <label class="form-label">Capacity (MW): <span id="spGenCapacity" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">Voltage: <span id="spGenVoltage" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">Meter Date of Commission: <span id="spMDate" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">Main Meter (Slno): <span id="spMainMeter" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">MF(MM): <span id="spMainMeterMF" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">ABT/non-ABT/DLMS)Meter Type (MM): <span id="spAbt" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">Meter Make(MM): <span id="spMeterMake" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">Check Meter (Slno): <span id="spCheckMeter" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">MF(CM): <span id="spMF" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">ABT/non-ABT/DLMS)Meter Type (CM): <span id="spAbtCM" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <div class="form-label">Meter Make (CM):<span id="spMeterMakeCM" class="badge bg-blue-700"></span></div>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">CT Ratio: <span id="spCTRatio" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6 mt-3">
                                        <label class="form-label">PT Ratio: <span id="spPTRatio" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>

                            </div>
                            <div class="modal-footer">
                                <button id="btnSave-modal1" class="btn btn-primary" type="button" onclick="Save_Update_delete_Data('#AddGenerator')">Save</button>
                                <a href="javascript:;" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="Checkmeter_modal" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Replace Meter Details </h4>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBodychkmtr">
                                <!-- Modal Content -->
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Zone: <span id="spchkzone" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Circle: <span id="spchkcircle" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Division: <span id="spchkDivision" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Consumer Type: <span id="spchkConsumer" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3" id="substation_ifpoint">
                                    <div class="col-6">
                                        <label class="form-label">Sub-Station: <span id="spchkstation" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Entity Name: <span id="spchkentity" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Main Meter: <span id="spchkmainmtr" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Check Meter: <span id="spchkmtr" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Meter Constant: <span id="spchkmtrcons" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">CT Ratio's: <span id="spchkctratio" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">PT Ratio's: <span id="spchkptratio" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Date of Commission: <span id="spchkdoc" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Remarks: <span id="spchkremark" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button id="chkbtnSave-modal" class="btn btn-primary" type="button" onclick="Save_Update_delete_Data('#Checkmeter-tab')">Save</button>
                                <a href="javascript:;" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="MeterDetails_modal" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-xl">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Configure Meter Details</h4>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody3">
                                <div class="row">
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Zone :<span id="lblMeterZone" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-4  mt-3">
                                        <label class="form-label">Circle :<span id="lblMeterCircle" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Division :<span id="lblMeterDivision" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Consumer Type :<span id="lblMeterConsumer" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Station :<span id="lblMeterStn" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Entity/IF Point :<span id="lblMeterEnIF" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row" id="Another">
                                    <div class="col-4 mt-3">
                                        <label class="form-label">RRNO :<span id="lblRRNO" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Main Meter Number : <span class="badge bg-blue-700" id="lblMainMeter"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Main MF (Meter Constant) : <span class="badge bg-blue-700" id="lblMainMF"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Check Meter Number : <span class="badge bg-blue-700" id="lblChkMtrNum"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Check MF (Meter Constant) : <span class="badge bg-blue-700" id="lblChkMF"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">CT Ratios : <span class="badge bg-blue-700" id="lblCt"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">PT Ratios : <span class="badge bg-blue-700" id="lblPt"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Date Of commission : <span class="badge bg-blue-700" id="lblDateComm"></span></label>
                                    </div>
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Meter Make Type : <span class="badge bg-blue-700" id="lblMeterMakeType"></span></label>
                                    </div>
                                    <%-- <div class="col-4 mt-4">
                                        <label class="form-label">Remarks : <span class="badge bg-blue-700" id="lblRem"></span></label>
                                    </div>--%>
                                </div>
                                <div class="row">
                                    <div class="col-4 mt-3">
                                        <label class="form-label">Remarks :<span id="lblRemarks" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-4">
                                    </div>
                                    <div class="col-4">
                                    </div>
                                </div>

                                <div class="innerBody">
                                </div>
                                <div class="modal-footer">
                                    <button id="btnSaveMeterDetails" class="btn btn-primary" type="button" onclick="Save_Update_delete_Data('#AddMeter_Details_tab')">Save</button>
                                    <a href="javascript:;" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade fake" id="MeterDetails_Config_modal" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-xxl">
                        <div class="modal-content custom-Content">
                            <div class="modal-header">
                                <h4 class="modal-title">Configure Child Meter Details</h4>
                                <button type="button" class="btn-close bg-danger" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody4">
                                <div class="table-responsive">
                                    <table id="tbl_NewChild" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                        <thead>
                                            <tr>
                                                <th class="table-active">Generator Name</th>
                                                <th class="table-active">RR NO</th>
                                                <th class="table-active">Capacity</th>

                                                <th class="table-active">Main Meter No</th>
                                                <th class="table-active">Main MF</th>
                                                <th class="table-active">Main IMP/EXP</th>

                                                <th class="table-active">Check Meter No</th>
                                                <th class="table-active">Check MF</th>
                                                <th class="table-active">Check IMP/EXP</th>
                                                <th class="table-active">Gen type</th>
                                                <th class="table-active">Meter Make</th>
                                                <th class="table-active">CT Ratio</th>
                                                <th class="table-active">PT Ratio</th>
                                                <th class="table-active"></th>
                                            </tr>
                                        </thead>
                                        <tbody id="bodyyy">
                                        </tbody>
                                    </table>

                                </div>
                            </div>
                            <div class="modal-footer">
                                <button id="btnSaveMeterDetails_1" class="btn btn-primary" type="button" onclick="ValidateSavePluse(this);">Save</button>
                                <a href="javascript:;" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="Consumer_modal" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content custom-Content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add Consumer Details</h4>
                                <button type="button" class="btn-close bg-danger" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody5">
                                <div class="row hide" id="ExtraDiv">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Type of Consumer:<span class="SpColor">*</span></label>
                                                <input id="txtConsumer" class="form-control remove-Validation" placeholder="Enter Type of Consumer" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Generation Type:<span class="SpColor">*</span></label>
                                                <select id="ddlGeneration" class="form-select">
                                                    <option value="">-- Select Generation Type --</option>
                                                    <option value="DIST">Distribution</option>
                                                    <option value="GEN">Generation</option>
                                                    <option value="TRANS">Transmission</option>
                                                </select>
                                                <span class="validation"></span>
                                            </div>
                                        </div>
                                        <div class="text-end mt-4">
                                            <button id="btnSave" class="btn btn-primary" type="button" onclick="SaveAll(this);"></button>
                                            <button id="btnView" class="btn btn-secondary" type="button" onclick="BindData();">View</button>
                                            <button id="btnClear" class="btn btn-danger" type="button" onclick="clearFields('btnClear');">Clear</button>
                                        </div>
                                    </fieldset>
                                </div>
                                <div class="row mt-3">
                                    <div id="idTblCon" class="hide">
                                        <table id="tblConsumer" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">Consumer ID</th>
                                                    <th class="table-active">Consumer Name</th>
                                                    <th class="table-active">Generator Type</th>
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
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="GenerationName_modal" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content custom-Content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add Generation Details</h4>
                                <button type="button" class="btn-close bg-danger" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody6">
                                <div class="row">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Generation Name:<span class="SpColor">*</span></label>
                                                <input id="txtGenerationName" class="form-control" placeholder="Enter Generation Name" />
                                                <span class="validation"></span>
                                            </div>
                                        </div>
                                        <div class="text-end mt-4">
                                            <button id="btnSave3" class="btn btn-primary" value="Save" type="button" onclick="SaveAll(this);"></button>
                                            <button id="btnView3" class="btn btn-secondary" type="button" onclick="BindGnameData();">View</button>
                                            <button id="btnClear3" class="btn btn-danger" type="button" onclick="clearFields('btnClear3');">Clear</button>
                                        </div>
                                    </fieldset>
                                </div>
                                <div class="row mt-3">
                                    <div class="hide" id="idTblGname">
                                        <table id="tblGname" width="100%" class="table table-striped table-bordered align-middle text-nowrap ">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">MGID</th>
                                                    <th class="table-active">MGName</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody2">
                                            </tbody>
                                        </table>

                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
                <div class="modal fade" id="GenerationType_modal" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content custom-Content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add Generation Type Details</h4>
                                <button type="button" class="btn-close bg-danger" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody7">
                                <div class="row">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Type of Generation:<span class="SpColor">*</span></label>
                                                <input id="txtGeneration" class="form-control" placeholder="Enter Type of Generation" />
                                                <span class="validation"></span>
                                            </div>
                                        </div>
                                        <div class="text-end mt-4">
                                            <button id="btnSave2" class="btn btn-primary" type="button" onclick="SaveAll(this);"></button>
                                            <button id="btnView2" class="btn btn-secondary" type="button" onclick="BindGTypeData();">View</button>
                                            <button id="btnClear2" class="btn btn-danger" type="button" onclick="clearFields('btnClear2');">Clear</button>
                                        </div>
                                    </fieldset>
                                </div>
                                <div class="row mt-3">
                                    <div class="hide" id="idTblGtype">
                                        <table id="tblGtype" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">GID</th>
                                                    <th class="table-active">GName</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody1">
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
                <div class="modal fade" id="GenerationStn_Modal" arial-modal="true" role="dialog" arial-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add Generation Station Details</h4>
                                <button type="button" class="btn-close bg-danger" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody8">
                                <fieldset>
                                    <div class="row">
                                        <div class="col-4">
                                            <label class="form-label">Generation Name's:<span class="SpColor">*</span></label>
                                            <select id="ddlGName" class="form-select"></select>
                                            <span class="validation"></span>
                                        </div>
                                        <div class="col-4">
                                            <label class="form-label">Generation Type:<span class="SpColor">*</span></label>
                                            <select class="form-select" id="ddlGType"></select>
                                            <span class="validation"></span>
                                        </div>
                                        <div class="col-4">
                                            <label class="form-label">Generation Station:<span class="SpColor">*</span></label>
                                            <input id="txtGStation" class="form-control" placeholder="Enter Generation Station" />
                                            <span class="validation"></span>
                                        </div>
                                    </div>
                                    <div class="text-end mt-4">
                                        <button id="btnSave4" class="btn btn-primary" value="Save" type="button" onclick="SaveAll(this);"></button>
                                        <button id="btnView4" class="btn btn-secondary" type="button" onclick="BindGStationData();">View</button>
                                        <button id="btnClear4" class="btn btn-danger" type="button" onclick="clearFields('btnClear4');">Clear</button>
                                    </div>
                                </fieldset>

                                <div class="row mt-3">
                                    <div class="hide" id="idTblGenStation">
                                        <table id="tblGenStation" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">Gstid</th>
                                                    <th class="table-active">Generation Station</th>
                                                    <th class="table-active">Generation Name</th>
                                                    <th class="table-active">Gsmid</th>
                                                    <th class="table-active">Generation Type</th>
                                                    <th class="table-active">GID</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody3">
                                            </tbody>
                                        </table>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="Unit_Modal" arial-modal="true" role="dialog" arial-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add Master Units</h4>
                                <button type="button" class="btn-close bg-danger" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody9">
                                <div class="row">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Generation Name's:<span class="SpColor">*</span></label>
                                                <select id="ddlGenName" class="form-select" onchange="onChangeGenName();"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Generation Type:<span class="SpColor">*</span></label>
                                                <select id="ddlGenType" class="form-select" onchange="onChangeGenType();"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4" id="stn">
                                                <label class="form-label">Generation Station:<span class="SpColor">*</span></label>
                                                <select id="ddlGenStation" class="form-select"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Type:<span class="SpColor">*</span></label>
                                                <select id="ddlType" class="form-select"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4 mt-4">
                                                <label class="form-label">Unit Name Same as Station Name:</label>
                                                <input id="chk" type="checkbox" class="form-check-input" />
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Unit:<span class="SpColor">*</span></label>
                                                <input id="txtUnit" class="form-control nospace" placeholder="Enter Unit" />
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4">
                                                <label class="form-label">Voltage:<span class="SpColor">*</span></label>
                                                <select class="form-select" id="ddlVol"></select>
                                                <span class="validation"></span>
                                            </div>
                                            <div class="col-4" id="divCGSFile">
                                                <label class="form-label">File Name:<span class="SpColor">*</span></label>
                                                <input id="txtFileName" class="form-control nospace" />
                                                <span class="validation"></span>
                                            </div>
                                        </div>
                                        <div class="text-end mt-4">
                                            <button id="btnSave6" class="btn btn-primary" value="Save" type="button" onclick="SaveAll(this);"></button>
                                            <button id="btnView6" class="btn btn-secondary" type="button" onclick="BindUnitsData();">View</button>
                                            <button id="btnClear6" class="btn btn-danger" type="button" onclick="clearFields('btnClear6');">Clear</button>
                                        </div>
                                    </fieldset>
                                </div>

                                <div class="row mt-3">
                                    <div class="hide" id="idTblMstUnits">
                                        <table id="tblUnits" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">UID</th>
                                                    <th class="table-active">GID</th>
                                                    <th class="table-active">MGID</th>
                                                    <th class="table-active">GSTN ID</th>
                                                    <th class="table-active">UNITS</th>
                                                    <th class="table-active">TYPES</th>
                                                    <th class="table-active">Unit Type</th>
                                                    <th class="table-active">KPCLGENID</th>
                                                    <th class="table-active">KPCLENTITY ID</th>
                                                    <th class="table-active">VOLTID</th>
                                                    <th class="table-active">Voltage Class</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                    <th class="table-active">Unit Check</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody5">
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="Eht_Modal" arial-modal="true" role="dialog" arial-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add EHT Type</h4>
                                <button class="btn-close bg-danger" type="button" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody10">
                                <div class="row">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Type of EHT :<span class="SpColor">*</span></label>
                                                <input id="txtEht" class="form-control" placeholder="Enter EHT Type" />
                                                <span class="validation"></span>
                                            </div>

                                        </div>
                                        <div class="text-end mt-4">
                                            <button id="btnSave7" class="btn btn-primary" value="Save" type="button" onclick="SaveAll(this);"></button>
                                            <button id="btnView7" class="btn  btn-secondary" type="button" onclick="BindEHTType();">View</button>
                                            <button id="btnClear7" class="btn btn-danger" type="button" onclick="clearFields('btnClear7');">Clear</button>
                                        </div>
                                    </fieldset>
                                </div>
                                <div class="row mt-3">
                                    <div class="hide" id="idTblEht">
                                        <table id="tblEHt" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">Id</th>
                                                    <th class="table-active">Type</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody6">
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="CTRation_Modal" arial-modal="true" role="dialog" arial-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add CT Ration</h4>
                                <button class="btn-close bg-danger" type="button" data-bs-dismiss="modal" arial-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody11">
                                <div class="row">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">CT RATIO:<span class="SpColor">*</span></label>
                                                <input id="txtCTRatio" class="form-control" placeholder="Enter CT Ration" />
                                                <span class="validation"></span>
                                            </div>
                                        </div>
                                        <div class="text-end mt-4">
                                            <button id="btnSave_CT_Ratio" class="btn btn-primary" type="button" onclick="SaveAll(this);"></button>
                                            <button id="btnView_CT_Ratio" class="btn btn-secondary" type="button" onclick="BindCT_Ratio_Details();">View</button>
                                            <button id="btnClear_CT_Ratio" class="btn btn-danger" type="button" onclick="clearFields('btnClear_CT_Ratio');">Clear</button>
                                        </div>
                                    </fieldset>
                                </div>
                                <div class="row mt-3">

                                    <div class="hide" id="div_CT_Ratio">
                                        <table id="tbl_CT_Ratio" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">ID</th>
                                                    <th class="table-active">CT Ratio Name</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody_CT_Ratio">
                                            </tbody>
                                        </table>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="PTRation_Modal" arial-modal="true" role="dialog" arial-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add PT Ration</h4>
                                <button class="btn-close bg-danger" type="button" data-bs-dismiss="modal" arial-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody12">
                                <div class="row">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">PT RATIO:<span class="SpColor">*</span></label>
                                                <input id="txtPTRatio" class="form-control" placeholder="Enter PT Ration" />
                                                <span class="validation"></span>
                                            </div>
                                        </div>
                                        <div class="text-end mt-4">
                                            <button id="btnSave_PT_Ratio" class="btn btn-primary" type="button" onclick="SaveAll(this)"></button>
                                            <button id="btnView_PT_Ratio" class="btn btn-secondary" type="button" onclick="BindPT_Ratio_Details();">View</button>
                                            <button id="btnClear_PT_Ratio" class="btn btn-danger" type="button" onclick="clearFields('btnClear_PT_Ratio');">Clear</button>
                                        </div>
                                    </fieldset>
                                </div>
                                <div class="row mt-3">
                                    <div id="div_PT_Ratio" class="hide">
                                        <table id="tbl_PT_Ratio" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">ID</th>
                                                    <th class="table-active">PT Ratio Name</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody_PT_Ratio">
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="MtrMake_Modal" arial-modal="true" role="dialog" arial-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add Meter Make Details</h4>
                                <button class="btn-close bg-danger" type="button" data-bs-dismiss="modal" arial-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody13">
                                <div class="row">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Type Of Meter Make:<span class="SpColor">*</span></label>
                                                <input id="txtType_of_meter_make" class="form-control" placeholder="Enter Meter Make Type" />
                                                <span class="validation"></span>
                                            </div>
                                        </div>

                                        <div class="text-end mt-4">
                                            <button id="btnSave_Type_of_meter_make" class="btn btn-primary" type="button" onclick="SaveAll(this)"></button>
                                            <button id="btnView_Type_of_meter_make" class="btn btn-secondary" type="button" onclick="Bind_Type_of_meter_make();">View</button>
                                            <button id="btnClear_Type_of_meter_make" class="btn btn-danger" type="button" onclick="clearFields('btnClear_Type_of_meter_make');">Clear</button>
                                        </div>
                                    </fieldset>
                                </div>
                                <div class="row mt-3">
                                    <div id="div_Type_of_Meter_Make" class="hide">
                                        <table id="tbl_Type_of_Meter_Make" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">ID</th>
                                                    <th class="table-active">Type Of Meter Make</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody_Type_of_Meter_Make">
                                            </tbody>
                                        </table>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="UnitAux_Modal" arial-modal="true" role="dialog" arial-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Add PT Ration</h4>
                                <button class="btn-close bg-danger" type="button" data-bs-dismiss="modal" arial-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBody14">
                                <div class="row">
                                    <fieldset>
                                        <div class="row">
                                            <div class="col-4">
                                                <label class="form-label">Unit Type:<span class="SpColor">*</span></label>
                                                <input id="txtUnitType" class="form-control" placeholder="Enter Unit Type" />
                                                <span class="validation"></span>
                                            </div>
                                        </div>

                                        <div class="text-end mt-4">
                                            <button id="btnSave5" class="btn btn-primary" type="button" value="Save" onclick="SaveAll(this);"></button>
                                            <button id="btnView5" class="btn btn-secondary" type="button" onclick="BindUnitTypeData();">View</button>
                                            <button id="btnClear5" class="btn btn-danger" type="button" onclick="clearFields('btnClear5');">Clear</button>
                                        </div>

                                    </fieldset>
                                </div>
                                <div class="row mt-3">
                                    <div class="hide" id="idTblUnit">
                                        <table id="tblUnitType" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                                            <thead>
                                                <tr>
                                                    <th class="table-active">Actions</th>
                                                    <th class="table-active">Id</th>
                                                    <th class="table-active">Unit Type</th>
                                                    <th class="table-active">Added By</th>
                                                    <th class="table-active">Added On</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblBody4">
                                            </tbody>
                                        </table>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>


                <div class="modal fade" id="MeterConstant" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Kptcl Details </h4>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBodyMC">
                                <div class="hide" id="ifpointMC">
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Zone: <span id="lbzone" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                Circle: <span id="lbcircle" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Division: <span id="lbDivision" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                Consumer Type: <span id="lbConsumerType" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Sub-Station: <span id="lbSubStation" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                ENTITY/IF POINT: <span id="lbentity" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <div class="hide" id="kpclcMC">
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Generation Name: <span id="lbgenname" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                Generation Type: <span id="lbgentype" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Generation Station: <span id="lbgensta" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                Type: <span id="lbtype" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Units: <span id="lbunits" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                            </label>
                                        </div>
                                    </div>
                                </div>

                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Main/Check Meter: <span id="lbmaincheck" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            Final AI(Active Import(KWH)): <span id="lbfinalai" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Final AE(Active Export(KWH)): <span id="lbfinalae" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            MF (Meter Constant): <span id="lbmetercont" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">CT Ratio: <span id="lbctratio" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            PT Ratio: <span id="lbptratio" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Initial AI(Active Import(KWH)): <span id="lbintialai" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            Initial AE(Active Export(KWH)): <span id="lbinitialae" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Date of Meter Constant Changed: <span id="lbdate" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            Block: <span id="lbblock" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button id="btnSave-MC" class="btn btn-primary" type="button" onclick="Save_Update_delete_Data('#AddMeterConstant')">Save</button>
                                <a href="javascript:;" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="MeterConstantRP" aria-modal="true" role="dialog" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h4 class="modal-title">Kptcl Details </h4>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                            </div>
                            <div class="modal-body" id="mBodyMCRP">
                                <div class="hide" id="ifpointMCRP">
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Zone: <span id="lbzoneRP" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                Circle: <span id="lbcircleRP" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Division: <span id="lbDivisionRP" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                Consumer Type: <span id="lbConsumerTypeRP" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Sub-Station: <span id="lbSubStationRP" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                ENTITY/IF POINT: <span id="lbentityRP" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <div class="hide" id="kpclcMCRP">
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Generation Name: <span id="lbgennameRP" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                Generation Type: <span id="lbgentypeRP" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Generation Station: <span id="lbgenstaRP" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                                Type: <span id="lbtypeRP" class="badge bg-blue-700"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="row mt-3">
                                        <div class="col-6">
                                            <label class="form-label">Units: <span id="lbunitsRP" class="badge bg-blue-700"></span></label>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label">
                                            </label>
                                        </div>
                                    </div>
                                </div>

                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Main/Check Meter: <span id="lbmaincheckRP" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            Final AI(Active Import(KWH)): <span id="lbfinalaiRP" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Final AE(Active Export(KWH)): <span id="lbfinalaeRP" class="badge bg-blue-700"></span></label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Replacement Meter No: <span id="lblrepmeterno" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            MF (Meter Constant): <span id="lbmetercontRP" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">CT Ratio: <span id="lbctratioRP" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            PT Ratio: <span id="lbptratioRP" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Initial AI(Active Import(KWH)): <span id="lbintialaiRP" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            Initial AE(Active Export(KWH)): <span id="lbinitialaeRP" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                                <div class="row mt-3">
                                    <div class="col-6">
                                        <label class="form-label">Date of Meter Constant Changed: <span id="lbdateRP" class="badge bg-blue-700"></span></label>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">
                                            Block: <span id="lbblockRP" class="badge bg-blue-700"></span>
                                        </label>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button id="btnSave-MCRP" class="btn btn-primary" type="button" onclick="Save_Update_delete_Data('#AddReplacementMeter')">Save</button>
                                <a href="javascript:;" class="btn btn-white" data-bs-dismiss="modal">Close</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="panel-body">
                <div class="hide" id="idTblEntity">
                    <table id="tblEntity" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">Actions</th>
                                <th class="table-active">IF Id</th>
                                <th class="table-active">Escom Id</th>
                                <th class="table-active">Escom Name</th>
                                <th class="table-active">Zone Id</th>
                                <th class="table-active">Zone Name</th>
                                <th class="table-active">District Id</th>
                                <th class="table-active">District Name</th>
                                <th class="table-active">Circle Id</th>
                                <th class="table-active">Circle Name</th>
                                <th class="table-active">Division Id</th>
                                <th class="table-active">Division Name</th>
                                <th class="table-active">Station Id</th>
                                <th class="table-active">Station Name</th>
                                <th class="table-active">Voltage Id</th>
                                <th class="table-active">Voltage Class</th>
                                <th class="table-active">IFPoint Name</th>
                                <th class="table-active">Date of Commission</th>
                                <th class="table-active">Consumer Id</th>
                                <th class="table-active">Consumer Name</th>
                                <th class="table-active">EHT Id</th>
                                <th class="table-active">EHT Type</th>
                                <th class="table-active">Gen Id</th>
                                <th class="table-active">Gen Name</th>
                                <th class="table-active">PPA/WB/OA/REDSM/OTHERS</th>
                                <th class="table-active">PPAESCOM</th>
                                <th class="table-active">Latitude</th>
                                <th class="table-active">Longitudes</th>
                                <th class="table-active">Capacity</th>
                                <th class="table-active">Remarks</th>
                                <th class="table-active">Address</th>
                                <th class="table-active">Contact No</th>
                                <th class="table-active">Email Id</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="tblBody7">
                        </tbody>
                    </table>

                </div>
                <div class="hide" id="idTblGenerator">
                    <table id="tblGenerator" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">Actions</th>
                                <th class="table-active">Id</th>
                                <th class="table-active">Generators/IPP</th>
                                <th class="table-active">GMID</th>
                                <th class="table-active">Generation Type</th>
                                <th class="table-active">GID</th>
                                <th class="table-active">Sub-Station</th>
                                <th class="table-active">GST ID</th>
                                <th class="table-active">Type</th>
                                <th class="table-active">Type Id</th>
                                <th class="table-active">Units / Lines</th>
                                <th class="table-active">UNIT ID</th>
                                <th class="table-active">Meter SLNO</th>
                                <th class="table-active">Main/Check</th>
                                <th class="table-active">Meter Id</th>
                                <th class="table-active">Main Meter (Type)</th>
                                <th class="table-active">CT RATIO</th>
                                <th class="table-active">CT ID</th>
                                <th class="table-active">PT RATIO</th>
                                <th class="table-active">PT ID</th>
                                <th class="table-active">Meter Constant</th>
                                <th class="table-active">Voltage Class</th>
                                <th class="table-active">VOLTAGE ID</th>
                                <th class="table-active">CAPACITY</th>
                                <th class="table-active">ABT/non-ABT</th>
                                <th class="table-active">Date of Commision</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                                <th class="table-active">FWD</th>
                            </tr>
                        </thead>
                        <tbody id="tblBody8">
                        </tbody>
                    </table>
                </div>
                <div class="hide" id="idTblGenerator1">
                    <table id="tblGenerator1" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">Actions</th>
                                <th class="table-active">SL NO</th>
                                <th class="table-active">Generators/IPP</th>
                                <th class="table-active">Generation ID</th>
                                <th class="table-active">Zone Name</th>
                                <th class="table-active">Zone Id</th>
                                <th class="table-active">Circle Name</th>
                                <th class="table-active">Circle Id</th>
                                <th class="table-active">Division Name</th>
                                <th class="table-active">Division Id</th>
                                <th class="table-active">Station Name</th>
                                <th class="table-active">Station Id</th>
                                <th class="table-active">Line Name</th>
                                <th class="table-active">Line Code</th>
                                <th class="table-active">Date of Commision</th>
                                <th class="table-active">Main/Check</th>
                                <th class="table-active">Meter SLNO</th>
                                <th class="table-active">Meter Constant</th>
                                <th class="table-active">ABT/non-ABT</th>
                                <th class="table-active">Main Meter (Type)</th>
                                <th class="table-active">Make Id</th>
                                <th class="table-active">CT RATIO</th>
                                <th class="table-active">CT ID</th>
                                <th class="table-active">PT RATIO</th>
                                <th class="table-active">PT ID</th>
                                <th class="table-active">Voltage Class</th>
                                <th class="table-active">VOLTAGE ID</th>
                                <th class="table-active">Add By</th>
                                <th class="table-active">Add On</th>
                            </tr>
                        </thead>
                        <tbody id="tblBody9">
                        </tbody>
                    </table>
                </div>
                <div id="div_meter_Details" class="hide">
                    <table id="tbl_Meter_details" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">Actions</th>
                                <th class="table-active">ID</th>
                                <th class="table-active">Escom Name</th>
                                <th class="table-active">Escom ID</th>
                                <th class="table-active">Division Name</th>
                                <th class="table-active">div_id</th>
                                <th class="table-active">Sub-Station</th>
                                <th class="table-active">stn_id</th>
                                <th class="table-active">Consumer</th>
                                <th class="table-active">Consumer_ID</th>
                                <th class="table-active">CT-Ration</th>
                                <th class="table-active">ct_id</th>
                                <th class="table-active">PT-Ration</th>
                                <th class="table-active">pt_id</th>
                                <th class="table-active">IF-Point</th>
                                <th class="table-active">if_id</th>
                                <th class="table-active">RR No</th>
                                <th class="table-active">Meter No</th>
                                <th class="table-active">Meter Constant</th>
                                <th class="table-active">Meter Make</th>
                                <th class="table-active">Meter Make_id</th>
                                <th class="table-active">Main/Check</th>
                                <th class="table-active">FWD/REV</th>
                                <th class="table-active">Date of Commission</th>
                                <th class="table-active">Remarks</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="tblBody_Meter_Details">
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

