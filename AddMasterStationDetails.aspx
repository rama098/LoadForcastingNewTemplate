<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="AddMasterStationDetails.aspx.cs" Inherits="AddMasterStationDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    //ESCOMES
    <script>
        $(document).ready(function () {

            $('a[data-bs-toggle="tab"]').on('show.bs.tab', function (e) {
                var targetTab = $(e.target).attr('href');
                var tabToTableMap = {
                    '#nav-tab-1': '#TABLE_ESCOMS',
                    '#nav-tab-2': '#TABLE_ZONE',
                    '#nav-tab-3': '#TABLE_CIR',
                    '#nav-tab-4': '#TABLE_DIVISION',
                    '#nav-tab-5': '#TABLE_DISTRICT',
                    '#nav-tab-6': "#TABLE_TALUK",
                    '#nav-tab-7': "#TABLE_STATION",
                    '#nav-tab-8': "#TABLE_CONSTITUENCY",
                    '#nav-tab-9': "#TABLE_TLSSDIVISION",
                    '#nav-tab-10': "#TABLE_MWDIVISION",
                    '#nav-tab-11': "#TABLE_SUBDIVISION",
                    '#nav-tab-12': "#TABLE_VOLTAGE",
                    

                };
                var targetTab = $(e.target).attr('href');
                var targetTable = tabToTableMap[targetTab];
                $("#TABLE_ESCOMS, #TABLE_ZONE, #TABLE_CIR, #TABLE_DIVISION, #TABLE_DISTRICT,#TABLE_TALUK").addClass('hide');
                if (targetTable) {
                    $(targetTable).removeClass('hide');
                }
            });


            $("#TABLE_ZONE").hide();
            $("#btnUpdateZONE").hide();
            $("#btnUpdateESCOM").hide();

            $("#btnViewESCOM").on("click", function () {
                $("#TABLE_ESCOMS").show();
                $("#tblESCOMS").show();
                ViewESCOM();

                function ViewESCOM() {
                    debugger;
                    $.ajax({
                        type: 'post',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewESCOM',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblESCOMS', 'tblBODY1');
                            }
                            else {
                                HandleNoData("#tblESCOMS");
                            }
                        },
                    });
                }
            })

            $("#btnViewZONE").on("click", function () {
                $("#TABLE_ZONE").show();
                $("#tblZONE").show();
                ViewZONES();

                function ViewZONES() {
                    debugger;
                    $.ajax({
                        type: 'post',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewZONES',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblZONE', 'bodyZONE');
                            }
                            else {
                                HandleNoData("#tblZONE");
                            }
                        },
                    });
                }
            })

            //CIRCLE
            $("#btnViewCIR").on("click", function () {
                $("#TABLE_CIR").show();
                $("#tblCIRCLE").show();
                ViewCIRCLE();

                function ViewCIRCLE() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewCIRCLES',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblCIRCLE', 'bodyCIR');
                            }
                            else {
                                HandleNoData("#tblCIRCLE");
                            }
                        },

                    });
                }
            })

            //DIVISION
            $("#btndivisioinView").on("click", function () {
                $("#TABLE_DIVISION").show();
                $("#tblDIVISION").show();
                ViewDIVISIONS();

                function ViewDIVISIONS() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewDIVISIONS',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblDIVISION', 'bodyDIVI');
                            }
                            else {
                                HandleNoData("#tblDIVISION");
                            }
                        },

                    });
                }
            })

            //DISTRICT
            $("#btndistview").on("click", function () {
                $("#TABLE_DISTRICT").show();
                $("#tblDISTRICT").show();
                ViewDISTRICT();

                function ViewDISTRICT() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewDISTRICT',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblDISTRICT', 'bodyDISTRICT');
                            }
                            else {
                                HandleNoData('#tblDISTRICT');
                            }
                        },
                    });
                }
            })

            //TALUK
            $("#btntalukview").on("click", function () {
                debugger;
                $("#TABLE_TALUK").show();
                $("#tblTALUK").show();
                ViewTALUK();

                function ViewTALUK() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewTALUK',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblTALUK', 'bodyTALUK');
                            }
                            else {
                                HandleNoData('#tblTALUK');
                            }
                        },

                    });
                }
            })

            //STATIONS
            $("#btnstnview").on("click", function () {
                debugger;
                $("#TABLE_STATION").show();
                $("#tblSTATION").show();
                ViewSTATIONS();


                function ViewSTATIONS() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewSTATIONS',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblSTATION', 'bodySTATION');
                            }
                            else {
                                HandleNoData('#tblSTATION');
                            }
                        },

                    });
                }
            })

            //CONSTITUENCY
            $("#btnconstiview").on("click", function () {
                debugger;
                $("#TABLE_CONSTITUENCY").show();
                $("#tblCONSTITUENCY").show();

                ViewCONSTITUENCY();

                function ViewCONSTITUENCY() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewCONSTITUENCY',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblCONSTITUENCY', 'bodyCONSTITUENCY');
                            }
                            else {
                                HandleNoData('#tblCONSTITUENCY');
                            }
                        },

                    });
                }
            })

            //VOLTAGE
            $("#btnvoltview").on("click", function () {
                $("#TABLE_VOLTAGE").show();
                $("#tblVOLTAGE").show();
                ViewVOLTAGE();

                function ViewVOLTAGE() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewVOLATGE',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblVOLTAGE', 'bodyVOLTAGE');
                            }
                            else {
                                HandleNoData('#tblVOLTAGE');
                            }
                        },

                    });
                }
            })

            //TLSS_DIVISION
            $("#btntlssdivisioinView").on("click", function () {
                $("#TABLE_TLSSDIVISION").show();
                $("#tblTLSSDIVISION").show();
                ViewTLSSDIVISIONS();

                function ViewTLSSDIVISIONS() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewTLSSDIVISIONS',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblTLSSDIVISION', 'bodyTLSSDIVISION');
                            }
                            else {
                                HandleNoData('#tblTLSSDIVISION');
                            }
                        },

                    });
                }
            })

            //MW_DIVISION
            $("#btnmwdivisioinView").on("click", function () {
                $("#TABLE_MWDIVISION").show();
                $("#tblMWDIVISION").show();
                ViewMWDIVISIONS();

                function ViewMWDIVISIONS() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewMWDIVISIONS',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblMWDIVISION', 'bodyMWDIVISION');
                            }
                            else {
                                HandleNoData('#tblMWDIVISION');
                            }
                        },

                    });
                }
            })

            //SUB_DIVISION
            $("#btnsubview").on("click", function () {
                $("#TABLE_SUBDIVISION").show();
                ViewSUBDIVISIONS();

                function ViewSUBDIVISIONS() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewSUBDIVISIONS',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            if (response.d.length != 0) {
                                var cleanedData = cleanData(response.d);
                                addRowsToTable(cleanedData, '#tblSUBDIVISION', 'bodySUBDIVISION');
                            }
                            else {
                                HandleNoData('#tblSUBDIVISION');
                            }
                        },
                    });
                }

            })


            //DATA TABLE
            function addRowsToTable(data, tableID, tableBodyID) {
                debugger;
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


            function HandleNoData(tableId) {
                debugger;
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
                        { width: '100px', targets: 0 }
                    ],
                    fixedColumns: {
                        leftColumns: 1
                    }
                });
                $(tableId).show();
                $("#loaderShow").hide();
            }


            function cleanData(data) {
                return data.map(row => {
                    const { __type, ...cleanRow } = row;
                    return cleanRow;
                });
            }

            function ClearESCOMS() {
                debugger;
                $('#txtescoms').val("");
                $('#txtescofficer').val("");
                $('#txtescmobile').val("");
                $('#txtescemail').val("");
                $('#txtescfax').val("");
                $('#txtescphone').val("");
                $('#txtescadress').val("");
            }

            function editFunction(tr, tableID) {
                debugger;
                $("#loaderShow").show();
                const rowData = Array.from(tr.children).slice(0, -1).map(td => td.textContent);

                id = rowData[1];

                //ESCOMS
                if (tableID == "#tblESCOMS") {
                    $("#txtescoms").val(rowData[2]);
                    $("#txtescofficer").val(rowData[3]);
                    $("#txtescmobile").val(rowData[4]);
                    $("#txtescemail").val(rowData[5]);
                    $("#txtescfax").val(rowData[7]);
                    $("#txtescphone").val(rowData[6]);
                    $("#txtescadress").val(rowData[8]);

                    $("#btnSaveESCOM").hide();
                    $("#btnUpdateESCOM").show();
                    $("#btnViewESCOM").hide();

                }
                //ZONES
                else if (tableID == "#tblZONE") {
                    debugger;

                    $("#txtzonesname").val(rowData[2]);
                    //loadEscoms(rowData[3]);
                    $("#ddlescomszonename").val(rowData[3]);
                    $("#txtfirsmzone").val(rowData[5]);
                    $("#txtzoneofficer").val(rowData[6]);
                    $("#txtzonemob").val(rowData[7]);
                    $("#txtzoneemail").val(rowData[8]);
                    $("#txtzonefax").val(rowData[9]);
                    $("#txtzonephone").val(rowData[10]);
                    $("#txtzoneaddres").val(rowData[11]);

                    $("#btnSaveZONE").hide();
                    $("#btnUpdateZONE").show();
                    $("#btnViewZONE").hide();
                }

                //CIRCLE
                else if (tableID == "#tblCIRCLE") {
                    debugger;
                    $("#txtcirclename").val(rowData[2]);
                    $("#ddlzone").val(rowData[3]);
                    $("#txtcircleoff").val(rowData[5]);
                    $("#txtcirclemobno").val(rowData[6]);
                    $("#txtcirclemail").val(rowData[7]);
                    $("#txtcirclefax").val(rowData[8]);
                    $("#txtcirclephoneno").val(rowData[9]);
                    $("#txtcircleadd").val(rowData[10]);

                    $("#btnSaveCIR").hide();
                    $("#btnUpdateCIR").show();
                    $("#btnViewCIR").hide();

                }

                //DIVISION
                else if (tableID == "#tblDIVISION") {
                    debugger;
                    $("#txtdivisionname").val(rowData[2]);
                    $("#ddldivisioncircle").val(rowData[3]);
                    $("#txtdivisionofficer").val(rowData[5]);
                    $("#txtdivisionmob").val(rowData[6]);
                    $("#txtdivisoinemail").val(rowData[7]);
                    $("#txtdivisioinfax").val(rowData[8]);
                    $("#txtdivisoinphone").val(rowData[9]);
                    $("#txtdivisionaddress").val(rowData[10]);

                    $("#btndivisionSave").hide();
                    $("#btndivisioinUpdate").show();
                    $("#btndivisioinView").hide();
                }
                //DISTRICT
                else if (tableID == "#tblDISTRICT") {
                    debugger;
                    $("#txtdistname").val(rowData[2]);
                    $("#ddldistzone").val(rowData[3]);
                    $("#txtdistoffi").val(rowData[5]);
                    $("#txtdistmob").val(rowData[6]);
                    $("#txtdistemail").val(rowData[7]);
                    $("#txtdistfax").val(rowData[8]);
                    $("#txtdistphone").val(rowData[9]);
                    $("#txtdistaddre").val(rowData[10]);

                    $("#btndistsave").hide();
                    $("#btndistupdate").show();
                    $("#btndistview").hide();
                }
                //TALUK
                else if (tableID == "#tblTALUK") {
                    $("#txttaluk").val(rowData[2]);
                    $("#ddltalukdist").val(rowData[3]);
                    $("#txttalukoffi").val(rowData[5]);
                    $("#txttalukmob").val(rowData[6]);
                    $("#txttalukemail").val(rowData[7]);
                    $("#txttalukfax").val(rowData[8]);
                    $("#txttalukphone").val(rowData[9]);
                    $("#txttalukaddre").val(rowData[10]);

                    $("#btntaluksave").hide();
                    $("#btntalukpdate").show();
                    $("#btntalukview").hide();
                }
                else if (tableID == "#tblSTATION") {
                    $("#txtstnname").val(rowData[2]);
                    $("#ddlstndivi").val(rowData[3]);
                    $("#txtstndateofcomm").val(rowData[5]);
                    $("#txtstnvoltid").val(rowData[6]);
                    $("#txtstnTracapacity").val(rowData[8]);
                    $("#txtstnoffi").val(rowData[9]);
                    $("#txtstnmob").val(rowData[10]);
                    $("#txtstnemail").val(rowData[11]);
                    $("#txtstnfax").val(rowData[12]);
                    $("#txtstnphone").val(rowData[13]);
                    $("#txtstnaddre").val(rowData[14]);
                    $("#txtstnlatitude").val(rowData[15]);
                    $("#txtstnlongitude").val(rowData[16]);
                    $("#ddlstnbelongsto").val(rowData[17]);

                    $("#btnstnsave").hide();
                    $("#btnstnupdate").show();
                    $("#btnstnview").hide();
                }
                else if (tableID == "#tblCONSTITUENCY") {
                    $("#txtconsti").val(rowData[2]);
                    $("#ddlconstidist").val(rowData[3]);
                    $("#txttconstoffi").val(rowData[5]);
                    $("#txtconstimob").val(rowData[6]);
                    $("#txtconstiemail").val(rowData[7]);
                    $("#txtconstifax").val(rowData[8]);
                    $("#txtconstiphone").val(rowData[9]);
                    $("#txtconstiaddre").val(rowData[10]);

                    $("#btnconstisave").hide();
                    $("#btnconstiupdate").show();
                    $("#btnconstiview").hide();
                }
                else if (tableID == "#tblVOLTAGE") {
                    $("#txtvoltage").val(rowData[2]);
                    $("#txtvoltagecode").val(rowData[3]);

                    $("#btnvoltsave").hide();
                    $("#btnvoltupdate").show();
                    $("#btnvoltview").hide();
                }

                else if (tableID == "#tblTLSSDIVISION") {
                    $("#txttlssdivisionname").val(rowData[2]);
                    $("#ddltlssdivisioncircle").val(rowData[3]);
                    $("#txttlsssdivisionofficer").val(rowData[5]);
                    $("#txttlssdivisionmob").val(rowData[6]);
                    $("#txttlssdivisoinemail").val(rowData[7]);
                    $("#txttlssdivisioinfax").val(rowData[8]);
                    $("#txttlssdivisoinphone").val(rowData[9]);
                    $("#txttlssdivisionaddress").val(rowData[10]);

                    $("#btntlssdivisioinUpdate").show();
                    $("#btntlssdivisionSave").hide();
                    $("#btntlssdivisioinView").hide();
                }
                else if (tableID == "#tblMWDIVISION") {
                    $("#txttmwdivisionname").val(rowData[2]);
                    $("#ddlmwdivisioncircle").val(rowData[3]);
                    $("#txtmwdivisionofficer").val(rowData[5]);
                    $("#txttmwdivisionmob").val(rowData[6]);
                    $("#txtmwdivisoinemail").val(rowData[7]);
                    $("#txttmwdivisioinfax").val(rowData[8]);
                    $("#txtmwdivisoinphone").val(rowData[9]);
                    $("#txttmwdivisionaddress").val(rowData[10]);

                    $("#btnmwdivisioinUpdate").show();
                    $("#btnmwdivisionSave").hide();
                    $("#btnmwdivisioinView").hide();

                }
                else if (tableID == "#tblSUBDIVISION") {
                    $("#txtsubdiv").val(rowData[2]);
                    $("#ddlsubdivision").val(rowData[3]);
                    $("#txtsubofficer").val(rowData[5]);
                    $("#txtsubmobno").val(rowData[6]);
                    $("#txtsubemail").val(rowData[7]);
                    $("#txtsubfax").val(rowData[8]);
                    $("#txtsubphone").val(rowData[9]);
                    $("#txtsubaddress").val(rowData[10]);

                    $("#btnsubupdate").show();
                    $("#btnsubsave").hide();
                    $("#btnsubview").hide();
                }



                $("#loaderShow").hide();
            }


            function deletFunction(tr, tableID) {

                debugger;
                if (tableID == "#tblESCOMS") {
                    // Get DataTable instance
                    var table = $('#tblESCOMS').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletMidESCOM = rowData[1];// SLNO (hidden)


                    if (deletMidESCOM) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteESCOM',
                                data: JSON.stringify({ deletMidESCOM: deletMidESCOM }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');
                                        //ViewESCOM();  // Refresh data after successful deletion
                                        $("#TABLE_ESCOMS").hide();
                                        $("#tblESCOMS").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();

                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error deleting data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }
                }
                else if (tableID == "#tblZONE") {
                    var table = $('#tblZONE').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletMidZONE = rowData[1]; // SLNO (hidden)

                    if (deletMidZONE) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteZONE',
                                data: JSON.stringify({ deletMidZONE: deletMidZONE }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');
                                        //ViewZONES();  // Refresh data after successful deletion
                                        $("#TABLE_ZONE").hide();
                                        $("#tblZONE").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error deleting data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }
                }
                else if (tableID == "#tblCIRCLE") {
                    // Get DataTable instance
                    var table = $('#tblCIRCLE').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletMid = rowData[1]; // SLNO (hidden)

                    if (deletMid) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteData',
                                data: JSON.stringify({ deletMid: deletMid }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');
                                        //BindData();  // Refresh data after successful deletion
                                        $("#TABLE_CIR").hide();
                                        $("#tblCIRCLE").hide();
                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error deleting data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }
                }
                else if (tableID == "#tblDIVISION") {
                    // Get DataTable instance
                    var table = $('#tblDIVISION').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletMidDIVISION = rowData[1]; // SLNO (hidden)

                    if (deletMidDIVISION) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteDIVISION',
                                data: JSON.stringify({ deletMidDIVISION: deletMidDIVISION }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');
                                        //ViewDIVISIONS();  // Refresh data after successful deletion
                                        $("#TABLE_DIVISION").hide();
                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error deleting data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }

                }

                else if (tableID == "#tblDISTRICT") {

                    // Get DataTable instance
                    var table = $("#tblDISTRICT").DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    //Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletDISTRICT = rowData[1]; // SLNO (hidden)

                    if (deletDISTRICT) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteDISTRICT',
                                data: JSON.stringify({ deletDISTRICT: deletDISTRICT }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');

                                        $("#TABLE_DISTRICT").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error saving data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }
                }

                else if (tableID == "#tblTALUK") {
                    debugger;

                    var table = $('#tblTALUK').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletTALUK = rowData[1]; // SLNO (hidden)

                    if (deletTALUK) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteTALUK',
                                data: JSON.stringify({ deletTALUK: deletTALUK }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');

                                        $("#TABLE_TALUK").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error deleting data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }

                }

                else if (tableID == "#tblSTATION") {
                    debugger;
                    // Get DataTable instance
                    var table = $('#tblSTATION').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletSTATIONS = rowData[1]; // SLNO (hidden)

                    if (deletSTATIONS) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteSTATIONS',
                                data: JSON.stringify({ deletSTATIONS: deletSTATIONS }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');

                                        $("#TABLE_STATION").hide();
                                        $("#tblSTATION").hide();
                                        $("#btnstnsave").show();
                                        $("#btnstnview").show();
                                        $("#btnstnupdate").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error deleting data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }
                }

                else if (tableID == "#tblCONSTITUENCY") {
                    debugger;

                    // Get DataTable instance
                    var table = $('#tblCONSTITUENCY').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletCONSTII = rowData[1]; // SLNO (hidden)

                    if (deletCONSTII) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteCONSTII',
                                data: JSON.stringify({ deletCONSTII: deletCONSTII }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');

                                        $("#TABLE_CONSTITUENCY").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error deleting data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }
                }

                else if (tableID == "#tblVOLTAGE") {
                    debugger;

                    // Get DataTable instance
                    var table = $('#tblVOLTAGE').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletVOLT = rowData[1]; // SLNO (hidden)

                    if (deletVOLT) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteVOLTAGE',
                                data: JSON.stringify({ deletVOLT: deletVOLT }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');

                                        $("#TABLE_VOLTAGE").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error deleting data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }

                }
                else if (tableID == "#tblTLSSDIVISION") {
                    debugger;
                    // Get DataTable instance
                    var table = $('#tblTLSSDIVISION').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    var deletTLSSDIVISION = rowData[1];

                    if (deletTLSSDIVISION) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteTLSSDIVISION',
                                data: JSON.stringify({ deletTLSSDIVISION: deletTLSSDIVISION }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');

                                        $("#TABLE_TLSSDIVISION").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error saving data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }

                }

                else if (tableID == "#tblMWDIVISION") {

                    // Get DataTable instance
                    var table = $('#tblMWDIVISION').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletMWDIVISION = rowData[1]; // SLNO (hidden)

                    if (deletMWDIVISION) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteMWDIVISION',
                                data: JSON.stringify({ deletMWDIVISION: deletMWDIVISION }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');

                                        $("#TABLE_MWDIVISION").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error saving data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }

                }

                else if (tableID == "#tblSUBDIVISION") {

                    // Get DataTable instance
                    var table = $('#tblSUBDIVISION').DataTable();

                    // Get the row index
                    var rowIndex = $(tr).index();

                    // Retrieve full row data, including hidden columns
                    var rowData = table.row(rowIndex).data();

                    // Extract hidden and visible column data
                    var deletSUBDIVISION = rowData[1]; // SLNO (hidden)

                    if (deletSUBDIVISION) {
                        // Simple confirmation prompt instead of swal
                        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                        if (confirmDelete) {
                            $.ajax({
                                type: 'POST',
                                dataType: 'json',
                                contentType: 'application/json;charset=utf-8',
                                url: '/AddMasterStationDetails.aspx/DeleteSUBDIVISION',
                                data: JSON.stringify({ deletSUBDIVISION: deletSUBDIVISION }),
                                async: true,
                                success: function (response) {
                                    debugger;

                                    if (response.d === 'delete') {
                                        // Alert on successful deletion
                                        alert('Data deleted successfully!');
                                        $("#TABLE_SUBDIVISION").hide();

                                    } else {
                                        alert('Something went wrong. Please try again.');
                                        $("#loaderShow").hide();
                                    }
                                },
                                error: function (xhr, status, error) {
                                    console.error('Error saving data:', error);
                                    alert('An error occurred while deleting data.');
                                }
                            });
                        } else {
                            // If the user cancels, hide the loader
                            $("#loaderShow").hide();
                        }
                    }

                }

            }

            //MOBILE NUMBER
            $("#txtescphone").on("input", function () {
                debugger;

                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the mobile number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txtescphoneerror").hide();

                }
                this.value = phone;


            });

            //e-mail
            $("#txtescemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txtescemailerror").show();
                    $("#txtescemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txtescemailerror").hide();
                }
            });

            //fax number
            $("#txtescfax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txtescfaxerror").show();
                    $("#txtescfaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txtescfaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtescmobile").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txtescmobileerror").show();
                    $("#txtescmobileerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txtescmobileerror").show();
                    $("#txtescmobileerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txtescmobileerror").hide();
            });



            function savemethodESCOMS() {

                alert("NENU ESCOM CLICK MADIDE");
                debugger;
                var escoms = $('#txtescoms').val();
                var escofficer = $('#txtescofficer').val();
                var escmobno = $('#txtescmobile').val();
                var escemail = $('#txtescemail').val();
                var escfax = $('#txtescfax').val();
                var escphno = $('#txtescphone').val();
                var escadd = $('#txtescadress').val();


                if (escoms == "" || escoms == undefined) {
                    $("#txtescomserror").show();
                    return;
                }
                else {
                    $("#txtescomserror").hide();
                }

                return "success";
            };

            $("#btnSaveESCOM").on("click", function () {

                var confirmsave = confirm("Are you Sure You Want To Save This Data");

                if (!confirmsave) {
                    return;
                }

                //alert("heyyyyyy");
                debugger;
                var status = savemethodESCOMS();
                if (status != "success") {
                    return;
                }

                var escoms = $('#txtescoms').val();
                var escofficer = $('#txtescofficer').val();
                var escmobno = $('#txtescmobile').val();
                var escemail = $('#txtescemail').val();
                var escfax = $('#txtescfax').val();
                var escphno = $('#txtescphone').val();
                var escadd = $('#txtescadress').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveESCOM',
                    data: JSON.stringify({
                        escoms: escoms, escofficer: escofficer, escmobno: escmobno,
                        escemail: escemail, escfax: escfax, escphno: escphno, escadd: escadd
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearESCOMS();
                        //ViewESCOM();
                        $("#TABLE_ESCOMS").hide();
                        $("#btnViewESCOM").show();

                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btnUpdateESCOM").on("click", function () {

                var confirmUpDate = confirm("Are you Sure You Want To Update This Data");

                if (!confirmUpDate) {
                    return;
                }

                //alert("annaaaa..");
                debugger;
                var status = savemethodESCOMS();
                if (status != "success") {
                    return;
                }

                var escoms = $('#txtescoms').val();
                var escofficer = $('#txtescofficer').val();
                var escmobno = $('#txtescmobile').val();
                var escemail = $('#txtescemail').val();
                var escfax = $('#txtescfax').val();
                var escphno = $('#txtescphone').val();
                var escadd = $('#txtescadress').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateESCOM',
                    data: JSON.stringify({
                        escoms: escoms, escofficer: escofficer, escmobno: escmobno,
                        escemail: escemail, escfax: escfax, escphno: escphno, escadd: escadd, id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearESCOMS();

                        $("#TABLE_ESCOMS").hide()
                        $("#btnUpdateESCOM").hide()
                        $("#btnSaveESCOM").show()
                        $("#btnViewESCOM").show();

                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });
            })

        });

    </script>

    //ZONES
    <script>
        $(document).ready(function () {

            debugger;

            //function loadEscoms1(escomid) {
            //    debugger;
            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetESCOMS',
            //        contentType: 'application/json; charset=utf-8',
            //        dataType: 'json',
            //        success: function (response) {
            //            let ESCOMS = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlescomszonename");
            //            $dropdown.empty().append('<option value="0">---Select ESCOMS Names---</option>');

            //            // Loop through the ESCOMS and populate the dropdown
            //            ESCOMS.forEach(function (ESCOM) {
            //                let option = $("<option>").val(ESCOM.ID).text(ESCOM.Name);
            //                $dropdown.append(option);
            //            });
            //            $("#ddlescomszonename").val(escomid);
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlescomszonenameerrors").text("Failed to load ESCOMS. Please try again.").show();
            //            console.error("An error occurred while loading ESCOMS: ", error);
            //        }
            //    });
            //}


            //function editFunctionZONES(tr) {
            //    debugger;

            //    $("#btnUpdateZONE").show();
            //    //$("#loaderShow").show();
            //    //const rowData = Array.from(tr.children)
            //    //    .slice(0, -1)
            //    //    .map(td => td.textContent);


            //    // Get DataTable instance
            //    var table = $('#scrollerZONE').DataTable();

            //    // Get the row index
            //    var rowIndex = $(tr).index();

            //    // Retrieve full row data, including hidden columns
            //    var rowData = table.row(rowIndex).data();

            //    // Extract hidden and visible column data
            //    var slno = rowData[1]; // SLNO (hidden)
            //    var escom = rowData[3]; // ESCOM (hidden)

            //    midzone = slno;
            //    $("#txtzonesname").val(rowData[2]);
            //    //loadEscoms1(rowData[3]);
            //    $("#ddlescomszonename").val(escom);
            //    $("#txtfirsmzone").val(rowData[5]);
            //    $("#txtzoneofficer").val(rowData[6]);
            //    $("#txtzonemob").val(rowData[7]);
            //    $("#txtzoneemail").val(rowData[8]);
            //    $("#txtzonefax").val(rowData[9]);
            //    $("#txtzonephone").val(rowData[10]);
            //    $("#txtzoneaddres").val(rowData[11]);

            //    $("#btnSaveZONE").hide();

            //}


            //function deletFunctionZONES(tr) {
            //    debugger;
            //    //const rowData = Array.from(tr.children)
            //    //    .slice(0, -1)
            //    //    .map(td => td.textContent);

            //    // Get DataTable instance
            //    var table = $('#scrollerZONE').DataTable();

            //    // Get the row index
            //    var rowIndex = $(tr).index();

            //    // Retrieve full row data, including hidden columns
            //    var rowData = table.row(rowIndex).data();

            //    // Extract hidden and visible column data
            //    var midzone = rowData[1]; // SLNO (hidden)


            //    Save_Update_Delete_DataZONES(midzone = rowData[1]);
            //}

            //function Save_Update_Delete_DataZONES(deletMidZONE) {
            //    debugger;

            //    $("#loaderShow").show();

            //    if (deletMidZONE) {
            //        // Simple confirmation prompt instead of swal
            //        const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

            //        if (confirmDelete) {
            //            $.ajax({
            //                type: 'POST',
            //                dataType: 'json',
            //                contentType: 'application/json;charset=utf-8',
            //                url: '/AddMasterStationDetails.aspx/DeleteZONE',
            //                data: JSON.stringify({ deletMidZONE: deletMidZONE }),
            //                async: true,
            //                success: function (response) {
            //                    debugger;

            //                    if (response.d === 'delete') {
            //                        // Alert on successful deletion
            //                        alert('Data deleted successfully!');
            //                        //ViewZONES();  // Refresh data after successful deletion
            //                        $("#ZONESTABLE").hide()

            //                    } else {
            //                        alert('Something went wrong. Please try again.');
            //                        $("#loaderShow").hide();
            //                    }
            //                },
            //                error: function (xhr, status, error) {
            //                    console.error('Error deleting data:', error);
            //                    alert('An error occurred while deleting data.');
            //                }
            //            });
            //        } else {
            //            // If the user cancels, hide the loader
            //            $("#loaderShow").hide();
            //        }
            //    }
            //}

            //DropDown  
            function loadEscoms() {
                debugger;
                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetESCOMS',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    success: function (response) {
                        let ESCOMS = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlescomszonename");
                        $dropdown.empty().append('<option value="0">---Select ESCOMS Names---</option>');

                        // Loop through the ESCOMS and populate the dropdown
                        ESCOMS.forEach(function (ESCOM) {
                            let option = $("<option>").val(ESCOM.ID).text(ESCOM.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddlescomszonenameerrors").text("Failed to load ESCOMS. Please try again.").show();
                        console.error("An error occurred while loading ESCOMS: ", error);
                    }
                });
            }
            loadEscoms();


            //phone number
            $("#txtzonemob").on("input", function () {
                debugger;
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txtzonemoberror").hide();

                }
                this.value = phone;
            });

            //e-mail
            $("#txtzoneemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txtzoneemailerror").show();
                    $("#txtzoneemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txtzoneemailerror").hide();

                }
            });


            //fax number
            $("#txtzonefax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txtzonefaxerror").show();
                    $("#txtzonefaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txtzonefaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtzonephone").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txtzonephoneerror").show();
                    $("#txtzonephoneerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txtzonephoneerror").show();
                    $("#txtzonephoneerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txtzonephoneerror").hide();
            });


            function ClearZONES() {
                var zone = $('#txtzonesname').val("");
                var zoneescoms = $('#ddlescomszonename').val("0");
                var zonefirm = $('#txtfirsmzone').val("");
                var zoneofficer = $('#txtzoneofficer').val("");
                var zonemob = $('#txtzonemob').val("");
                var zoneemail = $('#txtzoneemail').val("");
                var zonefax = $('#txtzonefax').val("");
                var zonephone = $('#txtzonephone').val("");
                var zoneaddress = $('#txtzoneaddres').val("");
            }

            function savemethodZONES() {


                alert("NENU yake CLICK MADIDE");
                debugger;
                var zone = $('#txtzonesname').val();
                var zoneescoms = $('#ddlescomszonename').val();
                var zonefirm = $('#txtfirsmzone').val();
                var zoneofficer = $('#txtzoneofficer').val();
                var zonemob = $('#txtzonemob').val();
                var zoneemail = $('#txtzoneemail').val();
                var zonefax = $('#txtzonefax').val();
                var zonephone = $('#txtzonephone').val();
                var zoneaddress = $('#txtzoneaddres').val();



                if (zone == "" || zone == undefined) {
                    $("#txtzonesnameerrors").show();
                    return;
                }
                else {
                    $("#txtzonesnameerrors").hide();
                }


                if (zoneescoms == "" || zoneescoms == undefined || zoneescoms == "0") {
                    $("#ddlescomszonenameerrors").show();
                    return;
                }
                else {
                    $("#ddlescomszonenameerrors").hide();
                }


                debugger;
                return "success";
            }


            $("#btnSaveZONE").on("click", function () {
                alert("heyyyyyy");
                debugger;
                var status = savemethodZONES();
                if (status != "success") {
                    return;
                }

                var zone = $('#txtzonesname').val();
                var zoneescoms = $('#ddlescomszonename').val();
                var zonefirm = $('#txtfirsmzone').val();
                var zoneofficer = $('#txtzoneofficer').val();
                var zonemob = $('#txtzonemob').val();
                var zoneemail = $('#txtzoneemail').val();
                var zonefax = $('#txtzonefax').val();
                var zonephone = $('#txtzonephone').val();
                var zoneaddress = $('#txtzoneaddres').val();


                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveZONE',
                    data: JSON.stringify({
                        zone: zone, zoneescoms: zoneescoms, zonefirm: zonefirm,
                        zoneofficer: zoneofficer, zonemob: zonemob, zoneemail: zoneemail,
                        zonefax: zonefax, zonephone: zonephone, zoneaddress: zoneaddress
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearZONES();
                        $("#TABLE_ZONE").hide()

                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })


            $("#btnUpdateZONE").on("click", function () {
                alert("annaaaa..");
                debugger;
                var status = savemethodZONES();
                if (status != "success") {
                    return;
                }

                var zone = $('#txtzonesname').val();
                var zoneescoms = $('#ddlescomszonename').val();
                var zonefirm = $('#txtfirsmzone').val();
                var zoneofficer = $('#txtzoneofficer').val();
                var zonemob = $('#txtzonemob').val();
                var zoneemail = $('#txtzoneemail').val();
                var zonefax = $('#txtzonefax').val();
                var zonephone = $('#txtzonephone').val();
                var zoneaddress = $('#txtzoneaddres').val();


                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateZONE',
                    data: JSON.stringify({
                        zone: zone, zoneescoms: zoneescoms, zonefirm: zonefirm,
                        zoneofficer: zoneofficer, zonemob: zonemob, zoneemail: zoneemail,
                        zonefax: zonefax, zonephone: zonephone, zoneaddress: zoneaddress, id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearZONES();
                        $("#TABLE_ZONE").hide();
                        $("#btnUpdateZONE").hide();
                        $("#btnSaveZONE").show();
                        $("#btnViewZONE").show();


                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });
            })



        });
    </script>

    //CIRCLE
    <script>
        $(document).ready(function () {
            debugger;

            $("#btnUpdateCIR").hide();

            //$("#btnViewCIR").on("click", function () {
            //    $("#CIRCLETABLE").show()
            //    BindData();


            //    function BindData() {
            //        debugger;
            //        $.ajax({
            //            type: 'POST',
            //            dataType: 'json',
            //            contentType: 'application/json;charset=utf-8',
            //            url: '/AddMasterStationDetails.aspx/BindData',
            //            data: JSON.stringify({}),
            //            async: true,
            //            success: function (response) {
            //                debugger;
            //                addRowsToTable(response.d);
            //            },

            //        });
            //    }

            //    function addRowsToTable(data) {
            //        debugger;
            //        if ($.fn.DataTable.isDataTable('#scrollerCIRCLE')) {
            //            //$('#data-table-scroller').DataTable().destroy();

            //            var table = $('#scrollerCIRCLE').DataTable();
            //            table.clear();
            //            table.destroy();

            //        }
            //        const tbody = document.getElementById('table-body');
            //        tbody.innerHTML = '';

            //        data.forEach(row => {
            //            const tr = document.createElement('tr');

            //            const tdActions = document.createElement('td');

            //            const editButton = document.createElement('button');
            //            editButton.classList.add('btn', 'btn-primary');
            //            editButton.id = 'btnEdit';
            //            editButton.type = 'button';
            //            editButton.style.marginRight = '10px';


            //            const editIcon = document.createElement('i');
            //            editIcon.classList.add('icon-note');
            //            editButton.appendChild(editIcon);

            //            editButton.appendChild(document.createTextNode(' Edit'));

            //            editButton.onclick = () => editFunction(tr);


            //            const deleteButton = document.createElement('button');
            //            deleteButton.classList.add('btn', 'btn-danger');
            //            deleteButton.id = 'btnDelete';
            //            deleteButton.type = 'button';

            //            const deleteIcon = document.createElement('i');
            //            deleteIcon.classList.add('icon-trash');
            //            deleteButton.appendChild(deleteIcon);

            //            deleteButton.appendChild(document.createTextNode(' Delete'));

            //            deleteButton.onclick = () => deletFunction(tr);

            //            tdActions.appendChild(editButton);
            //            tdActions.appendChild(deleteButton);

            //            tr.appendChild(tdActions);

            //            row.forEach((cell, index) => {
            //                const td = document.createElement('td');
            //                td.textContent = cell;

            //                if (index === 0) {
            //                    td.classList.add('sorting_1');
            //                    td.setAttribute('tabindex', '0');
            //                }
            //                tr.appendChild(td);
            //            });
            //            tbody.appendChild(tr);
            //        });



            //        $('#scrollerCIRCLE').DataTable({
            //            paging: true,
            //            ordering: true,
            //            info: true,
            //            responsive: false,
            //            scrollX: true,
            //            scrollY: true,
            //            scrollCollapse: true,
            //            autoWidth: false,
            //            columnDefs: [
            //                {
            //                    width: '100px', targets: 0,
            //                    targets: 3, visible: false, searchable: false,
            //                },
            //                { targets: 1, visible: false, searchable: false }
            //            ],
            //            fixedColumns: {
            //                leftColumns: 1
            //            }
            //        });

            //        $("#loaderShow").hide();

            //    }

            //})


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerCIRCLE').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var mid = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_Data(mid = rowData[1]);
            }

            function Save_Update_Delete_Data(deletMid) {
                debugger;

                $("#loaderShow").show();

                if (deletMid) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteData',
                            data: JSON.stringify({ deletMid: deletMid }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');
                                    //BindData();  // Refresh data after successful deletion
                                    $("#CIRCLETABLE").hide()
                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error deleting data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }



            function editFunction(tr) {
                debugger;

                $("#btnUpdate").show();
                $("#loaderShow").show();

                // Get DataTable instance
                var table = $('#scrollerCIRCLE').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var slno = rowData[1]; // SLNO (hidden)
                var zone = rowData[3]; // ESCOM (hidden)


                mid = rowData[1];
                $("#txtcirclename").val(rowData[2]);
                $("#ddlzone").val(zone);
                $("#txtcircleoff").val(rowData[5]);
                $("#txtcirclemobno").val(rowData[6]);
                $("#txtcirclemail").val(rowData[7]);
                $("#txtcirclefax").val(rowData[8]);
                $("#txtcirclephoneno").val(rowData[9]);
                $("#txtcircleadd").val(rowData[10]);

                $("#btnSave").hide();


            }

            function ClearFields() {
                $("#txtcirclename").val('');
                $("#ddlzone").val('0');
                $("#txtcircleoff").val('');
                $("#txtcirclemobno").val('');
                $("#txtcirclemail").val('');
                $("#txtcirclefax").val('');
                $("#txtcirclephoneno").val('');
                $("#txtcircleadd").val('');
            }

            //DropDown  
            function loadZones() {
                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetZones',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    success: function (response) {
                        let zones = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlzone");
                        $dropdown.empty().append('<option value="0">---Select ZONE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        zones.forEach(function (zone) {
                            let option = $("<option>").val(zone.ID).text(zone.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#zoneError").text("Failed to load zones. Please try again.").show();
                        console.error("An error occurred while loading zones: ", error);
                    }
                });
            }
            loadZones();


            //mobile number
            $("#txtcirclemobno").on("input", function () {
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#circlemobno").hide();

                }
                this.value = phone;

            });

            //e-mail
            $("#txtcirclemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#circleemail").show();
                    $("#circleemail").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#circleemail").hide();

                }
            });

            //fax number
            $("#txtcirclefax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#circlefax").show();
                    $("#circlefax").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#circlefax").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtcirclephoneno").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#circlephno").show();
                    $("#circlephno").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#circlephno").show();
                    $("#circlephno").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#circlephno").hide();
            });


            function savemethodCIRCLE() {


                alert("NENU yake CLICK MADIDE");
                debugger;

                var circle = $('#txtcirclename').val();
                var zone = $('#ddlzone').val();
                var cirofficer = $('#txtcircleoff').val();
                var cirmobno = $('#txtcirclemobno').val();
                var ciremail = $('#txtcirclemail').val();
                var cirfax = $('#txtcirclefax').val();
                var cirphno = $('#txtcirclephoneno').val();
                var ciradd = $('#txtcircleadd').val();



                if (circle == "" || circle == undefined) {
                    $("#circlenameError").show();
                    return;
                }
                else {
                    $("#circlenameError").hide();
                }


                if (zone == "" || zone == undefined || zone == "0") {
                    $("#zoneError").show();
                    return;
                }
                else {
                    $("#zoneError").hide();
                }


                //if (cirofficer == "" || cirofficer == undefined) {
                //    $("#circleofficer").show();
                //    return;
                //}
                //else {
                //    $("#circleofficer").hide();
                //}

                //if (cirmobno === "" || cirmobno === undefined) {
                //    $("#circlemobno").show();
                //    $("#circlemobno").text("Mobile number cannot be empty.");
                //    return;
                //} else if (!/^\d{3}-\d{7}$/.test(cirmobno)) {
                //    $("#circlemobno").show();
                //    $("#circlemobno").text("Please enter a valid number in the format XXX-XXXXXXX.");
                //    return;
                //} else {
                //    $("#circlemobno").hide(); // Hide error if format is correct
                //}


                //if (ciremail == "" || ciremail == undefined) {
                //    $("#circleemail").show();
                //    $("#circleemail").text("please enter the e-mail address.");
                //    return;
                //}
                //else if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(ciremail)) {
                //    $("#circleemail").show();
                //    $("#circleemail").text("please enter the required e-mail address.");
                //    return;
                //}
                //else {
                //    $("#circleemail").hide();
                //}

                //if (cirfax == "" || cirfax == undefined) {
                //    $("#circlefax").show();
                //    $("#circlefax").text("please enter the fax numebr.");
                //    return;
                //}
                //else if (!/^\d{2,4}-\d{6,8}$/.test(cirfax)) {
                //    $("#circlefax").show();
                //    $("#circlefax").text("please enter the validate fax numeber");
                //    return;
                //}
                //else {
                //    $("#circlefax").hide();
                //}


                //if (cirphno == "" || cirphno == undefined) {
                //    $("#circlephno").show();
                //    $("#circlephno").text("please enter the phone number.");
                //    return;
                //}
                //else if (!/^[6-9]\d{9}$/.test(cirphno)) {
                //    $("#circlephno").show();
                //    $("#circlephno").text("please enter the validate phone numeber");
                //    return;
                //}
                //else {
                //    $("#circlephno").hide();
                //}

                //if (ciradd == "" || ciradd == undefined) {
                //    $("#circleadd").show();
                //    $("#circleadd").text("please enter the address.");
                //    return;
                //}
                //else {
                //    $("#circleadd").hide();
                //}
                debugger;
                return "success";
            }
            $("#btnSaveCIR").on("click", function () {
                debugger;
                var status = savemethodCIRCLE();
                if (status != "success") {
                    return;
                }

                var circle = $('#txtcirclename').val();
                //var zoneid = $('#ddlzoneid').val();
                var zone = $('#ddlzone').val();
                var cirofficer = $('#txtcircleoff').val();
                var cirmobno = $('#txtcirclemobno').val();
                var ciremail = $('#txtcirclemail').val();
                var cirfax = $('#txtcirclefax').val();
                var cirphno = $('#txtcirclephoneno').val();
                var ciradd = $('#txtcircleadd').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveCircle',
                    data: JSON.stringify({
                        circle: circle, zone: zone, cirofficer: cirofficer,
                        cirmobno: cirmobno, ciremail: ciremail, cirfax: cirfax, cirphno: cirphno, ciradd: ciradd
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearFields();
                        //BindData();
                        $("#TABLE_CIR").hide()
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btnUpdateCIR").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodCIRCLE();
                if (status != "success") {
                    return;
                }
                debugger;
                var circle = $('#txtcirclename').val();
                var zone = $('#ddlzone ').val();
                //var zone = $('#ddlzone').val();
                var cirofficer = $('#txtcircleoff').val();
                var cirmobno = $('#txtcirclemobno').val();
                var ciremail = $('#txtcirclemail').val();
                var cirfax = $('#txtcirclefax').val();
                var cirphno = $('#txtcirclephoneno').val();
                var ciradd = $('#txtcircleadd').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateCircle',
                    data: JSON.stringify({
                        circle: circle, zone: zone, cirofficer: cirofficer,
                        cirmobno: cirmobno, ciremail: ciremail, cirfax: cirfax, cirphno: cirphno, ciradd: ciradd, id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearFields();

                        $("#TABLE_CIR").hide();
                        $("#btnUpdateCIR").hide();
                        $("#btnSaveCIR").show();
                        $("#btnViewCIR").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });


            });

        });

    </script>

    //DIVISION
    <script>

        $(document).ready(function () {
            debugger;


            $("#btndivisioinUpdate").hide();

            //$("#btndivisioinView").on("click", function () {
            //    $("#DIVISIONTABLE").show();
            //    ViewDIVISIONS();


            //function ViewDIVISIONS() {
            //    debugger;
            //    $.ajax({
            //        type: 'POST',
            //        dataType: 'json',
            //        contentType: 'application/json;charset=utf-8',
            //        url: '/AddMasterStationDetails.aspx/ViewDIVISIONS',
            //        data: JSON.stringify({}),
            //        async: true,
            //        success: function (response) {
            //            debugger;
            //            addRowsToTableDIVISIONS(response.d);
            //        },

            //    });
            //}

            //function addRowsToTableDIVISIONS(data) {
            //    debugger;
            //    if ($.fn.DataTable.isDataTable('#scrollerDIVISION')) {
            //        // $('#data-table-scrollerDIVISION').DataTable().destroy();

            //        var table = $('#scrollerDIVISION').DataTable();
            //        table.clear();
            //        table.destroy();
            //    }
            //    const tbody = document.getElementById('table-bodyDIVISION');
            //    tbody.innerHTML = '';

            //    data.forEach(row => {
            //        const tr = document.createElement('tr');

            //        const tdActions = document.createElement('td');

            //        const editButton = document.createElement('button');
            //        editButton.classList.add('btn', 'btn-primary');
            //        editButton.id = 'btnEdit';
            //        editButton.type = 'button';
            //        editButton.style.marginRight = '10px';


            //        const editIcon = document.createElement('i');
            //        editIcon.classList.add('icon-note');
            //        editButton.appendChild(editIcon);

            //        editButton.appendChild(document.createTextNode(' Edit'));

            //        editButton.onclick = () => editFunction(tr);


            //        const deleteButton = document.createElement('button');
            //        deleteButton.classList.add('btn', 'btn-danger');
            //        deleteButton.id = 'btnDelete';
            //        deleteButton.type = 'button';

            //        const deleteIcon = document.createElement('i');
            //        deleteIcon.classList.add('icon-trash');
            //        deleteButton.appendChild(deleteIcon);

            //        deleteButton.appendChild(document.createTextNode(' Delete'));

            //        deleteButton.onclick = () => deletFunction(tr);

            //        tdActions.appendChild(editButton);
            //        tdActions.appendChild(deleteButton);

            //        tr.appendChild(tdActions);

            //        row.forEach((cell, index) => {
            //            const td = document.createElement('td');
            //            td.textContent = cell;

            //            if (index === 0) {
            //                td.classList.add('sorting_1');
            //                td.setAttribute('tabindex', '0');
            //            }
            //            tr.appendChild(td);
            //        });
            //        tbody.appendChild(tr);
            //    });



            //    $('#scrollerDIVISION').DataTable({
            //        paging: true,
            //        ordering: true,
            //        info: true,
            //        responsive: false,
            //        scrollX: true,
            //        scrollY: true,
            //        scrollCollapse: true,
            //        autoWidth: false,
            //        columnDefs: [
            //            {
            //                width: '100px', targets: 0,
            //                targets: 3, // Index of the ESCOM column
            //                visible: false, // Hide the column
            //                searchable: false // Optional: Exclude from search

            //            },
            //            {
            //                targets: 5, visible: false, searchable: false
            //            }
            //        ],
            //        fixedColumns: {
            //            leftColumns: 1
            //        }
            //    });


            //    $("#loaderShow").hide();

            //}
            //})


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //.slice(0, -1)
                //.map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerDIVISION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var midDIVISION = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_DataDIVISION(midDIVISION = rowData[1]);
            }

            function Save_Update_Delete_DataDIVISION(deletMidDIVISION) {
                debugger;

                $("#loaderShow").show();

                if (deletMidDIVISION) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteDIVISION',
                            data: JSON.stringify({ deletMidDIVISION: deletMidDIVISION }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');
                                    //ViewDIVISIONS();  // Refresh data after successful deletion
                                    $("#DIVISIONTABLE").hide();
                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error deleting data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }


            // while editing data is not binding exactly, so we can directley call this function
            function loadDIVCIRCLES1(cirid) {

                debugger;

                const divisionzone = $('#ddldivisionzone').val();

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetCIRCLE',
                    contentType: 'application/json; charset=utf-8',
                    data: JSON.stringify({ divisionzone: divisionzone }),
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddldivisioncircle");
                        $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                        $("#ddldivisioncircle").val(cirid);
                    },
                    error: function (xhr, status, error) {
                        $("#ddldivisioncircleerror").text("Failed to load zones. Please try again.").show();
                        console.error("An error occurred while loading circles: ", error);
                    }
                });
            }


            function editFunction(tr) {
                debugger;

                $("#btndivisioinUpdate").show();
                $("#loaderShow").show();
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerDIVISION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var slno = rowData[1]; // SLNO (hidden)
                var div = rowData[5]; // CIRCLE (hidden)

                midDIVISION = slno;
                $("#txtdivisionname").val(rowData[2]);
                $("#ddldivisionzone").val(rowData[3]);
                loadDIVCIRCLES1(div);
                debugger;
                // $("#ddldivisioncircle").val(rowData[4]);
                $("#txtdivisionofficer").val(rowData[7]);
                $("#txtdivisionmob").val(rowData[8]);
                $("#txtdivisoinemail").val(rowData[9]);
                $("#txtdivisioinfax").val(rowData[10]);
                $("#txtdivisoinphone").val(rowData[11]);
                $("#txtdivisionaddress").val(rowData[12]);

                $("#btndivisionSave").hide();


            }

            function ClearFieldsDIVISION() {
                $("#txtdivisionname").val('');
                $("#ddldivisionzone").val('0');
                $("#ddldivisioncircle").val('0');
                $("#txtdivisionofficer").val('');
                $("#txtdivisionmob").val('');
                $("#txtdivisoinemail").val('');
                $("#txtdivisioinfax").val('');
                $("#txtdivisoinphone").val('');
                $("#txtdivisionaddress").val('');
            }


            //$("#ddldivisionzone").on("change", function () {

            //    loadDIVCIRCLES();

            //});


            //   ZONES DropDown   
            function loadDIVZones() {
                debugger;
                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetZones',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    success: function (response) {
                        let zones = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddldivisionzone");
                        $dropdown.empty().append('<option value="0">---Select ZONE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        zones.forEach(function (zone) {
                            let option = $("<option>").val(zone.ID).text(zone.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddldivisionzoneerror").text("Failed to load zones. Please try again.").show();
                        console.error("An error occurred while loading zones: ", error);
                    }
                });
            }
            loadDIVZones();



            //   CIRCLES DropDown   
            function loadDIVCIRCLES() {

                debugger;

                //const divisionzone = $('#ddldivisionzone').val();

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetCIRCLE',
                    contentType: 'application/json; charset=utf-8',
                    //data: JSON.stringify({ divisionzone: divisionzone }),
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddldivisioncircle");
                        $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddldivisioncircleerror").text("Failed to load circles. Please try again.").show();
                        console.error("An error occurred while loading circles: ", error);
                    }
                });
            }
            loadDIVCIRCLES();


            //phone number
            $("#txtdivisionmob").on("input", function () {
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txtescphoneerror").hide();

                }
                this.value = phone;
            });

            //e-mail
            $("#txtdivisoinemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txtdivisoinemailerror").show();
                    $("#txtdivisoinemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txtdivisoinemailerror").hide();

                }
            });


            //fax number
            $("#txtdivisioinfax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txtdivisioinfaxerror").show();
                    $("#txtdivisioinfaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txtdivisioinfaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtdivisoinphone").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txtdivisoinphoneerror").show();
                    $("#txtdivisoinphoneerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txtdivisoinphoneerror").show();
                    $("#txtdivisoinphoneerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txtdivisoinphoneerror").hide();
            });


            function savemethodDIVISION() {

                alert("NENU yake CLICK MADIDE");
                debugger;

                var divisionname = $('#txtdivisionname').val();
                var divisionzone = $('#ddldivisionzone').val();
                var divisioncircle = $('#ddldivisioncircle').val();
                var divisionoffice = $('#txtdivisionofficer').val();
                var divisionmob = $('#txtdivisionmob').val();
                var divisionmail = $('#txtdivisoinemail').val();
                var divisionfax = $('#txtdivisioinfax').val();
                var divisionphone = $('#txtdivisoinphone').val();
                var divisionaddr = $('#txtdivisionaddress').val();



                if (divisionname == "" || divisionname == undefined) {
                    $("#txtdivisionnameerror").show();
                    return;
                }
                else {
                    $("#txtdivisionnameerror").hide();
                }


                //if (divisionzone == "" || divisionzone == undefined || divisionzone == "0") {
                //    $("#ddldivisionzoneerror").show();
                //    return;
                //}
                //else {
                //    $("#ddldivisionzoneerror").hide();
                //}

                if (divisioncircle == "" || divisioncircle == undefined || divisioncircle == "0") {
                    $("#ddldivisioncircleerror").show();
                    return;
                }
                else {
                    $("#ddldivisioncircleerror").hide();
                }

                //if (divisionoffice == "" || divisionoffice == undefined) {
                //    $("#txtdivisionofficererror").show();
                //    return;
                //}
                //else {
                //    $("#txtdivisionofficererror").hide();
                //}

                //if (divisionmob === "" || divisionmob === undefined) {
                //    $("#txtdivisionmoberror").show();
                //    $("#txtdivisionmoberror").text("Mobile number cannot be empty.");
                //    return;
                //} else if (!/^\d{3}-\d{7}$/.test(divisionmob)) {
                //    $("#txtdivisionmoberror").show();
                //    $("#txtdivisionmoberror").text("Please enter a valid number in the format XXX-XXXXXXX.");
                //    return;
                //} else {
                //    $("#txtdivisionmoberror").hide(); // Hide error if format is correct
                //}


                //if (divisionmail == "" || divisionmail == undefined) {
                //    $("#txtdivisoinemailerror").show();
                //    $("#txtdivisoinemailerror").text("please enter the e-mail address.");
                //    return;
                //}
                //else if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(divisionmail)) {
                //    $("#txtdivisoinemailerror").show();
                //    $("#txtdivisoinemailerror").text("please enter the required e-mail address.");
                //    return;
                //}
                //else {
                //    $("#txtdivisoinemailerror").hide();
                //}

                //if (divisionfax == "" || divisionfax == undefined) {
                //    $("#txtdivisioinfaxerror").show();
                //    $("#txtdivisioinfaxerror").text("please enter the fax numebr.");
                //    return;
                //}
                //else if (!/^\d{2,4}-\d{6,8}$/.test(divisionfax)) {
                //    $("#txtdivisioinfaxerror").show();
                //    $("#txtdivisioinfaxerror").text("please enter the validate fax numeber");
                //    return;
                //}
                //else {
                //    $("#txtdivisioinfaxerror").hide();
                //}


                //if (divisionphone == "" || divisionphone == undefined) {
                //    $("#txtdivisoinphoneerror").show();
                //    $("#txtdivisoinphoneerror").text("please enter the phone number.");
                //    return;
                //}
                //else if (!/^[6-9]\d{9}$/.test(divisionphone)) {
                //    $("#txtdivisoinphoneerror").show();
                //    $("#txtdivisoinphoneerror").text("please enter the validate phone numeber");
                //    return;
                //}
                //else {
                //    $("#txtdivisoinphoneerror").hide();
                //}


                //if (divisionaddr == "" || divisionaddr == undefined) {
                //    $("#txtdivisionaddresserror").show();
                //    $("#txtdivisionaddresserror").text("please enter the address.");
                //    return;
                //}
                //else {
                //    $("#txtdivisionaddresserror").hide();
                //}

                debugger;
                return "success";
            }
            $("#btndivisionSave").on("click", function () {
                debugger;
                var status = savemethodDIVISION();
                if (status != "success") {
                    return;
                }

                var divisionname = $('#txtdivisionname').val();
                //var divisionzone = $('#ddldivisionzone').val();
                var divisioncircle = $('#ddldivisioncircle').val();
                var divisionoffice = $('#txtdivisionofficer').val();
                var divisionmob = $('#txtdivisionmob').val();
                var divisionmail = $('#txtdivisoinemail').val();
                var divisionfax = $('#txtdivisioinfax').val();
                var divisionphone = $('#txtdivisoinphone').val();
                var divisionaddr = $('#txtdivisionaddress').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveDIVISION',
                    data: JSON.stringify({
                        divisionname: divisionname, divisioncircle: divisioncircle,
                        divisionoffice: divisionoffice, divisionmob: divisionmob, divisionmail: divisionmail,
                        divisionfax: divisionfax, divisionphone: divisionphone, divisionaddr: divisionaddr
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearFieldsDIVISION();
                        //ViewDIVISIONS();
                        $("#TABLE_DIVISION").hide();
                        $("#btndivisioinView").show();

                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btndivisioinUpdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodDIVISION();
                if (status != "success") {
                    return;
                }
                debugger;
                var divisionname = $('#txtdivisionname').val();
                //var divisionzone = $('#ddldivisionzone').val();
                var divisioncircle = $('#ddldivisioncircle').val();
                var divisionoffice = $('#txtdivisionofficer').val();
                var divisionmob = $('#txtdivisionmob').val();
                var divisionmail = $('#txtdivisoinemail').val();
                var divisionfax = $('#txtdivisioinfax').val();
                var divisionphone = $('#txtdivisoinphone').val();
                var divisionaddr = $('#txtdivisionaddress').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateDIVISION',
                    data: JSON.stringify({
                        divisionname: divisionname, divisioncircle: divisioncircle,
                        divisionoffice: divisionoffice, divisionmob: divisionmob, divisionmail: divisionmail,
                        divisionfax: divisionfax, divisionphone: divisionphone, divisionaddr: divisionaddr,
                        id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearFieldsDIVISION();
                        //ViewDIVISIONS();
                        $("#TABLE_DIVISION").hide();
                        $("#btndivisioinUpdate").hide();
                        $("#btndivisionSave").show();
                        $("#btndivisioinView").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });


            });

        });

    </script>

    //TLSS DIVISION
    <script>

        $(document).ready(function () {
            debugger;


            $("#btntlssdivisioinUpdate").hide();

            //$("#btntlssdivisioinView").on("click", function () {
            //    $("#TLSSDIVISIONTABLE").show();
            //    ViewTLSSDIVISIONS();



            //    function ViewTLSSDIVISIONS() {
            //        debugger;
            //        $.ajax({
            //            type: 'POST',
            //            dataType: 'json',
            //            contentType: 'application/json;charset=utf-8',
            //            url: '/AddMasterStationDetails.aspx/ViewTLSSDIVISIONS',
            //            data: JSON.stringify({}),
            //            async: true,
            //            success: function (response) {
            //                debugger;
            //                addRowsToTableTLSSDIVISIONS(response.d);
            //            },

            //        });
            //    }

            //    function addRowsToTableTLSSDIVISIONS(data) {
            //        debugger;
            //        if ($.fn.DataTable.isDataTable('#scrollerTLSSDIVISION')) {
            //            // $('#data-table-scrollerTLSSDIVISION').DataTable().destroy();

            //            var table = $('#scrollerTLSSDIVISION').DataTable();
            //            table.clear();
            //            table.destroy();
            //        }
            //        const tbody = document.getElementById('table-bodyTLSSDIVISION');
            //        tbody.innerHTML = '';

            //        data.forEach(row => {
            //            const tr = document.createElement('tr');

            //            const tdActions = document.createElement('td');

            //            const editButton = document.createElement('button');
            //            editButton.classList.add('btn', 'btn-primary');
            //            editButton.id = 'btnEdit';
            //            editButton.type = 'button';
            //            editButton.style.marginRight = '10px';


            //            const editIcon = document.createElement('i');
            //            editIcon.classList.add('icon-note');
            //            editButton.appendChild(editIcon);

            //            editButton.appendChild(document.createTextNode(' Edit'));

            //            editButton.onclick = () => editFunction(tr);


            //            const deleteButton = document.createElement('button');
            //            deleteButton.classList.add('btn', 'btn-danger');
            //            deleteButton.id = 'btnDelete';
            //            deleteButton.type = 'button';

            //            const deleteIcon = document.createElement('i');
            //            deleteIcon.classList.add('icon-trash');
            //            deleteButton.appendChild(deleteIcon);

            //            deleteButton.appendChild(document.createTextNode(' Delete'));

            //            deleteButton.onclick = () => deletFunction(tr);

            //            tdActions.appendChild(editButton);
            //            tdActions.appendChild(deleteButton);

            //            tr.appendChild(tdActions);

            //            row.forEach((cell, index) => {
            //                const td = document.createElement('td');
            //                td.textContent = cell;

            //                if (index === 0) {
            //                    td.classList.add('sorting_1');
            //                    td.setAttribute('tabindex', '0');
            //                }
            //                tr.appendChild(td);
            //            });
            //            tbody.appendChild(tr);
            //        });



            //        $('#scrollerTLSSDIVISION').DataTable({
            //            paging: true,
            //            ordering: true,
            //            info: true,
            //            responsive: false,
            //            scrollX: true,
            //            scrollY: true,
            //            scrollCollapse: true,
            //            autoWidth: false,
            //            columnDefs: [
            //                { width: '100px', targets: 0 },
            //                { targets: 3, visible: false, searchable: false },
            //                { targets: 5, visible: false, searchable: false },
            //                { targets: 1, visible: false, searchable: false }
            //            ],
            //            fixedColumns: {
            //                leftColumns: 1
            //            }
            //        });


            //        $("#loaderShow").hide();

            //    }
            //})


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerTLSSDIVISION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                var miTLSSdDIVISION = rowData[1];


                Save_Update_Delete_DataDIVISION(miTLSSdDIVISION = rowData[1]);
            }

            function Save_Update_Delete_DataDIVISION(deletTLSSDIVISION) {
                debugger;

                $("#loaderShow").show();

                if (deletTLSSDIVISION) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteTLSSDIVISION',
                            data: JSON.stringify({ deletTLSSDIVISION: deletTLSSDIVISION }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');

                                    $("#TLSSDIVISIONTABLE").hide();

                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }


            //// while editing data is not binding exactly, so we can directley call this function
            //function loadTLSSDIVCIRCLES1(cirid) {

            //    debugger;

            //    const tlssdivisionzone = $('#ddltlssdivisionzone').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetTLSSCIRCLE',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ tlssdivisionzone: tlssdivisionzone }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddltlssdivisioncircle");
            //            $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //            $("#ddltlssdivisioncircle").val(cirid);
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddltlssdivisioncircleerror").text("Failed to load circles. Please try again.").show();
            //            console.error("An error occurred while loading circles: ", error);
            //        }
            //    });
            //}


            function editFunction(tr) {
                debugger;

                $("#btntlssdivisioinUpdate").show();
                $("#loaderShow").show();
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerTLSSDIVISION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                var slno = rowData[1];
                var circ = rowData[5];

                miTLSSdDIVISION = slno;
                $("#txttlssdivisionname").val(rowData[2]);
                $("#ddldivisioncircle").val(rowData[3]);
                $("#txttlsssdivisionofficer").val(rowData[7]);
                $("#txttlssdivisionmob").val(rowData[8]);
                $("#txttlssdivisoinemail").val(rowData[9]);
                $("#txttlssdivisioinfax").val(rowData[10]);
                $("#txttlssdivisoinphone").val(rowData[11]);
                $("#txttlssdivisionaddress").val(rowData[12]);

                $("#btntlssdivisionSave").hide();


            }

            function ClearFieldsTLSSDIVISION() {
                $("#txttlssdivisionname").val('');
                $("#ddltlssdivisionzone").val('0');
                $("#ddltlssdivisioncircle").val('0');
                $("#txttlsssdivisionofficer").val('');
                $("#txttlssdivisionmob").val('');
                $("#txttlssdivisoinemail").val('');
                $("#txttlssdivisioinfax").val('');
                $("#txttlssdivisoinphone").val('');
                $("#txttlssdivisionaddress").val('');
            }


            //$("#ddltlssdivisioncircle").on("change", function () {
            //    debugger;
            //    loadTLSSDIVDIV();

            //});


            //   CIRCLES DropDown   
            function loadTLSSDIVCIRCLES() {
                debugger;

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetTLSSCIRCLE',
                    contentType: 'application/json; charset=utf-8',
                    //data: JSON.stringify({ tlssdivisionzone: tlssdivisionzone }),
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddltlssdivisioncircle");
                        $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddltlssdivisioncircleerror").text("Failed to load circles. Please try again.").show();
                        console.error("An error occurred while loading circles: ", error);
                    }
                });
            }
            loadTLSSDIVCIRCLES();

            //DIVISION DROPDOWN
            //function loadTLSSDIVDIV() {
            //    debugger;
            //    var tlssdivisioncircle = $('#ddltlssdivisioncircle').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetTLSSDIVISION',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ tlssdivisioncircle: tlssdivisioncircle }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddltlssdivisiondiv");
            //            $dropdown.empty().append('<option value="0">---Select DIVISION Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddltlssdivisiondiverror").text("Failed to load circles. Please try again.").show();
            //            console.error("An error occurred while loading circles: ", error);
            //        }
            //    });
            //}
            //loadTLSSDIVDIV();



            //phone number
            $("#txttlssdivisionmob").on("input", function () {
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txttlssdivisionmoberror").hide();

                }
                this.value = phone;
            });

            //e-mail
            $("#txttlssdivisoinemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txttlssdivisoinemailerror").show();
                    $("#txttlssdivisoinemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txttlssdivisoinemailerror").hide();

                }
            });

            //fax number
            $("#txttlssdivisioinfax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txttlssdivisioinfaxerror").show();
                    $("#txttlssdivisioinfaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txttlssdivisioinfaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txttlssdivisoinphone").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txttlssdivisoinphoneerror").show();
                    $("#txttlssdivisoinphoneerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txttlssdivisoinphoneerror").show();
                    $("#txttlssdivisoinphoneerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txttlssdivisoinphoneerror").hide();
            });


            function savemethodTLSSDIVISION() {


                alert("NENU yake CLICK MADIDE");
                debugger;

                var tlssdivisionname = $('#txttlssdivisionname').val();
                var tlssdivisioncircle = $('#ddltlssdivisioncircle').val();
                var tlssdivisionoffice = $('#txttlsssdivisionofficer').val();
                var tlssdivisionmob = $('#txttlssdivisionmob').val();
                var tlssdivisionmail = $('#txttlssdivisoinemail').val();
                var tlssdivisionfax = $('#txttlssdivisioinfax').val();
                var tlssdivisionphone = $('#txttlssdivisoinphone').val();
                var tlssdivisionaddr = $('#txttlssdivisionaddress').val();


                if (tlssdivisionname == "" || tlssdivisionname == undefined) {
                    $("#txttlssdivisionnameerror").show();
                    return;
                }
                else {
                    $("#txttlssdivisionnameerror").hide();
                }


                if (tlssdivisioncircle == "" || tlssdivisioncircle == undefined || tlssdivisioncircle == "0") {
                    $("#ddltlssdivisioncircleerror").show();
                    return;
                }
                else {
                    $("#ddltlssdivisioncircleerror").hide();
                }


                //if (tlssdivisionoffice == "" || tlssdivisionoffice == undefined) {
                //    $("#txttlsssdivisionofficererror").show();
                //    return;
                //}
                //else {
                //    $("#txttlsssdivisionofficererror").hide();
                //}

                //if (tlssdivisionmob === "" || tlssdivisionmob === undefined) {
                //    $("#txttlssdivisionmoberror").show();
                //    $("#txttlssdivisionmoberror").text("Mobile number cannot be empty.");
                //    return;
                //} else if (!/^\d{3}-\d{7}$/.test(tlssdivisionmob)) {
                //    $("#txttlssdivisionmoberror").show();
                //    $("#txttlssdivisionmoberror").text("Please enter a valid number in the format XXX-XXXXXXX.");
                //    return;
                //} else {
                //    $("#txttlssdivisionmoberror").hide(); // Hide error if format is correct
                //}


                //if (tlssdivisionmail == "" || tlssdivisionmail == undefined) {
                //    $("#txttlssdivisoinemailerror").show();
                //    $("#txttlssdivisoinemailerror").text("please enter the e-mail address.");
                //    return;
                //}
                //else if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(tlssdivisionmail)) {
                //    $("#txttlssdivisoinemailerror").show();
                //    $("#txttlssdivisoinemailerror").text("please enter the required e-mail address.");
                //    return;
                //}
                //else {
                //    $("#txttlssdivisoinemailerror").hide();
                //}

                //if (tlssdivisionfax == "" || tlssdivisionfax == undefined) {
                //    $("#txttlssdivisioinfaxerror").show();
                //    $("#txttlssdivisioinfaxerror").text("please enter the fax numebr.");
                //    return;
                //}
                //else if (!/^\d{2,4}-\d{6,8}$/.test(tlssdivisionfax)) {
                //    $("#txttlssdivisioinfaxerror").show();
                //    $("#txttlssdivisioinfaxerror").text("please enter the validate fax numeber");
                //    return;
                //}
                //else {
                //    $("#txttlssdivisioinfaxerror").hide();
                //}


                //if (tlssdivisionphone == "" || tlssdivisionphone == undefined) {
                //    $("#txttlssdivisoinphoneerror").show();
                //    $("#txttlssdivisoinphoneerror").text("please enter the phone number.");
                //    return;
                //}
                //else if (!/^[6-9]\d{9}$/.test(tlssdivisionphone)) {
                //    $("#txttlssdivisoinphoneerror").show();
                //    $("#txttlssdivisoinphoneerror").text("please enter the validate phone numeber");
                //    return;
                //}
                //else {
                //    $("#txttlssdivisoinphoneerror").hide();
                //}


                //if (tlssdivisionaddr == "" || tlssdivisionaddr == undefined) {
                //    $("#txttlssdivisionaddresserror").show();
                //    $("#txttlssdivisionaddresserror").text("please enter the address.");
                //    return;
                //}
                //else {
                //    $("#txttlssdivisionaddresserror").hide();
                //}

                debugger;
                return "success";
            }
            $("#btntlssdivisionSave").on("click", function () {
                debugger;
                var status = savemethodTLSSDIVISION();
                if (status != "success") {
                    return;
                }

                var tlssdivisionname = $('#txttlssdivisionname').val();
                var tlssdivisioncircle = $('#ddltlssdivisioncircle').val();
                var tlssdivisionoffice = $('#txttlsssdivisionofficer').val();
                var tlssdivisionmob = $('#txttlssdivisionmob').val();
                var tlssdivisionmail = $('#txttlssdivisoinemail').val();
                var tlssdivisionfax = $('#txttlssdivisioinfax').val();
                var tlssdivisionphone = $('#txttlssdivisoinphone').val();
                var tlssdivisionaddr = $('#txttlssdivisionaddress').val();

                $.ajax({

                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveTLSSDIVISION',
                    data: JSON.stringify({
                        tlssdivisionname: tlssdivisionname, tlssdivisioncircle: tlssdivisioncircle,
                        tlssdivisionoffice: tlssdivisionoffice, tlssdivisionmob: tlssdivisionmob, tlssdivisionmail: tlssdivisionmail,
                        tlssdivisionfax: tlssdivisionfax, tlssdivisionphone: tlssdivisionphone, tlssdivisionaddr: tlssdivisionaddr
                    }),
                    success: function (response) {
                        debugger;
                        alert(response.d);  // Display success message
                        ClearFieldsTLSSDIVISION();
                        $("#TABLE_TLSSDIVISION").hide();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btntlssdivisioinUpdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodTLSSDIVISION();
                if (status != "success") {
                    return;
                }
                debugger;
                var tlssdivisionname = $('#txttlssdivisionname').val();
                var tlssdivisioncircle = $('#ddltlssdivisioncircle').val();
                var tlssdivisionoffice = $('#txttlsssdivisionofficer').val();
                var tlssdivisionmob = $('#txttlssdivisionmob').val();
                var tlssdivisionmail = $('#txttlssdivisoinemail').val();
                var tlssdivisionfax = $('#txttlssdivisioinfax').val();
                var tlssdivisionphone = $('#txttlssdivisoinphone').val();
                var tlssdivisionaddr = $('#txttlssdivisionaddress').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateTLSSDIVISION',
                    data: JSON.stringify({
                        tlssdivisionname: tlssdivisionname, tlssdivisioncircle: tlssdivisioncircle,
                        tlssdivisionoffice: tlssdivisionoffice, tlssdivisionmob: tlssdivisionmob, tlssdivisionmail: tlssdivisionmail,
                        tlssdivisionfax: tlssdivisionfax, tlssdivisionphone: tlssdivisionphone, tlssdivisionaddr: tlssdivisionaddr,
                        id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearFieldsTLSSDIVISION();
                        $("#TABLE_TLSSDIVISION").hide();
                        $("#btntlssdivisioinUpdate").hide();
                        $("#btntlssdivisionSave").show();
                        $("#btntlssdivisioinView").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });


            });

        });

    </script>


    //MAJOR WORK DIVISION
    <script>

        $(document).ready(function () {
            debugger;


            $("#btnmwdivisioinUpdate").hide();

            //$("#btnmwdivisioinView").on("click", function () {
            //    $("#MWDIVISIONTABLE").show();
            //    ViewMWDIVISIONS();



            //    function ViewMWDIVISIONS() {
            //        debugger;
            //        $.ajax({
            //            type: 'POST',
            //            dataType: 'json',
            //            contentType: 'application/json;charset=utf-8',
            //            url: '/AddMasterStationDetails.aspx/ViewMWDIVISIONS',
            //            data: JSON.stringify({}),
            //            async: true,
            //            success: function (response) {
            //                debugger;
            //                addRowsToTableMWDIVISIONS(response.d);
            //            },

            //        });
            //    }

            //    function addRowsToTableMWDIVISIONS(data) {
            //        debugger;
            //        if ($.fn.DataTable.isDataTable('#scrollerMWDIVISION')) {
            //            // $('#data-table-scrollerMWDIVISION').DataTable().destroy();

            //            var table = $('#scrollerMWDIVISION').DataTable();
            //            table.clear();
            //            table.destroy();
            //        }
            //        const tbody = document.getElementById('table-bodyMWDIVISION');
            //        tbody.innerHTML = '';

            //        data.forEach(row => {
            //            const tr = document.createElement('tr');

            //            const tdActions = document.createElement('td');

            //            const editButton = document.createElement('button');
            //            editButton.classList.add('btn', 'btn-primary');
            //            editButton.id = 'btnEdit';
            //            editButton.type = 'button';
            //            editButton.style.marginRight = '10px';


            //            const editIcon = document.createElement('i');
            //            editIcon.classList.add('icon-note');
            //            editButton.appendChild(editIcon);

            //            editButton.appendChild(document.createTextNode(' Edit'));

            //            editButton.onclick = () => editFunction(tr);


            //            const deleteButton = document.createElement('button');
            //            deleteButton.classList.add('btn', 'btn-danger');
            //            deleteButton.id = 'btnDelete';
            //            deleteButton.type = 'button';

            //            const deleteIcon = document.createElement('i');
            //            deleteIcon.classList.add('icon-trash');
            //            deleteButton.appendChild(deleteIcon);

            //            deleteButton.appendChild(document.createTextNode(' Delete'));

            //            deleteButton.onclick = () => deletFunction(tr);

            //            tdActions.appendChild(editButton);
            //            tdActions.appendChild(deleteButton);

            //            tr.appendChild(tdActions);

            //            row.forEach((cell, index) => {
            //                const td = document.createElement('td');
            //                td.textContent = cell;

            //                if (index === 0) {
            //                    td.classList.add('sorting_1');
            //                    td.setAttribute('tabindex', '0');
            //                }
            //                tr.appendChild(td);
            //            });
            //            tbody.appendChild(tr);
            //        });



            //        $('#scrollerMWDIVISION').DataTable({
            //            paging: true,
            //            ordering: true,
            //            info: true,
            //            responsive: false,
            //            scrollX: true,
            //            scrollY: true,
            //            scrollCollapse: true,
            //            autoWidth: false,
            //            columnDefs: [
            //                { width: '100px', targets: 0 },
            //                { targets: 3, visible: false, searchable: false },
            //                { targets: 5, visible: false, searchable: false }
            //            ],
            //            fixedColumns: {
            //                leftColumns: 1
            //            }
            //        });


            //        $("#loaderShow").hide();

            //    }
            //})


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerMWDIVISION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var miMWdDIVISION = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_DataDIVISION(miMWdDIVISION = rowData[1]);
            }

            function Save_Update_Delete_DataDIVISION(deletMWDIVISION) {
                debugger;

                $("#loaderShow").show();

                if (deletMWDIVISION) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteMWDIVISION',
                            data: JSON.stringify({ deletMWDIVISION: deletMWDIVISION }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');

                                    $("#MWDIVISIONTABLE").hide();

                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }


            // while editing data is not binding exactly, so we can directley call this function
            function loadMWDIVCIRCLES1(cirid) {
                debugger;

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetMWCIRCLE',
                    contentType: 'application/json; charset=utf-8',
                    data: JSON.stringify({ mwdivisionzone: mwdivisionzone }),
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlmwdivisioncircle");
                        $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                        $("#ddlmwdivisioncircle").val(cirid);
                    },
                    error: function (xhr, status, error) {
                        $("#ddlmwdivisioncircleerror").text("Failed to load circles. Please try again.").show();
                        console.error("An error occurred while loading circles: ", error);
                    }
                });
            }


            function editFunction(tr) {
                debugger;

                $("#btnmwdivisioinUpdate").show();
                $("#loaderShow").show();
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerMWDIVISION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var slno = rowData[1]; // SLNO (hidden)
                var cir = rowData[5]; // CIRCLE (hidden)

                miMWdDIVISION = slno;
                $("#txttmwdivisionname").val(rowData[2]);
                $("#ddlmwdivisionzone").val(rowData[3]);
                loadMWDIVCIRCLES1(cir);
                debugger;
                // $("#ddldivisioncircle").val(rowData[4]);
                $("#txtmwdivisionofficer").val(rowData[7]);
                $("#txttmwdivisionmob").val(rowData[8]);
                $("#txtmwdivisoinemail").val(rowData[9]);
                $("#txttmwdivisioinfax").val(rowData[10]);
                $("#txtmwdivisoinphone").val(rowData[11]);
                $("#txttmwdivisionaddress").val(rowData[12]);

                $("#btnmwdivisionSave").hide();


            }

            function ClearFieldsMWDIVISION() {
                $('#txttmwdivisionname').val("");
                $('#ddlmwdivisioncircle').val('0');
                $('#txtmwdivisionofficer').val("");
                $('#txttmwdivisionmob').val("");
                $('#txtmwdivisoinemail').val("");
                $('#txttmwdivisioinfax').val("");
                $('#txtmwdivisoinphone').val("");
                $('#txttmwdivisionaddress').val("");
            }


            //   ZONES DropDown   
            //function loadMWDIVZones() {
            //    debugger;
            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetZones',
            //        contentType: 'application/json; charset=utf-8',
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlmwdivisionzone");
            //            $dropdown.empty().append('<option value="0">---Select ZONE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlmwdivisionzoneerror").text("Failed to load zones. Please try again.").show();
            //            console.error("An error occurred while loading zones: ", error);
            //        }
            //    });
            //}
            //loadMWDIVZones();



            //   CIRCLES DropDown   
            function loadMWDIVCIRCLES() {
                debugger;

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetMWCIRCLE',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlmwdivisioncircle");
                        $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddlmwdivisioncircleerror").text("Failed to load circles. Please try again.").show();
                        console.error("An error occurred while loading circles: ", error);
                    }
                });
            }
            loadMWDIVCIRCLES();


            //phone number
            $("#txttmwdivisionmob").on("input", function () {
                debugger;
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txtmwdivisionmoberror").hide();
                }
                this.value = phone;
            });


            //e-mail
            $("#txtmwdivisoinemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txtmwdivisoinemailerror").show();
                    $("#txtmwdivisoinemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txtmwdivisoinemailerror").hide();

                }
            });


            //fax number
            $("#txttmwdivisioinfax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txtmwdivisioinfaxerror").show();
                    $("#txtmwdivisioinfaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txtmwdivisioinfaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtmwdivisoinphone").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txtmwdivisoinphoneerror").show();
                    $("#txtmwdivisoinphoneerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txtmwdivisoinphoneerror").show();
                    $("#txtmwdivisoinphoneerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txtmwdivisoinphoneerror").hide();
            });


            function savemethodMWDIVISION() {
                alert("NENU yake CLICK MADIDE");
                debugger;

                var mwdivisionname = $('#txttmwdivisionname').val();
                var mwdivisionzone = $('#ddlmwdivisionzone').val();
                var mwdivisioncircle = $('#ddlmwdivisioncircle').val();
                var mwdivisionoffice = $('#txtmwdivisionofficer').val();
                var mwdivisionmob = $('#txttmwdivisionmob').val();
                var mwdivisionmail = $('#txtmwdivisoinemail').val();
                var mwdivisionfax = $('#txttmwdivisioinfax').val();
                var mwdivisionphone = $('#txtmwdivisoinphone').val();
                var mwdivisionaddr = $('#txttmwdivisionaddress').val();


                if (mwdivisionname == "" || mwdivisionname == undefined) {
                    $("#txttmwdivisionnameerror").show();
                    return;
                }
                else {
                    $("#txttmwdivisionnameerror").hide();
                }

                if (mwdivisioncircle == "" || mwdivisioncircle == undefined || mwdivisioncircle == "0") {
                    $("#ddlmwdivisioncircleerror").show();
                    return;
                }
                else {
                    $("#ddlmwdivisioncircleerror").hide();
                }

                //if (mwdivisionoffice == "" || mwdivisionoffice == undefined) {
                //    $("#txtmwdivisionofficererror").show();
                //    return;
                //}
                //else {
                //    $("#txtmwdivisionofficererror").hide();
                //}

                //if (mwdivisionmob === "" || mwdivisionmob === undefined) {
                //    $("#txtmwdivisionmoberror").show();
                //    $("#txtmwdivisionmoberror").text("Mobile number cannot be empty.");
                //    return;
                //} else if (!/^\d{3}-\d{7}$/.test(mwdivisionmob)) {
                //    $("#txtmwdivisionmoberror").show();
                //    $("#txtmwdivisionmoberror").text("Please enter a valid number in the format XXX-XXXXXXX.");
                //    return;
                //} else {
                //    $("#txtmwdivisionmoberror").hide(); // Hide error if format is correct
                //}


                //if (mwdivisionmail == "" || mwdivisionmail == undefined) {
                //    $("#txtmwdivisoinemailerror").show();
                //    $("#txtmwdivisoinemailerror").text("please enter the e-mail address.");
                //    return;
                //}
                //else if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(mwdivisionmail)) {
                //    $("#txtmwdivisoinemailerror").show();
                //    $("#txtmwdivisoinemailerror").text("please enter the required e-mail address.");
                //    return;
                //}
                //else {
                //    $("#txtmwdivisoinemailerror").hide();
                //}

                //if (mwdivisionfax == "" || mwdivisionfax == undefined) {
                //    $("#txtmwdivisioinfaxerror").show();
                //    $("#txtmwdivisioinfaxerror").text("please enter the fax numebr.");
                //    return;
                //}
                //else if (!/^\d{2,4}-\d{6,8}$/.test(mwdivisionfax)) {
                //    $("#txtmwdivisioinfaxerror").show();
                //    $("#txtmwdivisioinfaxerror").text("please enter the validate fax numeber");
                //    return;
                //}
                //else {
                //    $("#txtmwdivisioinfaxerror").hide();
                //}


                //if (mwdivisionphone == "" || mwdivisionphone == undefined) {
                //    $("#txtmwdivisoinphoneerror").show();
                //    $("#txtmwdivisoinphoneerror").text("please enter the phone number.");
                //    return;
                //}
                //else if (!/^[6-9]\d{9}$/.test(mwdivisionphone)) {
                //    $("#txtmwdivisoinphoneerror").show();
                //    $("#txtmwdivisoinphoneerror").text("please enter the validate phone numeber");
                //    return;
                //}
                //else {
                //    $("#txtmwdivisoinphoneerror").hide();
                //}


                //if (mwdivisionaddr == "" || mwdivisionaddr == undefined) {
                //    $("#txtmwdivisionaddresserror").show();
                //    $("#txtmwdivisionaddresserror").text("please enter the address.");
                //    return;
                //}
                //else {
                //    $("#txtmwdivisionaddresserror").hide();
                //}

                debugger;
                return "success";
            }
            $("#btnmwdivisionSave").on("click", function () {
                debugger;
                var status = savemethodMWDIVISION();
                if (status != "success") {
                    return;
                }

                var mwdivisionname = $('#txttmwdivisionname').val();
                var mwdivisioncircle = $('#ddlmwdivisioncircle').val();
                var mwdivisionoffice = $('#txtmwdivisionofficer').val();
                var mwdivisionmob = $('#txttmwdivisionmob').val();
                var mwdivisionmail = $('#txtmwdivisoinemail').val();
                var mwdivisionfax = $('#txttmwdivisioinfax').val();
                var mwdivisionphone = $('#txtmwdivisoinphone').val();
                var mwdivisionaddr = $('#txttmwdivisionaddress').val();

                $.ajax({

                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveMWDIVISION',
                    data: JSON.stringify({
                        mwdivisionname: mwdivisionname, mwdivisioncircle: mwdivisioncircle,
                        mwdivisionoffice: mwdivisionoffice, mwdivisionmob: mwdivisionmob, mwdivisionmail: mwdivisionmail,
                        mwdivisionfax: mwdivisionfax, mwdivisionphone: mwdivisionphone, mwdivisionaddr: mwdivisionaddr
                    }),
                    success: function (response) {
                        debugger;
                        alert(response.d);  // Display success message
                        ClearFieldsMWDIVISION();
                        $("#TABLE_MWDIVISION").hide();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btnmwdivisioinUpdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodMWDIVISION();
                if (status != "success") {
                    return;
                }
                debugger;
                var mwdivisionname = $('#txttmwdivisionname').val();
                var mwdivisioncircle = $('#ddlmwdivisioncircle').val();
                var mwdivisionoffice = $('#txtmwdivisionofficer').val();
                var mwdivisionmob = $('#txttmwdivisionmob').val();
                var mwdivisionmail = $('#txtmwdivisoinemail').val();
                var mwdivisionfax = $('#txttmwdivisioinfax').val();
                var mwdivisionphone = $('#txtmwdivisoinphone').val();
                var mwdivisionaddr = $('#txttmwdivisionaddress').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateMWDIVISION',
                    data: JSON.stringify({
                        mwdivisionname: mwdivisionname, mwdivisioncircle: mwdivisioncircle,
                        mwdivisionoffice: mwdivisionoffice, mwdivisionmob: mwdivisionmob, mwdivisionmail: mwdivisionmail,
                        mwdivisionfax: mwdivisionfax, mwdivisionphone: mwdivisionphone, mwdivisionaddr: mwdivisionaddr,
                        id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearFieldsMWDIVISION();
                        $("#TABLE_MWDIVISION").hide();
                        $("#btnmwdivisioinUpdate").hide();
                        $("#btnmwdivisionSave").show();
                        $("#btnmwdivisioinView").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while deleting data.");
                    }
                });


            });

        });

    </script>


    //SUB DIVISION
    <script>

        $(document).ready(function () {
            debugger;

            $("#btnsubupdate").hide();

            $("#btnsubview").on("click", function () {
                $("#TABLE_SUBDIVISION").show();
                ViewSUBDIVISIONS();

                function ViewSUBDIVISIONS() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewSUBDIVISIONS',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            addRowsToTableSUBDIVISIONS(response.d);
                        },
                    });
                }

                function addRowsToTableSUBDIVISIONS(data) {
                    debugger;
                    if ($.fn.DataTable.isDataTable('#scrollerSUBDIVISION')) {
                        // $('#data-table-scrollerSUBDIVISION').DataTable().destroy();

                        var table = $('#scrollerSUBDIVISION').DataTable();
                        table.clear();
                        table.destroy();
                    }
                    const tbody = document.getElementById('table-bodySUBDIVISION');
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
                        editIcon.classList.add('icon-note');
                        editButton.appendChild(editIcon);

                        editButton.appendChild(document.createTextNode(' Edit'));

                        editButton.onclick = () => editFunction(tr);


                        const deleteButton = document.createElement('button');
                        deleteButton.classList.add('btn', 'btn-danger');
                        deleteButton.id = 'btnDelete';
                        deleteButton.type = 'button';

                        const deleteIcon = document.createElement('i');
                        deleteIcon.classList.add('icon-trash');
                        deleteButton.appendChild(deleteIcon);

                        deleteButton.appendChild(document.createTextNode(' Delete'));

                        deleteButton.onclick = () => deletFunction(tr);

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



                    $('#scrollerSUBDIVISION').DataTable({
                        paging: true,
                        ordering: true,
                        info: true,
                        responsive: false,
                        scrollX: true,
                        scrollY: true,
                        scrollCollapse: true,
                        autoWidth: false,
                        columnDefs: [
                            { width: '100px', targets: 0 },
                            { targets: 1, visible: false, searchable: false },
                            { targets: 3, visible: false, searchable: false },
                            { targets: 5, visible: false, searchable: false },
                            { targets: 7, visible: false, searchable: false }
                        ],
                        fixedColumns: {
                            leftColumns: 1
                        }
                    });


                    $("#loaderShow").hide();

                }
            })


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerSUBDIVISION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var miSUBdDIVISION = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_DataDIVISION(miSUBdDIVISION = rowData[1]);
            }

            function Save_Update_Delete_DataDIVISION(deletSUBDIVISION) {
                debugger;

                $("#loaderShow").show();

                if (deletSUBDIVISION) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteSUBDIVISION',
                            data: JSON.stringify({ deletSUBDIVISION: deletSUBDIVISION }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');

                                    $("#SUBDIVISIONTABLE").hide();

                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }


            // while editing data is not binding exactly, so we can directley call this function
            function loadMWDIVCIRCLES1(cirid, divid) {

                debugger;
                const subzone = $('#ddlsubzone').val();

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetSUBDIVCIRCLE',
                    contentType: 'application/json; charset=utf-8',
                    data: JSON.stringify({ subzone: subzone }),
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlsubcircle");
                        $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                        $("#ddlsubcircle").val(cirid);
                        loadSUBDIVISION1(divid);
                    },
                    error: function (xhr, status, error) {
                        $("#ddlsubcircleerror").text("Failed to load circles. Please try again.").show();
                        console.error("An error occurred while loading circles: ", error);
                    }
                });
            }

            function loadSUBDIVISION1(divid) {
                debugger;
                const subcircle = $('#ddlsubcircle').val();


                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetSUBDIVSIONE',
                    contentType: 'application/json; charset=utf-8',
                    data: JSON.stringify({ subcircle: subcircle }),
                    dataType: 'json',

                    success: function (response) {
                        let divisions = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlsubdivision");
                        $dropdown.empty().append('<option value="0">---Select DIVISIONS Names---</option>');

                        // Loop through the zones and populate the dropdown
                        divisions.forEach(function (division) {
                            let option = $("<option>").val(division.ID).text(division.Name);
                            $dropdown.append(option);
                        });

                        $("#ddlsubdivision").val(divid);
                    },
                    error: function (xhr, status, error) {
                        $("#ddlsubdivisionerror").text("Failed to load divisions. Please try again.").show();
                        console.error("An error occurred while loading divisions: ", error);
                    }
                });
            }


            function editFunction(tr) {
                debugger;

                $("#btnsubupdate").show();
                $("#loaderShow").show();
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerSUBDIVISION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var slno = rowData[1]; // SLNO (hidden)
                var cir = rowData[5]; // ESCOM (hidden)
                var div = rowData[7]; // ESCOM (hidden)

                miSUBdDIVISION = slno;
                $("#txtsubdiv").val(rowData[2]);
                $("#ddlsubzone").val(rowData[3]);
                loadMWDIVCIRCLES1(cir, div);
                debugger;
                $("#txtsubofficer").val(rowData[9]);
                $("#txtsubmobno").val(rowData[10]);
                $("#txtsubemail").val(rowData[11]);
                $("#txtsubfax").val(rowData[12]);
                $("#txtsubphone").val(rowData[13]);
                $("#txtsubaddress").val(rowData[14]);

                $("#btnsubsave").hide();


            }

            function ClearSUBDIVISION() {
                $('#txtsubdiv').val("");
                $('#ddlsubzone').val("0");
                $('#ddlsubcircle').val("0");
                $('#ddlsubdivision').val("0");
                $('#txtsubofficer').val("");
                $('#txtsubmobno').val("");
                $('#txtsubemail').val("");
                $('#txtsubfax').val("");
                $('#txtsubphone').val("");
                $('#txtsubaddress').val("");
            }



            ////   ZONES DropDown   
            //function loadSUBDIVZones() {
            //    debugger;
            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetZones',
            //        contentType: 'application/json; charset=utf-8',
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlsubzone");
            //            $dropdown.empty().append('<option value="0">---Select ZONE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlsubzoneerror").text("Failed to load zones. Please try again.").show();
            //            console.error("An error occurred while loading zones: ", error);
            //        }
            //    });
            //}
            //loadSUBDIVZones();



            //   CIRCLES DropDown   
            //function loadSUBDIVCIRCLES() {
            //    debugger;
            //    const subzone = $('#ddlsubzone').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetSUBDIVCIRCLE',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ subzone: subzone }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlsubcircle");
            //            $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlsubcircleerror").text("Failed to load circles. Please try again.").show();
            //            console.error("An error occurred while loading circles: ", error);
            //        }
            //    });
            //}
            //loadSUBDIVCIRCLES();


            //   DIVISIONS DropDown   
            function loadSUBDIVISION() {
                debugger;

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetSUBDIVSIONE',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlsubdivision");
                        $dropdown.empty().append('<option value="0">---SELECT DIVISIONS NAMES---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddlsubdivisionerror").text("Failed to load divisions. Please try again.").show();
                        console.error("An error occurred while loading divisions: ", error);
                    }
                });
            }
            loadSUBDIVISION();


            //phone number
            $("#txtsubmobno").on("input", function () {
                debugger;
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txtsubmobnoerror").hide();
                }
                this.value = phone;
            });

            //e-mail
            $("#txtsubemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txtsubemailerror").show();
                    $("#txtsubemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txtsubemailerror").hide();

                }
            });


            //fax number
            $("#txtsubfax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txtsubfaxerror").show();
                    $("#txtsubfaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txtsubfaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtsubphone").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txtsubphoneerror").show();
                    $("#txtsubphoneerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txtsubphoneerror").show();
                    $("#txtsubphoneerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txtsubphoneerror").hide();
            });



            function savemethodSUBDIVISION() {


                alert("NENU yake CLICK MADIDE");
                debugger;

                var subname = $('#txtsubdiv').val();
                var subzone = $('#ddlsubzone').val();
                var subcircle = $('#ddlsubcircle').val();
                var subdivsion = $('#ddlsubdivision').val();
                var subofficer = $('#txtsubofficer').val();
                var submobile = $('#txtsubmobno').val();
                var subemail = $('#txtsubemail').val();
                var subfax = $('#txtsubfax').val();
                var subphone = $('#txtsubphone').val();
                var subaddress = $('#txtsubaddress').val();


                if (subname == "" || subname == undefined) {
                    $("#txtsubdiverror").show();
                    return;
                }
                else {
                    $("#txtsubdiverror").hide();
                }


                //if (subzone == "" || subzone == undefined || subzone == "0") {
                //    $("#ddlsubzoneerror").show();
                //    return;
                //}
                //else {
                //    $("#ddlsubzoneerror").hide();
                //}

                //if (subcircle == "" || subcircle == undefined || subcircle == "0") {
                //    $("#ddlsubcircleerror").show();
                //    return;
                //}
                //else {
                //    $("#ddlsubcircleerror").hide();
                //}

                if (subdivsion == "" || subdivsion == undefined || subdivsion == "0") {
                    $("#ddlsubdivisionerror").show();
                    return;
                }
                else {
                    $("#ddlsubdivisionerror").hide();
                }

                //if (subofficer == "" || subofficer == undefined) {
                //    $("#txtsubofficererror").show();
                //    return;
                //}
                //else {
                //    $("#txtsubofficererror").hide();
                //}

                //if (submobile === "" || submobile === undefined) {
                //    $("#txtsubmobnoerror").show();
                //    $("#txtsubmobnoerror").text("Mobile number cannot be empty.");
                //    return;
                //} else if (!/^\d{3}-\d{7}$/.test(submobile)) {
                //    $("#txtsubmobnoerror").show();
                //    $("#txtsubmobnoerror").text("Please enter a valid number in the format XXX-XXXXXXX.");
                //    return;
                //} else {
                //    $("#txtsubmobnoerror").hide(); // Hide error if format is correct
                //}


                //if (subemail == "" || subemail == undefined) {
                //    $("#txtsubemailerror").show();
                //    $("#txtsubemailerror").text("please enter the e-mail address.");
                //    return;
                //}
                //else if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(subemail)) {
                //    $("#txtsubemailerror").show();
                //    $("#txtsubemailerror").text("please enter the required e-mail address.");
                //    return;
                //}
                //else {
                //    $("#txtsubemailerror").hide();
                //}

                //if (subfax == "" || subfax == undefined) {
                //    $("#txtsubfaxerror").show();
                //    $("#txtsubfaxerror").text("please enter the fax numebr.");
                //    return;
                //}
                //else if (!/^\d{2,4}-\d{6,8}$/.test(subfax)) {
                //    $("#txtsubfaxerror").show();
                //    $("#txtsubfaxerror").text("please enter the validate fax numeber");
                //    return;
                //}
                //else {
                //    $("#txtsubfaxerror").hide();
                //}


                //if (subphone == "" || subphone == undefined) {
                //    $("#txtsubphoneerror").show();
                //    $("#txtsubphoneerror").text("please enter the phone number.");
                //    return;
                //}
                //else if (!/^[6-9]\d{9}$/.test(subphone)) {
                //    $("#txtsubphoneerror").show();
                //    $("#txtsubphoneerror").text("please enter the validate phone numeber");
                //    return;
                //}
                //else {
                //    $("#txtsubphoneerror").hide();
                //}


                //if (subaddress == "" || subaddress == undefined) {
                //    $("#txtsubaddresserror").show();
                //    $("#txtsubaddresserror").text("please enter the address.");
                //    return;
                //}
                //else {
                //    $("#txtsubaddresserror").hide();
                //}

                debugger;
                return "success";
            }
            $("#btnsubsave").on("click", function () {
                debugger;
                var status = savemethodSUBDIVISION();
                if (status != "success") {
                    return;
                }

                var subname = $('#txtsubdiv').val();
                var subdivsion = $('#ddlsubdivision').val();
                var subofficer = $('#txtsubofficer').val();
                var submobile = $('#txtsubmobno').val();
                var subemail = $('#txtsubemail').val();
                var subfax = $('#txtsubfax').val();
                var subphone = $('#txtsubphone').val();
                var subaddress = $('#txtsubaddress').val();

                $.ajax({

                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveSUBDIVISION',
                    data: JSON.stringify({
                        subname: subname,
                        subdivsion: subdivsion, subofficer: subofficer, submobile: submobile,
                        subemail: subemail, subfax: subfax, subphone: subphone, subaddress: subaddress
                    }),
                    success: function (response) {
                        debugger;
                        alert(response.d);  // Display success message
                        ClearSUBDIVISION();
                        $("#TABLE_SUBDIVISION").hide();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btnsubupdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodSUBDIVISION();
                if (status != "success") {
                    return;
                }
                debugger;
                var subname = $('#txtsubdiv').val();
                var subdivsion = $('#ddlsubdivision').val();
                var subofficer = $('#txtsubofficer').val();
                var submobile = $('#txtsubmobno').val();
                var subemail = $('#txtsubemail').val();
                var subfax = $('#txtsubfax').val();
                var subphone = $('#txtsubphone').val();
                var subaddress = $('#txtsubaddress').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateSUBDIVISION',
                    data: JSON.stringify({
                        subname: subname,
                        subdivsion: subdivsion, subofficer: subofficer, submobile: submobile,
                        subemail: subemail, subfax: subfax, subphone: subphone, subaddress: subaddress,
                        id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearSUBDIVISION();
                        $("#TABLE_SUBDIVISION").hide();
                        $("#btnsubupdate").hide();
                        $("#btnsubsave").show();
                        $("#btnsubview").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });


            });

        });

    </script>


    //DISTRICT
    <script>

        $(document).ready(function () {
            debugger;


            $("#btndistupdate").hide();

            //$("#btndistview").on("click", function () {
            //    $("#DISTRICT_TABLE").show();
            //    ViewDISTRICT();



            //    function ViewDISTRICT() {
            //        debugger;
            //        $.ajax({
            //            type: 'POST',
            //            dataType: 'json',
            //            contentType: 'application/json;charset=utf-8',
            //            url: '/AddMasterStationDetails.aspx/ViewDISTRICT',
            //            data: JSON.stringify({}),
            //            async: true,
            //            success: function (response) {
            //                debugger;
            //                addRowsToTableDISTRICT(response.d);
            //            },

            //        });
            //    }

            //function addRowsToTableDISTRICT(data) {
            //    debugger;
            //    if ($.fn.DataTable.isDataTable('#scrollerDISTRICT')) {
            //        // $('#data-table-scrollerDISTRICT').DataTable().destroy();

            //        var table = $('#scrollerDISTRICT').DataTable();
            //        table.clear();
            //        table.destroy();
            //    }
            //    const tbody = document.getElementById('table-bodyDISTRICT');
            //    tbody.innerHTML = '';

            //    data.forEach(row => {
            //        const tr = document.createElement('tr');

            //        const tdActions = document.createElement('td');

            //        const editButton = document.createElement('button');
            //        editButton.classList.add('btn', 'btn-primary');
            //        editButton.id = 'btnEdit';
            //        editButton.type = 'button';
            //        editButton.style.marginRight = '10px';


            //        const editIcon = document.createElement('i');
            //        editIcon.classList.add('icon-note');
            //        editButton.appendChild(editIcon);

            //        editButton.appendChild(document.createTextNode(' Edit'));

            //        editButton.onclick = () => editFunction(tr);


            //        const deleteButton = document.createElement('button');
            //        deleteButton.classList.add('btn', 'btn-danger');
            //        deleteButton.id = 'btnDelete';
            //        deleteButton.type = 'button';

            //        const deleteIcon = document.createElement('i');
            //        deleteIcon.classList.add('icon-trash');
            //        deleteButton.appendChild(deleteIcon);

            //        deleteButton.appendChild(document.createTextNode(' Delete'));

            //        deleteButton.onclick = () => deletFunction(tr);

            //        tdActions.appendChild(editButton);
            //        tdActions.appendChild(deleteButton);

            //        tr.appendChild(tdActions);

            //        row.forEach((cell, index) => {
            //            const td = document.createElement('td');
            //            td.textContent = cell;

            //            if (index === 0) {
            //                td.classList.add('sorting_1');
            //                td.setAttribute('tabindex', '0');
            //            }
            //            tr.appendChild(td);
            //        });
            //        tbody.appendChild(tr);
            //    });



            //    $('#scrollerDISTRICT').DataTable({
            //        paging: true,
            //        ordering: true,
            //        info: true,
            //        responsive: false,
            //        scrollX: true,
            //        scrollY: true,
            //        scrollCollapse: true,
            //        autoWidth: false,
            //        columnDefs: [
            //            { width: '100px', targets: 0 },
            //            { targets: 1, visible: false, searchable: false },
            //            { targets: 3, visible: false, searchable: false },
            //            { targets: 5, visible: false, searchable: false },
            //            { targets: 7, visible: false, searchable: false }
            //        ],
            //        fixedColumns: {
            //            leftColumns: 1
            //        }
            //    });


            //    $("#loaderShow").hide();

            //}
            //})


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $("#scrollerDISTRICT").DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                //Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var miDISTRICT = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_DataDIVISION(miDISTRICT = rowData[1]);
            }

            function Save_Update_Delete_DataDIVISION(deletDISTRICT) {
                debugger;

                $("#loaderShow").show();

                if (deletDISTRICT) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteDISTRICT',
                            data: JSON.stringify({ deletDISTRICT: deletDISTRICT }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');

                                    $("#DISTRICT_TABLE").hide();

                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error saving data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }


            // while editing data is not binding exactly, so we can directley call this function
            function loadDISTRICTCIRCLES1(cirid, divid) {

                debugger;
                const distzone = $('#ddldistzone').val();

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetDISTRICTCIRCLE',
                    contentType: 'application/json; charset=utf-8',
                    data: JSON.stringify({ distzone: distzone }),
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddldistcirc");
                        $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                        $("#ddldistcirc").val(cirid);
                        loadDISTRICTDIVISION1(divid);
                    },
                    error: function (xhr, status, error) {
                        $("#ddldistcircerror").text("Failed to load circles. Please try again.").show();
                        console.error("An error occurred while loading circles: ", error);
                    }
                });
            }

            function loadDISTRICTDIVISION1(divid) {
                debugger;
                const distcirc = $('#ddldistcirc').val();

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetDISTDIVSIONE',
                    contentType: 'application/json; charset=utf-8',
                    data: JSON.stringify({ distcirc: distcirc }),
                    dataType: 'json',

                    success: function (response) {
                        let divisions = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddldistdivi");
                        $dropdown.empty().append('<option value="0">---Select DIVISIONS Names---</option>');

                        // Loop through the zones and populate the dropdown
                        divisions.forEach(function (division) {
                            let option = $("<option>").val(division.ID).text(division.Name);
                            $dropdown.append(option);
                        });

                        $("#ddldistdivi").val(divid);
                    },
                    error: function (xhr, status, error) {
                        $("#ddldistdivierror").text("Failed to load divisions. Please try again.").show();
                        console.error("An error occurred while loading divisions: ", error);
                    }
                });
            }


            function editFunction(tr) {
                debugger;

                $("#btndistupdate").show();
                $("#loaderShow").show();
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $("#scrollerDISTRICT").DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                //Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var slno = rowData[1]; // SLNO (hidden)
                var zone = rowData[3]; // ZONE (hidden)
                var cir = rowData[5]; // CIRCLE (hidden)
                var div = rowData[7]; // DIVISION (hidden)

                miDISTRICT = slno;
                $("#txtdistname").val(rowData[2]);
                $("#ddldistzone").val(rowData[3]);
                loadDISTRICTCIRCLES1(cir, div);
                debugger;
                $("#txtdistoffi").val(rowData[9]);
                $("#txtdistmob").val(rowData[10]);
                $("#txtdistemail").val(rowData[11]);
                $("#txtdistfax").val(rowData[12]);
                $("#txtdistphone").val(rowData[13]);
                $("#txtdistaddre").val(rowData[14]);

                $("#btndistsave").hide();


            }

            function ClearDISTRICT() {
                $('#txtdistname').val("");
                $('#ddldistzone').val("0");
                $('#ddldistcirc').val("0");
                $('#ddldistdivi').val("0");
                $('#txtdistoffi').val("");
                $('#txtdistmob').val("");
                $('#txtdistemail').val("");
                $('#txtdistfax').val("");
                $('#txtdistphone').val("");
                $('#txtdistaddre').val("");
            }


            $("#ddldistzone").on("change", function () {

                loadDISTRICTCIRCLES();

            });

            $("#ddldistcirc").on("change", function () {
                loadDISTRICTDIVISION();
            });


            //   ZONES DropDown   
            function loadDISTRICTZones() {
                debugger;
                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetZones',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    success: function (response) {
                        let zones = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddldistzone");
                        $dropdown.empty().append('<option value="0">---Select ZONE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        zones.forEach(function (zone) {
                            let option = $("<option>").val(zone.ID).text(zone.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddldistzoneerror").text("Failed to load zones. Please try again.").show();
                        console.error("An error occurred while loading zones: ", error);
                    }
                });
            }
            loadDISTRICTZones();



            //   CIRCLES DropDown   
            function loadDISTRICTCIRCLES() {
                debugger;
                const distzone = $('#ddldistzone').val();


                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetDISTRICTCIRCLE',
                    contentType: 'application/json; charset=utf-8',
                    data: JSON.stringify({ distzone: distzone }),
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddldistcirc");
                        $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddldistcircerror").text("Failed to load circles. Please try again.").show();
                        console.error("An error occurred while loading circles: ", error);
                    }
                });
            }
            loadDISTRICTCIRCLES();


            //   DIVISIONS DropDown   
            function loadDISTRICTDIVISION() {
                debugger;
                const distcirc = $('#ddldistcirc').val();


                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetDISTDIVSIONE',
                    contentType: 'application/json; charset=utf-8',
                    data: JSON.stringify({ distcirc: distcirc }),
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddldistdivi");
                        $dropdown.empty().append('<option value="0">---Select DIVISIONS Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddldistdivierror").text("Failed to load divisions. Please try again.").show();
                        console.error("An error occurred while loading divisions: ", error);
                    }
                });
            }
            loadDISTRICTDIVISION();


            //mobile number
            $("#txtdistmob").on("input", function () {
                debugger;
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txtdistmoberror").hide();
                }
                this.value = phone;
            });

            //e-mail
            $("#txtdistemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txtdistemailerror").show();
                    $("#txtdistemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txtdistemailerror").hide();

                }
            });


            //fax number
            $("#txtdistfax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txtdistfaxerror").show();
                    $("#txtdistfaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txtdistfaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtdistphone").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txtdistphoneerror").show();
                    $("#txtdistphoneerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txtdistphoneerror").show();
                    $("#txtdistphoneerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txtdistphoneerror").hide();
            });


            function savemethodDISTRICT() {

                alert("NENU yake CLICK MADIDE");
                debugger;

                var distname = $('#txtdistname').val();
                var distzone = $('#ddldistzone').val();
                var distcirc = $('#ddldistcirc').val();
                var distdivsion = $('#ddldistdivi').val();
                var distofficer = $('#txtdistoffi').val();
                var distmobile = $('#txtdistmob').val();
                var distemail = $('#txtdistemail').val();
                var distfax = $('#txtdistfax').val();
                var distphone = $('#txtdistphone').val();
                var distaddress = $('#txtdistaddre').val();

                if (distname == "" || distname == undefined) {
                    $("#txtdistnameerror").show();
                    return;
                }
                else {
                    $("#txtdistnameerror").hide();
                }

                if (distzone == "" || distzone == undefined || distzone == "0") {
                    $("#ddldistzoneerror").show();
                    return;
                }
                else {
                    $("#ddldistzoneerror").hide();
                }

                //if (distcirc == "" || distcirc == undefined || distcirc == "0") {
                //    $("#ddldistcircerror").show();
                //    return;
                //}
                //else {
                //    $("#ddldistcircerror").hide();
                //}

                //if (distdivsion == "" || distdivsion == undefined || distdivsion == "0") {
                //    $("#ddldistdivierror").show();
                //    return;
                //}
                //else {
                //    $("#ddldistdivierror").hide();
                //}

                //if (distofficer == "" || distofficer == undefined) {
                //    $("#txtdistoffierror").show();
                //    return;
                //}
                //else {
                //    $("#txtdistoffierror").hide();
                //}

                //if (distmobile === "" || distmobile === undefined) {
                //    $("#txtdistmoberror").show();
                //    $("#txtdistmoberror").text("Mobile number cannot be empty.");
                //    return;
                //} else if (!/^\d{3}-\d{7}$/.test(distmobile)) {
                //    $("#txtdistmoberror").show();
                //    $("#txtdistmoberror").text("Please enter a valid number in the format XXX-XXXXXXX.");
                //    return;
                //} else {
                //    $("#txtdistmoberror").hide(); // Hide error if format is correct
                //}


                //if (distemail == "" || distemail == undefined) {
                //    $("#txtdistemailerror").show();
                //    $("#txtdistemailerror").text("please enter the e-mail address.");
                //    return;
                //}
                //else if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(distemail)) {
                //    $("#txtdistemailerror").show();
                //    $("#txtdistemailerror").text("please enter the required e-mail address.");
                //    return;
                //}
                //else {
                //    $("#txtdistemailerror").hide();
                //}

                //if (distfax == "" || distfax == undefined) {
                //    $("#txtdistfaxerror").show();
                //    $("#txtdistfaxerror").text("please enter the fax numebr.");
                //    return;
                //}
                //else if (!/^\d{2,4}-\d{6,8}$/.test(distfax)) {
                //    $("#txtdistfaxerror").show();
                //    $("#txtdistfaxerror").text("please enter the validate fax numeber");
                //    return;
                //}
                //else {
                //    $("#txtdistfaxerror").hide();
                //}


                //if (distphone == "" || distphone == undefined) {
                //    $("#txtdistphoneerror").show();
                //    $("#txtdistphoneerror").text("please enter the phone number.");
                //    return;
                //}
                //else if (!/^[6-9]\d{9}$/.test(distphone)) {
                //    $("#txtdistphoneerror").show();
                //    $("#txtdistphoneerror").text("please enter the validate phone numeber");
                //    return;
                //}
                //else {
                //    $("#txtdistphoneerror").hide();
                //}


                //if (distaddress == "" || distaddress == undefined) {
                //    $("#txtdistaddreerror").show();
                //    $("#txtdistaddreerror").text("please enter the address.");
                //    return;
                //}
                //else {
                //    $("#txtdistaddreerror").hide();
                //}

                debugger;
                return "success";
            }
            $("#btndistsave").on("click", function () {
                debugger;
                var status = savemethodDISTRICT();
                if (status != "success") {
                    return;
                }

                var distname = $('#txtdistname').val();
                var distzone = $('#ddldistzone').val();
                var distcirc = $('#ddldistcirc').val();
                var distdivsion = $('#ddldistdivi').val();
                var distofficer = $('#txtdistoffi').val();
                var distmobile = $('#txtdistmob').val();
                var distemail = $('#txtdistemail').val();
                var distfax = $('#txtdistfax').val();
                var distphone = $('#txtdistphone').val();
                var distaddress = $('#txtdistaddre').val();

                $.ajax({

                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveDISTRICT',
                    data: JSON.stringify({
                        distname: distname, distzone: distzone, distofficer: distofficer, distmobile: distmobile,
                        distemail: distemail, distfax: distfax, distphone: distphone, distaddress: distaddress
                    }),
                    success: function (response) {
                        debugger;


                        alert(response.d);  // Display success message
                        ClearDISTRICT();
                        //ViewTLSSDIVISIONS();
                        $("#TABLE_DISTRICT").hide();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btndistupdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodDISTRICT();
                if (status != "success") {
                    return;
                }
                var distname = $('#txtdistname').val();
                var distzone = $('#ddldistzone').val();
                var distcirc = $('#ddldistcirc').val();
                var distdivsion = $('#ddldistdivi').val();
                var distofficer = $('#txtdistoffi').val();
                var distmobile = $('#txtdistmob').val();
                var distemail = $('#txtdistemail').val();
                var distfax = $('#txtdistfax').val();
                var distphone = $('#txtdistphone').val();
                var distaddress = $('#txtdistaddre').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateDISTRICT',
                    data: JSON.stringify({
                        distname: distname, distzone: distzone, distofficer: distofficer, distmobile: distmobile,
                        distemail: distemail, distfax: distfax, distphone: distphone, distaddress: distaddress,
                        id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearDISTRICT();
                        $("#TABLE_DISTRICT").hide();
                        $("#btndistupdate").hide();
                        $("#btndistsave").show();
                        $("#btndistview").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });


            });

        });

    </script>


    //TALUK
    <script>

        $(document).ready(function () {
            debugger;

            $("#btntalukpdate").hide();

            //$("#btntalukview").on("click", function () {
            //    $("#TALUK_TABLE").show();
            //    ViewTALUK();



            //    function ViewTALUK() {
            //        debugger;
            //        $.ajax({
            //            type: 'POST',
            //            dataType: 'json',
            //            contentType: 'application/json;charset=utf-8',
            //            url: '/AddMasterStationDetails.aspx/ViewTALUK',
            //            data: JSON.stringify({}),
            //            async: true,
            //            success: function (response) {
            //                debugger;
            //                addRowsToTableTALUK(response.d);
            //            },

            //        });
            //    }

            //    function addRowsToTableTALUK(data) {
            //        debugger;
            //        if ($.fn.DataTable.isDataTable('#scrollerTALUK')) {
            //            // $('#data-table-scrollerTALUK').DataTable().destroy();

            //            var table = $('#scrollerTALUK').DataTable();
            //            table.clear();
            //            table.destroy();
            //        }
            //        const tbody = document.getElementById('table-bodyTALUK');
            //        tbody.innerHTML = '';

            //        data.forEach(row => {
            //            const tr = document.createElement('tr');

            //            const tdActions = document.createElement('td');

            //            const editButton = document.createElement('button');
            //            editButton.classList.add('btn', 'btn-primary');
            //            editButton.id = 'btnEdit';
            //            editButton.type = 'button';
            //            editButton.style.marginRight = '10px';


            //            const editIcon = document.createElement('i');
            //            editIcon.classList.add('icon-note');
            //            editButton.appendChild(editIcon);

            //            editButton.appendChild(document.createTextNode(' Edit'));

            //            editButton.onclick = () => editFunction(tr);


            //            const deleteButton = document.createElement('button');
            //            deleteButton.classList.add('btn', 'btn-danger');
            //            deleteButton.id = 'btnDelete';
            //            deleteButton.type = 'button';

            //            const deleteIcon = document.createElement('i');
            //            deleteIcon.classList.add('icon-trash');
            //            deleteButton.appendChild(deleteIcon);

            //            deleteButton.appendChild(document.createTextNode(' Delete'));

            //            deleteButton.onclick = () => deletFunction(tr);

            //            tdActions.appendChild(editButton);
            //            tdActions.appendChild(deleteButton);

            //            tr.appendChild(tdActions);

            //            row.forEach((cell, index) => {
            //                const td = document.createElement('td');
            //                td.textContent = cell;

            //                if (index === 0) {
            //                    td.classList.add('sorting_1');
            //                    td.setAttribute('tabindex', '0');
            //                }
            //                tr.appendChild(td);
            //            });
            //            tbody.appendChild(tr);
            //        });



            //        $('#scrollerTALUK').DataTable({
            //            paging: true,
            //            ordering: true,
            //            info: true,
            //            responsive: false,
            //            scrollX: true,
            //            scrollY: true,
            //            scrollCollapse: true,
            //            autoWidth: false,
            //            columnDefs: [
            //                { width: '100px', targets: 0 },
            //                { targets: 1, visible: false, searchable: false },
            //                { targets: 3, visible: false, searchable: false },
            //            ],
            //            fixedColumns: {
            //                leftColumns: 1
            //            }
            //        });


            //        $("#loaderShow").hide();

            //    }
            //})


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerTALUK').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var miTALUK = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_DataTALUK(miTALUK = rowData[1]);
            }

            function Save_Update_Delete_DataTALUK(deletTALUK) {
                debugger;

                $("#loaderShow").show();

                if (deletTALUK) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteTALUK',
                            data: JSON.stringify({ deletTALUK: deletTALUK }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');

                                    $("#TALUK_TABLE").hide();

                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error deleting data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }


            function editFunction(tr) {
                debugger;

                $("#btntalukpdate").show();
                $("#loaderShow").show();
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerTALUK').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var slno = rowData[1]; // SLNO (hidden)
                var dist = rowData[3]; // ESCOM (hidden)

                miTALUK = rowData[1];
                $("#txttaluk").val(rowData[2]);
                $("#ddltalukdist").val(dist);
                $("#txttalukoffi").val(rowData[5]);
                $("#txttalukmob").val(rowData[6]);
                $("#txttalukemail").val(rowData[7]);
                $("#txttalukfax").val(rowData[8]);
                $("#txttalukphone").val(rowData[9]);
                $("#txttalukaddre").val(rowData[10]);

                $("#btntaluksave").hide();

            }

            function ClearDISTRICT() {
                $('#txttaluk').val("");
                $('#ddltalukdist').val("0");
                $('#txttalukoffi').val("");
                $('#txttalukmob').val("");
                $('#txttalukemail').val("");
                $('#txttalukfax').val("");
                $('#txttalukphone').val("");
                $('#txttalukaddre').val("");
            }


            //   DISTRICT DropDown   
            function loadDISTTALUK() {
                debugger;
                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetDISTRICT_TALUK',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    success: function (response) {
                        let zones = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddltalukdist");
                        $dropdown.empty().append('<option value="0">---Select DISTRICT Names---</option>');

                        // Loop through the zones and populate the dropdown
                        zones.forEach(function (zone) {
                            let option = $("<option>").val(zone.ID).text(zone.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddltalukdisterror").text("Failed to load districts. Please try again.").show();
                        console.error("An error occurred while loading districts: ", error);
                    }
                });
            }
            loadDISTTALUK();


            //mobile number
            $("#txttalukmob").on("input", function () {
                debugger;
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txttalukmoberror").hide();
                }
                this.value = phone;
            });

            //e-mail
            $("#txttalukemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txttalukemailerror").show();
                    $("#txttalukemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txttalukemailerror").hide();

                }
            });


            //fax number
            $("#txttalukfax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txttalukfaxerror").show();
                    $("#txttalukfaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txttalukfaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txttalukphone").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txttalukphoneerror").show();
                    $("#txttalukphoneerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txttalukphoneerror").show();
                    $("#txttalukphoneerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txttalukphoneerror").hide();
            });


            function savemethodTALUK() {


                alert("NENU yake CLICK MADIDE");
                debugger;

                var talukname = $('#txttaluk').val();
                var talukdist = $('#ddltalukdist').val();
                var talukoffi = $('#txttalukoffi').val();
                var talukmob = $('#txttalukmob').val();
                var talukmail = $('#txttalukemail').val();
                var talukfax = $('#txttalukfax').val();
                var talukphone = $('#txttalukphone').val();
                var talukadd = $('#txttalukaddre').val();


                if (talukname == "" || talukname == undefined) {
                    $("#txttalukerror").show();
                    return;
                }
                else {
                    $("#txttalukerror").hide();
                }


                if (talukdist == "" || talukdist == undefined || talukdist == "0") {
                    $("#ddltalukdisterror").show();
                    return;
                }
                else {
                    $("#ddltalukdisterror").hide();
                }


                //if (talukoffi == "" || talukoffi == undefined) {
                //    $("#txttalukoffierror").show();
                //    return;
                //}
                //else {
                //    $("#txttalukoffierror").hide();
                //}


                //if (talukmob === "" || talukmob === undefined) {
                //    $("#txttalukmoberror").show();
                //    $("#txttalukmoberror").text("Mobile number cannot be empty.");
                //    return;
                //} else if (!/^\d{3}-\d{7}$/.test(talukmob)) {
                //    $("#txttalukmoberror").show();
                //    $("#txttalukmoberror").text("Please enter a valid number in the format XXX-XXXXXXX.");
                //    return;
                //} else {
                //    $("#txttalukmoberror").hide(); // Hide error if format is correct
                //}


                //if (talukmail == "" || talukmail == undefined) {
                //    $("#txttalukemailerror").show();
                //    $("#txttalukemailerror").text("please enter the e-mail address.");
                //    return;
                //}
                //else if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(talukmail)) {
                //    $("#txttalukemailerror").show();
                //    $("#txttalukemailerror").text("please enter the required e-mail address.");
                //    return;
                //}
                //else {
                //    $("#txttalukemailerror").hide();
                //}

                //if (talukfax == "" || talukfax == undefined) {
                //    $("#txttalukfaxerror").show();
                //    $("#txttalukfaxerror").text("please enter the fax numebr.");
                //    return;
                //}
                //else if (!/^\d{2,4}-\d{6,8}$/.test(talukfax)) {
                //    $("#txttalukfaxerror").show();
                //    $("#txttalukfaxerror").text("please enter the validate fax numeber");
                //    return;
                //}
                //else {
                //    $("#txttalukfaxerror").hide();
                //}


                //if (talukphone == "" || talukphone == undefined) {
                //    $("#txttalukphoneerror").show();
                //    $("#txttalukphoneerror").text("please enter the phone number.");
                //    return;
                //}
                //else if (!/^[6-9]\d{9}$/.test(talukphone)) {
                //    $("#txttalukphoneerror").show();
                //    $("#txttalukphoneerror").text("please enter the validate phone numeber");
                //    return;
                //}
                //else {
                //    $("#txttalukphoneerror").hide();
                //}


                //if (talukadd == "" || talukadd == undefined) {
                //    $("#txttalukaddreerror").show();
                //    $("#txttalukaddreerror").text("please enter the address.");
                //    return;
                //}
                //else {
                //    $("#txttalukaddreerror").hide();
                //}

                debugger;
                return "success";
            }
            $("#btntaluksave").on("click", function () {
                debugger;
                var status = savemethodTALUK();
                if (status != "success") {
                    return;
                }

                var talukname = $('#txttaluk').val();
                var talukdist = $('#ddltalukdist').val();
                var talukoffi = $('#txttalukoffi').val();
                var talukmob = $('#txttalukmob').val();
                var talukmail = $('#txttalukemail').val();
                var talukfax = $('#txttalukfax').val();
                var talukphone = $('#txttalukphone').val();
                var talukadd = $('#txttalukaddre').val();

                $.ajax({

                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveTALUK',
                    data: JSON.stringify({
                        talukname: talukname, talukdist: talukdist, talukoffi: talukoffi,
                        talukmob: talukmob, talukmail: talukmail, talukfax: talukfax,
                        talukphone: talukphone, talukadd: talukadd
                    }),
                    success: function (response) {
                        debugger;


                        alert(response.d);  // Display success message
                        ClearDISTRICT();
                        //ViewTLSSDIVISIONS();
                        $("#TABLE_TALUK").hide();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btntalukpdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodTALUK();
                if (status != "success") {
                    return;
                }
                var talukname = $('#txttaluk').val();
                var talukdist = $('#ddltalukdist').val();
                var talukoffi = $('#txttalukoffi').val();
                var talukmob = $('#txttalukmob').val();
                var talukmail = $('#txttalukemail').val();
                var talukfax = $('#txttalukfax').val();
                var talukphone = $('#txttalukphone').val();
                var talukadd = $('#txttalukaddre').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateTALKU',
                    data: JSON.stringify({
                        talukname: talukname, talukdist: talukdist, talukoffi: talukoffi,
                        talukmob: talukmob, talukmail: talukmail, talukfax: talukfax,
                        talukphone: talukphone, talukadd: talukadd, id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearDISTRICT();
                        $("#TABLE_TALUK").hide();


                        $("#btntalukpdate").hide();
                        $("#btntaluksave").show();
                        $("#btntalukview").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });


            });

        });

    </script>


    //STATION
    <script>

        $(document).ready(function () {
            debugger;

            $("#btnstnupdate").hide();

            $("#btnstnview").on("click", function () {
                $("#STATION_TABLE").show();
                ViewSTATIONS();

                function ViewSTATIONS() {
                    debugger;
                    $.ajax({
                        type: 'POST',
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        url: '/AddMasterStationDetails.aspx/ViewSTATIONS',
                        data: JSON.stringify({}),
                        async: true,
                        success: function (response) {
                            debugger;
                            addRowsToTableSTATIONS(response.d);
                        },

                    });
                }

                //function addRowsToTableSTATIONS(data) {
                //    debugger;
                //    if ($.fn.DataTable.isDataTable('#scrollerSTATION')) {
                //        // $('#data-table-scrollerSTATION').DataTable().destroy();

                //        var table = $('#scrollerSTATION').DataTable();
                //        table.clear();
                //        table.destroy();
                //    }
                //    const tbody = document.getElementById('table-bodySTATION');
                //    tbody.innerHTML = '';

                //    data.forEach(row => {
                //        const tr = document.createElement('tr');

                //        const tdActions = document.createElement('td');

                //        const editButton = document.createElement('button');
                //        editButton.classList.add('btn', 'btn-primary');
                //        editButton.id = 'btnEdit';
                //        editButton.type = 'button';
                //        editButton.style.marginRight = '10px';


                //        const editIcon = document.createElement('i');
                //        editIcon.classList.add('icon-note');
                //        editButton.appendChild(editIcon);

                //        editButton.appendChild(document.createTextNode(' Edit'));

                //        editButton.onclick = () => editFunction(tr);


                //        const deleteButton = document.createElement('button');
                //        deleteButton.classList.add('btn', 'btn-danger');
                //        deleteButton.id = 'btnDelete';
                //        deleteButton.type = 'button';

                //        const deleteIcon = document.createElement('i');
                //        deleteIcon.classList.add('icon-trash');
                //        deleteButton.appendChild(deleteIcon);

                //        deleteButton.appendChild(document.createTextNode(' Delete'));

                //        deleteButton.onclick = () => deletFunction(tr);

                //        tdActions.appendChild(editButton);
                //        tdActions.appendChild(deleteButton);

                //        tr.appendChild(tdActions);

                //        row.forEach((cell, index) => {
                //            const td = document.createElement('td');
                //            td.textContent = cell;

                //            if (index === 0) {
                //                td.classList.add('sorting_1');
                //                td.setAttribute('tabindex', '0');
                //            }
                //            tr.appendChild(td);
                //        });
                //        tbody.appendChild(tr);
                //    });



                //    $('#scrollerSTATION').DataTable({
                //        paging: true,
                //        ordering: true,
                //        info: true,
                //        responsive: false,
                //        scrollX: true,
                //        scrollY: true,
                //        scrollCollapse: true,
                //        autoWidth: false,
                //        columnDefs: [
                //            { width: '100px', targets: 0 },
                //            { targets: 1, visible: false, searchable: false },
                //            { targets: 3, visible: false, searchable: false },
                //            { targets: 5, visible: false, searchable: false },
                //            { targets: 7, visible: false, searchable: false },
                //            { targets: 9, visible: false, searchable: false },
                //            { targets: 11, visible: false, searchable: false }

                //        ],
                //        fixedColumns: {
                //            leftColumns: 1
                //        }
                //    });


                //    $("#loaderShow").hide();

                //}
            })


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerSTATION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var miSTATIONS = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_DataDIVISION(miSTATIONS = rowData[1]);
            }

            function Save_Update_Delete_DataDIVISION(deletSTATIONS) {
                debugger;

                $("#loaderShow").show();

                if (deletSTATIONS) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteSTATIONS',
                            data: JSON.stringify({ deletSTATIONS: deletSTATIONS }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');

                                    $("#STATION_TABLE").hide();

                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error deleting data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }


            // while editing data is not binding exactly, so we can directley call this function

            //function loadSTATIONSCIRCLES1(cirid, divid, distid, talukid) {
            //    debugger;
            //    const stnzone = $('#ddlstnzone').val();


            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetSTATIONS_CTCIRCLE',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ stnzone: stnzone }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlstncirc");
            //            $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //            $('#ddlstncirc').val(cirid);
            //            loadSTATIONSDIVISION1(divid, distid, talukid);

            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlstncircerror").text("Failed to load circles. Please try again.").show();
            //            console.error("An error occurred while loading circles: ", error);
            //        }
            //    });
            //}

            //function loadSTATIONSDIVISION1(divid, distid, talukid) {
            //    debugger;
            //    const stncirc = $('#ddlstncirc').val();


            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetSTATIONS_DIVISION',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ stncirc: stncirc }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlstndivi");
            //            $dropdown.empty().append('<option value="0">---Select DIVISIONS Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //            $('#ddlstndivi').val(divid);
            //            loadSTATIONDISTRICT1(distid, talukid);
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlstndivierror").text("Failed to load divisions. Please try again.").show();
            //            console.error("An error occurred while loading divisions: ", error);
            //        }
            //    });
            //}

            //function loadSTATIONDISTRICT1(distid, talukid) {
            //    debugger;
            //    const stndivsion = $('#ddlstndivi').val();


            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETSTATIONS_DISTRICT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ stndivsion: stndivsion }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlstndist");
            //            $dropdown.empty().append('<option value="0">---Select DISTRICTS Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //            $('#ddlstndist').val(distid);
            //            loadSTATIONTALUK1(talukid);

            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlstndisterror").text("Failed to load district. Please try again.").show();
            //            console.error("An error occurred while loading district: ", error);
            //        }
            //    });
            //}

            //function loadSTATIONTALUK1(talukid) {
            //    debugger;
            //    const stnodist = $('#ddlstndist').val();


            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETSTATIONS_TALUKS',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ stnodist: stnodist }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlstntaluk");
            //            $dropdown.empty().append('<option value="0">---Select TALUKS Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //            $('#ddlstntaluk').val(talukid);
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlstntalukerror").text("Failed to load taluk. Please try again.").show();
            //            console.error("An error occurred while loading taluk: ", error);
            //        }
            //    });
            //}


            function editFunction(tr) {
                debugger;

                $("#btnstnupdate").show();
                $("#loaderShow").show();
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerSTATION').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var slno = rowData[1]; // SLNO (hidden)
                var circ = rowData[5]; // CIRCLE (hidden)
                var div = rowData[7]; // CIRCLE (hidden)
                var dist = rowData[9]; // CIRCLE (hidden)
                var talk = rowData[11]; // CIRCLE (hidden)

                miSTATIONS = slno;
                $("#txtstnname").val(rowData[2]);
                $("#ddlstnzone").val(rowData[3]);
                loadSTATIONSCIRCLES1(circ, div, dist, talk);

                debugger;
                $("#txtstnoffi").val(rowData[13]);
                $("#txtstnmob").val(rowData[14]);
                $("#txtstnemail").val(rowData[15]);
                $("#txtstnfax").val(rowData[16]);
                $("#txtstnphone").val(rowData[17]);
                $("#txtstnaddre").val(rowData[18]);

                $("#btnstnsave").hide();


            }

            function ClearSTATIONS() {
                $('#txtstnname').val("");
                $('#ddlstndivi').val("0");
                $('#txtstndateofcomm').val("");
                $('#txtstnvoltid').val("0");
                $('#txtstnTracapacity').val("");
                $('#txtstnoffi').val("");
                $('#txtstnmob').val("");
                $('#txtstnemail').val("");
                $('#txtstnfax').val("");
                $('#txtstnphone').val("");
                $('#txtstnaddre').val("");
                $('#txtstnlatitude').val("");
                $('#txtstnlongitude').val("");
                $('#ddlstnbelongsto').val("0");
            }


            //$("#ddlstnzone").on("change", function () {

            //    loadSTATIONSCIRCLES();

            //});

            //$("#ddlstncirc").on("change", function () {
            //    loadSTATIONSDIVISION();
            //});

            //$("#ddlstndivi").on("change", function () {
            //    loadSTATIONDISTRICT();
            //});

            //$("#ddlstndist").on("change", function () {
            //    loadSTATIONTALUK();
            //});


            //   ZONES DropDown   
            //function loadSTATIONZones() {
            //    debugger;
            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetZones',
            //        contentType: 'application/json; charset=utf-8',
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlstnzone");
            //            $dropdown.empty().append('<option value="0">---Select ZONE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlstnzoneerror").text("Failed to load zones. Please try again.").show();
            //            console.error("An error occurred while loading zones: ", error);
            //        }
            //    });
            //}
            //loadSTATIONZones();


            //   CIRCLES DropDown   
            //function loadSTATIONSCIRCLES() {
            //    debugger;
            //    const stnzone = $('#ddlstnzone').val();


            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetSTATIONS_CTCIRCLE',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ stnzone: stnzone }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlstncirc");
            //            $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlstncircerror").text("Failed to load circles. Please try again.").show();
            //            console.error("An error occurred while loading circles: ", error);
            //        }
            //    });
            //}
            //loadSTATIONSCIRCLES();


            //DIVISIONS DropDown   
            function loadSTATIONSDIVISION() {
                debugger;

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetSTATIONS_DIVISION',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlstndivi");
                        $dropdown.empty().append('<option value="0">---Select DIVISIONS Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddlstndivierror").text("Failed to load divisions. Please try again.").show();
                        console.error("An error occurred while loading divisions: ", error);
                    }
                });
            }
            loadSTATIONSDIVISION();


            //VOLTAGE DropDown   
            function loadSTATIONSVOLTAGE() {
                debugger;

                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetSTATIONS_VOLTAGE',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',

                    success: function (response) {
                        let circles = response.d; // 'd' contains the data returned
                        let $dropdown = $("#txtstnvoltid");
                        $dropdown.empty().append('<option value="0">---Select VOLTAGE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        circles.forEach(function (circle) {
                            let option = $("<option>").val(circle.ID).text(circle.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#txtstnvoltiderror").text("Failed to load divisions. Please try again.").show();
                        console.error("An error occurred while loading divisions: ", error);
                    }
                });
            }
            loadSTATIONSVOLTAGE();


            //   DISTRICT DropDown   
            //function loadSTATIONDISTRICT() {
            //    debugger;
            //    const stndivsion = $('#ddlstndivi').val();


            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETSTATIONS_DISTRICT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ stndivsion: stndivsion }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlstndist");
            //            $dropdown.empty().append('<option value="0">---Select DISTRICTS Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlstndisterror").text("Failed to load district. Please try again.").show();
            //            console.error("An error occurred while loading district: ", error);
            //        }
            //    });
            //}
            //loadSTATIONDISTRICT();


            //   TALUK DropDown   
            //function loadSTATIONTALUK() {
            //    debugger;
            //    const stnodist = $('#ddlstndist').val();


            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETSTATIONS_TALUKS',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ stnodist: stnodist }),
            //        dataType: 'json',

            //        success: function (response) {
            //            let circles = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlstntaluk");
            //            $dropdown.empty().append('<option value="0">---Select DISTRICTS Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            circles.forEach(function (circle) {
            //                let option = $("<option>").val(circle.ID).text(circle.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlstntalukerror").text("Failed to load taluk. Please try again.").show();
            //            console.error("An error occurred while loading taluk: ", error);
            //        }
            //    });
            //}
            //loadSTATIONTALUK();


            //mobile number
            $("#txtstnmob").on("input", function () {
                debugger;
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txttalukmoberror").hide();
                }
                this.value = phone;
            });

            //e-mail
            $("#txtstnemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txtstnemailerror").show();
                    $("#txtstnemailerror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txtstnemailerror").hide();

                }
            });

            //fax number
            $("#txtstnfax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txtstnfaxerror").show();
                    $("#txtstnfaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txtstnfaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtstnphone").on("input", function () {
                let phone = this.value;
                // Remove non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = phone;

                // Check for length
                if (phone.length !== 10) {
                    $("#txtstnphoneerror").show();
                    $("#txtstnphoneerror").text("Phone number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(phone)) {
                    this.value = "";
                    $("#txtstnphoneerror").show();
                    $("#txtstnphoneerror").text("Phone number must start with 6, 7, 8, or 9.");
                    return;
                }

                // If all validations pass, hide the error
                $("#txtstnphoneerror").hide();
            });


            function savemethodSTATIONS() {

                alert("NENU yake CLICK MADIDE");
                debugger;

                var stnname = $('#txtstnname').val();
                var stndivsion = $('#ddlstndivi').val();
                var stndate = $('#txtstndateofcomm').val();
                var stnvolt = $('#txtstnvoltid').val();
                var stncapacity = $('#txtstnTracapacity').val();
                var stnoffic = $('#txtstnoffi').val();
                var stnmob = $('#txtstnmob').val();
                var stnemail = $('#txtstnemail').val();
                var stnfax = $('#txtstnfax').val();
                var stnphone = $('#txtstnphone').val();
                var stnaddress = $('#txtstnaddre').val();
                var stnalongitude = $('#txtstnlatitude').val();
                var stnlatitude = $('#txtstnlongitude').val();
                var stnbelongs = $('#ddlstnbelongsto').val();

                if (stnname == "" || stnname == undefined) {
                    $("#txtstnnameerror").show();
                    return;
                }
                else {
                    $("#txtstnnameerror").hide();
                }

                if (stndivsion == "" || stndivsion == undefined || stndivsion == "0") {
                    $("#ddlstndivierror").show();
                    return;
                }
                else {
                    $("#ddlstndivierror").hide();
                }

                if (stndate == "" || stndate == undefined) {
                    $("#txtstndateofcommerror").show();
                    return;
                }
                else {
                    $("#txtstndateofcommerror").hide();
                }

                if (stnvolt == "" || stnvolt == undefined || stnvolt == "0") {
                    $("#txtstnvoltiderror").show();
                    return;
                }
                else {
                    $("#txtstnvoltiderror").hide();
                }

                if (stncapacity == "" || stncapacity == undefined) {
                    $("#txtstnTracapacityerror").show();
                    return;
                }
                else {
                    $("#txtstnTracapacityerror").hide();
                }

                if (stnbelongs == "" || stnbelongs == undefined || stnbelongs == "0") {
                    $("#ddlstnbelongstoerror").show();
                    return;
                }
                else {
                    $("#ddlstnbelongstoerror").hide();
                }



                debugger;
                return "success";
            }
            $("#btnstnsave").on("click", function () {
                debugger;
                var status = savemethodSTATIONS();
                if (status != "success") {
                    return;
                }

                var stnname = $('#txtstnname').val();
                var stndivsion = $('#ddlstndivi').val();
                var stndate = $('#txtstndateofcomm').val();
                var stnvolt = $('#txtstnvoltid').val();
                var stncapacity = $('#txtstnTracapacity').val();
                var stnoffic = $('#txtstnoffi').val();
                var stnmob = $('#txtstnmob').val();
                var stnemail = $('#txtstnemail').val();
                var stnfax = $('#txtstnfax').val();
                var stnphone = $('#txtstnphone').val();
                var stnaddress = $('#txtstnaddre').val();
                var stnalongitude = $('#txtstnlatitude').val();
                var stnlatitude = $('#txtstnlongitude').val();
                var stnbelongs = $('#ddlstnbelongsto').val();
                debugger;
                $.ajax({

                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveSTATIONS',
                    data: JSON.stringify({
                        stnname: stnname, stndivsion: stndivsion, stndate: stndate, stnvolt: stnvolt,
                        stncapacity: stncapacity, stnoffic: stnoffic, stnmob: stnmob, stnemail: stnemail, stnfax: stnfax,
                        stnphone: stnphone, stnaddress: stnaddress, stnalongitude: stnalongitude, stnlatitude: stnlatitude,
                        stnbelongs: stnbelongs
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearSTATIONS();

                        $("#TABLE_STATION").hide();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btnstnupdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodSTATIONS();
                if (status != "success") {
                    return;
                }
                var stnname = $('#txtstnname').val();
                var stndivsion = $('#ddlstndivi').val();
                var stndate = $('#txtstndateofcomm').val();
                var stnvolt = $('#txtstnvoltid').val();
                var stncapacity = $('#txtstnTracapacity').val();
                var stnoffic = $('#txtstnoffi').val();
                var stnmob = $('#txtstnmob').val();
                var stnemail = $('#txtstnemail').val();
                var stnfax = $('#txtstnfax').val();
                var stnphone = $('#txtstnphone').val();
                var stnaddress = $('#txtstnaddre').val();
                var stnalongitude = $('#txtstnlatitude').val();
                var stnlatitude = $('#txtstnlongitude').val();
                var stnbelongs = $('#ddlstnbelongsto').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateSTATIONS',
                    data: JSON.stringify({
                        stnname: stnname, stndivsion: stndivsion, stndate: stndate, stnvolt: stnvolt,
                        stncapacity: stncapacity, stnoffic: stnoffic, stnmob: stnmob, stnemail: stnemail, stnfax: stnfax,
                        stnphone: stnphone, stnaddress: stnaddress, stnalongitude: stnalongitude, stnlatitude: stnlatitude,
                        stnbelongs: stnbelongs, id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearSTATIONS();
                        $("#TABLE_STATION").hide();
                        $("#btnstnupdate").hide();
                        $("#btnstnsave").show();
                        $("#btnstnview").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });


            });

        });

    </script>

    //CONSTITUENCY
    <script>

        $(document).ready(function () {
            debugger;


            $("#btnconstiupdate").hide();

            //$("#btnconstiview").on("click", function () {
            //    $("#CONSTITUENCY_TABLE").show();
            //    ViewCONSTITUENCY();



            //    function ViewCONSTITUENCY() {
            //        debugger;
            //        $.ajax({
            //            type: 'POST',
            //            dataType: 'json',
            //            contentType: 'application/json;charset=utf-8',
            //            url: '/AddMasterStationDetails.aspx/ViewCONSTITUENCY',
            //            data: JSON.stringify({}),
            //            async: true,
            //            success: function (response) {
            //                debugger;
            //                addRowsToTableCONSTI(response.d);
            //            },

            //        });
            //    }

            //    function addRowsToTableCONSTI(data) {
            //        debugger;
            //        if ($.fn.DataTable.isDataTable('#scrollerCONSTITUENCY')) {
            //            // $('#data-table-scrollerCONSTITUENCY').DataTable().destroy();

            //            var table = $('#scrollerCONSTITUENCY').DataTable();
            //            table.clear();
            //            table.destroy();
            //        }
            //        const tbody = document.getElementById('table-bodyCONSTITUENCY');
            //        tbody.innerHTML = '';

            //        data.forEach(row => {
            //            const tr = document.createElement('tr');

            //            const tdActions = document.createElement('td');

            //            const editButton = document.createElement('button');
            //            editButton.classList.add('btn', 'btn-primary');
            //            editButton.id = 'btnEdit';
            //            editButton.type = 'button';
            //            editButton.style.marginRight = '10px';


            //            const editIcon = document.createElement('i');
            //            editIcon.classList.add('icon-note');
            //            editButton.appendChild(editIcon);

            //            editButton.appendChild(document.createTextNode(' Edit'));

            //            editButton.onclick = () => editFunction(tr);


            //            const deleteButton = document.createElement('button');
            //            deleteButton.classList.add('btn', 'btn-danger');
            //            deleteButton.id = 'btnDelete';
            //            deleteButton.type = 'button';

            //            const deleteIcon = document.createElement('i');
            //            deleteIcon.classList.add('icon-trash');
            //            deleteButton.appendChild(deleteIcon);

            //            deleteButton.appendChild(document.createTextNode(' Delete'));

            //            deleteButton.onclick = () => deletFunction(tr);

            //            tdActions.appendChild(editButton);
            //            tdActions.appendChild(deleteButton);

            //            tr.appendChild(tdActions);

            //            row.forEach((cell, index) => {
            //                const td = document.createElement('td');
            //                td.textContent = cell;

            //                if (index === 0) {
            //                    td.classList.add('sorting_1');
            //                    td.setAttribute('tabindex', '0');
            //                }
            //                tr.appendChild(td);
            //            });
            //            tbody.appendChild(tr);
            //        });



            //        $('#scrollerCONSTITUENCY').DataTable({
            //            paging: true,
            //            ordering: true,
            //            info: true,
            //            responsive: false,
            //            scrollX: true,
            //            scrollY: true,
            //            scrollCollapse: true,
            //            autoWidth: false,
            //            columnDefs: [
            //                { width: '100px', targets: 0 },
            //                { targets: 1, visible: false, searchable: false },
            //                { targets: 3, visible: false, searchable: false }
            //            ],
            //            fixedColumns: {
            //                leftColumns: 1
            //            }
            //        });


            //        $("#loaderShow").hide();

            //    }
            //})


            function deletFunction(tr) {
                debugger;
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerCONSTITUENCY').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var miCONSTII = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_DataCONSTII(miCONSTII = rowData[1]);
            }

            function Save_Update_Delete_DataCONSTII(deletCONSTII) {
                debugger;

                $("#loaderShow").show();

                if (deletCONSTII) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteCONSTII',
                            data: JSON.stringify({ deletCONSTII: deletCONSTII }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');

                                    $("#CONSTITUENCY_TABLE").hide();

                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error deleting data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }


            function editFunction(tr) {
                debugger;

                $("#btnconstiupdate").show();
                $("#loaderShow").show();
                //const rowData = Array.from(tr.children)
                //    .slice(0, -1)
                //    .map(td => td.textContent);

                // Get DataTable instance
                var table = $('#scrollerCONSTITUENCY').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var slno = rowData[1]; // SLNO (hidden)
                var dist = rowData[3]; // DISTRICT (hidden)

                miCONSTII = slno;
                $("#txtconsti").val(rowData[2]);
                $("#ddlconstidist").val(dist);
                $("#txttconstoffi").val(rowData[5]);
                $("#txtconstimob").val(rowData[6]);
                $("#txtconstiemail").val(rowData[7]);
                $("#txtconstifax").val(rowData[8]);
                $("#txtconstiphone").val(rowData[9]);
                $("#txtconstiaddre").val(rowData[10]);

                $("#btnconstisave").hide();


            }

            function ClearCONSTI() {
                $('#txtconsti').val("");
                $('#ddlconstidist').val("0");
                $('#txttconstoffi').val("");
                $('#txtconstimob').val("");
                $('#txtconstiemail').val("");
                $('#txtconstifax').val("");
                $('#txtconstiphone').val("");
                $('#txtconstiaddre').val("");
            }


            //   CONSTITUENCY DropDown   
            function loadCONSTI_DISTRICT() {
                debugger;
                $.ajax({
                    type: 'POST',
                    url: 'AddMasterStationDetails.aspx/GetCONSTI',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    success: function (response) {
                        let zones = response.d; // 'd' contains the data returned
                        let $dropdown = $("#ddlconstidist");
                        $dropdown.empty().append('<option value="0">---Select ZONE Names---</option>');

                        // Loop through the zones and populate the dropdown
                        zones.forEach(function (zone) {
                            let option = $("<option>").val(zone.ID).text(zone.Name);
                            $dropdown.append(option);
                        });
                    },
                    error: function (xhr, status, error) {
                        $("#ddlconstidisterror").text("Failed to load zones. Please try again.").show();
                        console.error("An error occurred while loading zones: ", error);
                    }
                });
            }
            loadCONSTI_DISTRICT();


            //mobile number
            $("#txtconstimob").on("input", function () {
                let phone = $(this).val(); // Get the input value

                // Remove all non-digit characters
                phone = phone.replace(/[^\d]/g, "");

                // Limit the phone number to a maximum of 10 digits
                if (phone.length > 10) {
                    phone = phone.slice(0, 10);
                }
                else {
                    $("#txtconstimoberror").hide();
                }
                this.value = phone;
            });

            //e-mail
            $("#txtconstiemail").on("change", function () {
                debugger;
                const email = this.value;
                const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

                if (!emailPattern.test(email)) {
                    $("#txtconstiemaierror").show();
                    $("#txtconstiemaierror").text("please enter the valid e-mail address");
                    this.value = "";
                    return;
                }
                else {
                    $("#txtconstiemaierror").hide();

                }
            });


            //fax number
            $("#txtconstifax").on("input", function () {
                debugger;
                let fax = this.value;
                fax = fax.replace(/[^\d-]/g, ""); // Only allow digits and hyphens

                if (fax.length > 3 && fax[3] !== '-') {
                    fax = fax.slice(0, 3) + '-' + fax.slice(3); // Insert the hyphen after the first 3 digits
                }

                // Limit the fax input to the format XXXXXX-XXXXXX (maximum 2-4 digits for STD code, 6-8 for the fax number)
                if (fax.length > 12) {
                    fax = fax.slice(0, 12); // Trim to the format XXX-XXXXXXX or XXXX-XXXXXX
                }

                this.value = fax; // Update the input field with the cleaned-up fax number

                const faxPattern = /^\d{2,4}-\d{6,8}$/; // Regex to validate fax format

                // Validate the fax number format
                if (!faxPattern.test(fax)) {
                    $("#txtconstifaxerror").show();
                    $("#txtconstifaxerror").text("Please enter a valid fax number in the format XXX-XXXXXXX or XXXX-XXXXXX.");
                }
                else {
                    $("#txtconstifaxerror").hide();
                }
            });

            //MOBILE NUMBER
            $("#txtconstiphone").on("input", function () {
                let mobile = this.value;
                // Remove non-digit characters
                mobile = mobile.replace(/[^\d]/g, "");

                // Trim to 10 digits if it exceeds the limit
                if (mobile.length > 10) {
                    mobile = mobile.slice(0, 10);
                }

                // Update the input field with the sanitized value
                this.value = mobile;

                // Check for length
                if (mobile.length !== 10) {
                    $("#txtconstiphoneerror").show();
                    $("#txtconstiphoneerror").text("Mobile number must be exactly 10 digits.");
                    return;
                }

                // Check for valid starting digit
                if (!/^[6-9]\d{9}$/.test(mobile)) {
                    $("#txtconstiphoneerror").show();
                    $("#txtconstiphoneerror").text("Mobile number must start with 6, 7, 8, or 9.");
                    this.value = "";
                    return;
                }

                // If all validations pass, hide the error
                $("#txtconstiphoneerror").hide();
            });


            function savemethodCONSTI() {


                alert("NENU yake CLICK MADIDE");
                debugger;

                var constiname = $('#txtconsti').val();
                var constidist = $('#ddlconstidist').val();
                var constioffi = $('#txttconstoffi').val();
                var constimob = $('#txtconstimob').val();
                var constiemail = $('#txtconstiemail').val();
                var constifax = $('#txtconstifax').val();
                var constiphone = $('#txtconstiphone').val();
                var constiadd = $('#txtconstiaddre').val();


                if (constiname == "" || constiname == undefined) {
                    $("#txtconstierror").show();
                    return;
                }
                else {
                    $("#txtconstierror").hide();
                }


                if (constidist == "" || constidist == undefined || constidist == "0") {
                    $("#ddlconstidisterror").show();
                    return;
                }
                else {
                    $("#ddlconstidisterror").hide();
                }

                //if (constioffi == "" || constioffi == undefined) {
                //    $("#txttconstoffierror").show();
                //    return;
                //}
                //else {
                //    $("#txttconstoffierror").hide();
                //}

                //if (constimob === "" || constimob === undefined) {
                //    $("#txtconstimoberror").show();
                //    $("#txtconstimoberror").text("Mobile number cannot be empty.");
                //    return;
                //} else if (!/^\d{3}-\d{7}$/.test(constimob)) {
                //    $("#txtconstimoberror").show();
                //    $("#txtconstimoberror").text("Please enter a valid number in the format XXX-XXXXXXX.");
                //    return;
                //} else {
                //    $("#txtconstimoberror").hide(); // Hide error if format is correct
                //}


                //if (constiemail == "" || constiemail == undefined) {
                //    $("#txtconstiemaierror").show();
                //    $("#txtconstiemaierror").text("please enter the e-mail address.");
                //    return;
                //}
                //else if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(constiemail)) {
                //    $("#txtconstiemaierror").show();
                //    $("#txtconstiemaierror").text("please enter the required e-mail address.");
                //    return;
                //}
                //else {
                //    $("#txtconstiemaierror").hide();
                //}

                //if (constifax == "" || constifax == undefined) {
                //    $("#txtconstifaxerror").show();
                //    $("#txtconstifaxerror").text("please enter the fax numebr.");
                //    return;
                //}
                //else if (!/^\d{2,4}-\d{6,8}$/.test(constifax)) {
                //    $("#txtconstifaxerror").show();
                //    $("#txtconstifaxerror").text("please enter the validate fax numeber");
                //    return;
                //}
                //else {
                //    $("#txtconstifaxerror").hide();
                //}


                //if (constiphone == "" || constiphone == undefined) {
                //    $("#txtconstiphoneerror").show();
                //    $("#txtconstiphoneerror").text("please enter the phone number.");
                //    return;
                //}
                //else if (!/^[6-9]\d{9}$/.test(constiphone)) {
                //    $("#txtconstiphoneerror").show();
                //    $("#txtconstiphoneerror").text("please enter the validate phone numeber");
                //    return;
                //}
                //else {
                //    $("#txtconstiphoneerror").hide();
                //}


                //if (constiadd == "" || constiadd == undefined) {
                //    $("#txtconstiaddreerror").show();
                //    $("#txtconstiaddreerror").text("please enter the address.");
                //    return;
                //}
                //else {
                //    $("#txtconstiaddreerror").hide();
                //}

                debugger;
                return "success";
            }
            $("#btnconstisave").on("click", function () {
                debugger;
                var status = savemethodCONSTI();
                if (status != "success") {
                    return;
                }

                var constiname = $('#txtconsti').val();
                var constidist = $('#ddlconstidist').val();
                var constioffi = $('#txttconstoffi').val();
                var constimob = $('#txtconstimob').val();
                var constiemail = $('#txtconstiemail').val();
                var constifax = $('#txtconstifax').val();
                var constiphone = $('#txtconstiphone').val();
                var constiadd = $('#txtconstiaddre').val();


                $.ajax({

                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveCONSTITUENCY',
                    data: JSON.stringify({
                        constiname: constiname, constidist: constidist, constioffi: constioffi,
                        constimob: constimob, constiemail: constiemail, constifax: constifax,
                        constiphone: constiphone, constiadd: constiadd
                    }),
                    success: function (response) {
                        debugger;


                        alert(response.d);  // Display success message
                        ClearCONSTI();
                        //ViewTLSSDIVISIONS();
                        $("#TABLE_CONSTITUENCY").hide();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btnconstiupdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodCONSTI();
                if (status != "success") {
                    return;
                }
                var constiname = $('#txtconsti').val();
                var constidist = $('#ddlconstidist').val();
                var constioffi = $('#txttconstoffi').val();
                var constimob = $('#txtconstimob').val();
                var constiemail = $('#txtconstiemail').val();
                var constifax = $('#txtconstifax').val();
                var constiphone = $('#txtconstiphone').val();
                var constiadd = $('#txtconstiaddre').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateCONSTII',
                    data: JSON.stringify({
                        constiname: constiname, constidist: constidist, constioffi: constioffi,
                        constimob: constimob, constiemail: constiemail, constifax: constifax,
                        constiphone: constiphone, constiadd: constiadd,
                        id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearCONSTI();
                        $("#TABLE_CONSTITUENCY").hide();
                        $("#btnconstiupdate").hide();
                        $("#btnconstisave").show();
                        $("#btnconstiview").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });


            });

        });

    </script>


    //VOLTAGE CLASS
    <script>

        $(document).ready(function () {
            debugger;


            $("#btnvoltupdate").hide();

            //$("#btnvoltview").on("click", function () {
            //    $("#VOLTAGE_TABLE").show();
            //    ViewVOLTAGE();


            //    function ViewVOLTAGE() {
            //        debugger;
            //        $.ajax({
            //            type: 'POST',
            //            dataType: 'json',
            //            contentType: 'application/json;charset=utf-8',
            //            url: '/AddMasterStationDetails.aspx/ViewVOLATGE',
            //            data: JSON.stringify({}),
            //            async: true,
            //            success: function (response) {
            //                debugger;
            //                addRowsToTableVOLTAGE(response.d);
            //            },

            //        });
            //    }

            //    function addRowsToTableVOLTAGE(data) {
            //        debugger;
            //        if ($.fn.DataTable.isDataTable('#scrollerVOLTAGE')) {
            //            // $('#data-table-scrollerVOLTAGE').DataTable().destroy();

            //            var table = $('#scrollerVOLTAGE').DataTable();
            //            table.clear();
            //            table.destroy();
            //        }
            //        const tbody = document.getElementById('table-bodyVOLTAGE');
            //        tbody.innerHTML = '';

            //        data.forEach(row => {
            //            const tr = document.createElement('tr');

            //            const tdActions = document.createElement('td');

            //            const editButton = document.createElement('button');
            //            editButton.classList.add('btn', 'btn-primary');
            //            editButton.id = 'btnEdit';
            //            editButton.type = 'button';
            //            editButton.style.marginRight = '10px';


            //            const editIcon = document.createElement('i');
            //            editIcon.classList.add('icon-note');
            //            editButton.appendChild(editIcon);

            //            editButton.appendChild(document.createTextNode(' Edit'));

            //            editButton.onclick = () => editFunction(tr);


            //            const deleteButton = document.createElement('button');
            //            deleteButton.classList.add('btn', 'btn-danger');
            //            deleteButton.id = 'btnDelete';
            //            deleteButton.type = 'button';

            //            const deleteIcon = document.createElement('i');
            //            deleteIcon.classList.add('icon-trash');
            //            deleteButton.appendChild(deleteIcon);

            //            deleteButton.appendChild(document.createTextNode(' Delete'));

            //            deleteButton.onclick = () => deletFunction(tr);

            //            tdActions.appendChild(editButton);
            //            tdActions.appendChild(deleteButton);

            //            tr.appendChild(tdActions);

            //            row.forEach((cell, index) => {
            //                const td = document.createElement('td');
            //                td.textContent = cell;

            //                if (index === 0) {
            //                    td.classList.add('sorting_1');
            //                    td.setAttribute('tabindex', '0');
            //                }
            //                tr.appendChild(td);
            //            });
            //            tbody.appendChild(tr);
            //        });



            //        $('#scrollerVOLTAGE').DataTable({
            //            paging: true,
            //            ordering: true,
            //            info: true,
            //            responsive: false,
            //            scrollX: true,
            //            scrollY: true,
            //            scrollCollapse: true,
            //            autoWidth: false,
            //            columnDefs: [
            //                { width: '100px', targets: 0 },
            //                { targets: 1, visible: false, searchable: false },
            //                { targets: 3, visible: false, searchable: false },
            //                { targets: 5, visible: false, searchable: false },
            //                { targets: 7, visible: false, searchable: false },
            //                { targets: 9, visible: false, searchable: false },
            //                { targets: 11, visible: false, searchable: false },
            //                { targets: 13, visible: false, searchable: false },
            //            ],
            //            fixedColumns: {
            //                leftColumns: 1
            //            }
            //        });


            //        $("#loaderShow").hide();

            //    }
            //})


            function deletFunction(tr) {
                debugger;

                // Get DataTable instance
                var table = $('#scrollerVOLTAGE').DataTable();

                // Get the row index
                var rowIndex = $(tr).index();

                // Retrieve full row data, including hidden columns
                var rowData = table.row(rowIndex).data();

                // Extract hidden and visible column data
                var miVOLTAGE = rowData[1]; // SLNO (hidden)

                Save_Update_Delete_DataVOLTAGE(miVOLTAGE = rowData[1]);
            }

            function Save_Update_Delete_DataVOLTAGE(deletVOLT) {
                debugger;

                $("#loaderShow").show();

                if (deletVOLT) {
                    // Simple confirmation prompt instead of swal
                    const confirmDelete = confirm('Are you sure? You are about to delete this record. This action cannot be undone!');

                    if (confirmDelete) {
                        $.ajax({
                            type: 'POST',
                            dataType: 'json',
                            contentType: 'application/json;charset=utf-8',
                            url: '/AddMasterStationDetails.aspx/DeleteVOLTAGE',
                            data: JSON.stringify({ deletVOLT: deletVOLT }),
                            async: true,
                            success: function (response) {
                                debugger;

                                if (response.d === 'delete') {
                                    // Alert on successful deletion
                                    alert('Data deleted successfully!');

                                    $("#VOLTAGE_TABLE").hide();

                                } else {
                                    alert('Something went wrong. Please try again.');
                                    $("#loaderShow").hide();
                                }
                            },
                            error: function (xhr, status, error) {
                                console.error('Error deleting data:', error);
                                alert('An error occurred while deleting data.');
                            }
                        });
                    } else {
                        // If the user cancels, hide the loader
                        $("#loaderShow").hide();
                    }
                }
            }

            //function loadVOLTAGE_CIRCLE1(cirid, divid, distid, talid, statid) {
            //    debugger;
            //    var voltzone = $('#ddlvoltzone').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetCIRCLE_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ voltzone: voltzone }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltcircle");
            //            $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //            $('#ddlvoltcircle').val(cirid);
            //            loadVOLTAGE_DIVISIONS1(divid, distid, talid, statid)
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltcircleerror").text("Failed to load circles. Please try again.").show();
            //            console.error("An error occurred while loading circle: ", error);
            //        }
            //    });
            //}

            //function loadVOLTAGE_DIVISIONS1(divid, distid, talid, statid) {
            //    debugger;
            //    var voltcircle = $('#ddlvoltcircle').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETDIVISION_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ voltcircle: voltcircle }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltdivision");
            //            $dropdown.empty().append('<option value="0">---Select DIVISOIN Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //            $('#ddlvoltdivision').val(divid);
            //            loadVOLTAGE_DISTRICT1(distid, talid, statid)
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltdivisionerror").text("Failed to load divisions. Please try again.").show();
            //            console.error("An error occurred while loading divisions: ", error);
            //        }
            //    });
            //}


            //function loadVOLTAGE_DISTRICT1(distid, talid, statid) {
            //    debugger;
            //    var voltdivision = $('#ddlvoltdivision').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETDISTRICTS_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ voltdivision: voltdivision }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltdistrict");
            //            $dropdown.empty().append('<option value="0">---Select DISTRICT Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //            $('#ddlvoltdistrict').val(distid);
            //            loadVOLTAGE_TALUK1(talid, statid)
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltdistricterror").text("Failed to load district. Please try again.").show();
            //            console.error("An error occurred while loading district: ", error);
            //        }
            //    });
            //}

            //function loadVOLTAGE_TALUK1(talid, statid) {
            //    debugger;
            //    var voltdistrict = $('#ddlvoltdistrict').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETTALUKS_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ voltdistrict: voltdistrict }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvolttaluk");
            //            $dropdown.empty().append('<option value="0">---Select TALUK Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //            $('#ddlvolttaluk').val(talid);
            //            loadVOLTAGE_STATIONS1(statid)
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvolttalukerror").text("Failed to load taluks. Please try again.").show();
            //            console.error("An error occurred while loading taluks: ", error);
            //        }
            //    });
            //}

            //function loadVOLTAGE_STATIONS1(statid) {
            //    debugger;
            //    var volttaluk = $('#ddlvolttaluk').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETSTATIONS_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ volttaluk: volttaluk }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltstation");
            //            $dropdown.empty().append('<option value="0">---Select STATIONS Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //                $('#ddlvoltstation').val(statid);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltstationerrors").text("Failed to load stations. Please try again.").show();
            //            console.error("An error occurred while loading stations: ", error);
            //        }
            //    });
            //}



            //function editFunction(tr) {
            //    debugger;

            //    $("#btnvoltupdate").show();
            //    $("#loaderShow").show();
            //    //const rowData = Array.from(tr.children)
            //    //    .slice(0, -1)
            //    //    .map(td => td.textContent);

            //    // Get DataTable instance
            //    var table = $('#scrollerVOLTAGE').DataTable();

            //    // Get the row index
            //    var rowIndex = $(tr).index();

            //    // Retrieve full row data, including hidden columns
            //    var rowData = table.row(rowIndex).data();

            //    // Extract hidden and visible column data
            //    var slno = rowData[1]; // SLNO (hidden)
            //    var zone = rowData[3]; // ESCOM (hidden)
            //    var circle = rowData[5]; // ESCOM (hidden)
            //    var divi = rowData[7]; // ESCOM (hidden)
            //    var dist = rowData[9]; // ESCOM (hidden)
            //    var taluk = rowData[11]; // ESCOM (hidden)
            //    var stat = rowData[13]; // ESCOM (hidden)

            //    miVOLTAGE = slno;
            //    $("#txtvoltage").val(rowData[2]);
            //    $("#ddlvoltzone").val(zone);
            //    loadVOLTAGE_CIRCLE1(circle, divi, dist, taluk, stat);

            //    $("#btnvoltsave").hide();


            //}

            function ClearVOLTAGE() {
                $('#txtvoltage').val("");
                $('#txtvoltagecode').val("");

            }

            $("#ddlvoltzone").change(function () {
                debugger;
                loadVOLTAGE_CIRCLE();
            });

            $("#ddlvoltcircle").change(function () {
                debugger;
                loadVOLTAGE_DIVISIONS();
            });

            $("#ddlvoltdivision").change(function () {
                debugger;
                loadVOLTAGE_DISTRICT();
            });

            $("#ddlvoltdistrict").change(function () {
                debugger;
                loadVOLTAGE_TALUK();
            });

            $("#ddlvolttaluk").change(function () {
                debugger;
                loadVOLTAGE_STATIONS();
            });



            //   VOLATAGE(ZONE) DropDown   
            //function loadVOLTAGE_ZONES() {
            //    debugger;
            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetZones',
            //        contentType: 'application/json; charset=utf-8',
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltzone");
            //            $dropdown.empty().append('<option value="0">---Select ZONE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltzoneerror").text("Failed to load zones. Please try again.").show();
            //            console.error("An error occurred while loading zones: ", error);
            //        }
            //    });
            //}
            //loadVOLTAGE_ZONES();


            //   VOLATAGE(CIRCLE) DropDown   
            //function loadVOLTAGE_CIRCLE() {
            //    debugger;
            //    var voltzone = $('#ddlvoltzone').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GetCIRCLE_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ voltzone: voltzone }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltcircle");
            //            $dropdown.empty().append('<option value="0">---Select CIRCLE Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltcircleerror").text("Failed to load circles. Please try again.").show();
            //            console.error("An error occurred while loading circle: ", error);
            //        }
            //    });
            //}
            //loadVOLTAGE_CIRCLE();

            //// VOLATAGE(DIVISOIN) DropDown
            //function loadVOLTAGE_DIVISIONS() {
            //    debugger;
            //    var voltcircle = $('#ddlvoltcircle').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETDIVISION_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ voltcircle: voltcircle }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltdivision");
            //            $dropdown.empty().append('<option value="0">---Select DIVISOIN Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltdivisionerror").text("Failed to load divisions. Please try again.").show();
            //            console.error("An error occurred while loading divisions: ", error);
            //        }
            //    });
            //}
            //loadVOLTAGE_DIVISIONS();

            //// VOLATAGE(DISTRICT) DropDown
            //function loadVOLTAGE_DISTRICT() {
            //    debugger;
            //    var voltdivision = $('#ddlvoltdivision').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETDISTRICTS_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ voltdivision: voltdivision }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltdistrict");
            //            $dropdown.empty().append('<option value="0">---Select DISTRICT Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltdistricterror").text("Failed to load district. Please try again.").show();
            //            console.error("An error occurred while loading district: ", error);
            //        }
            //    });
            //}
            //loadVOLTAGE_DISTRICT();

            //// VOLATAGE(TALUK) DropDown
            //function loadVOLTAGE_TALUK() {
            //    debugger;
            //    var voltdistrict = $('#ddlvoltdistrict').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETTALUKS_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ voltdistrict: voltdistrict }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvolttaluk");
            //            $dropdown.empty().append('<option value="0">---Select TALUK Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvolttalukerror").text("Failed to load taluks. Please try again.").show();
            //            console.error("An error occurred while loading taluks: ", error);
            //        }
            //    });
            //}
            //loadVOLTAGE_TALUK();

            //// VOLATAGE(STATIONS) DropDown
            //function loadVOLTAGE_STATIONS() {
            //    debugger;
            //    var volttaluk = $('#ddlvolttaluk').val();

            //    $.ajax({
            //        type: 'POST',
            //        url: 'AddMasterStationDetails.aspx/GETSTATIONS_VOLT',
            //        contentType: 'application/json; charset=utf-8',
            //        data: JSON.stringify({ volttaluk: volttaluk }),
            //        dataType: 'json',
            //        success: function (response) {
            //            let zones = response.d; // 'd' contains the data returned
            //            let $dropdown = $("#ddlvoltstation");
            //            $dropdown.empty().append('<option value="0">---Select STATIONS Names---</option>');

            //            // Loop through the zones and populate the dropdown
            //            zones.forEach(function (zone) {
            //                let option = $("<option>").val(zone.ID).text(zone.Name);
            //                $dropdown.append(option);
            //            });
            //        },
            //        error: function (xhr, status, error) {
            //            $("#ddlvoltstationerrors").text("Failed to load stations. Please try again.").show();
            //            console.error("An error occurred while loading stations: ", error);
            //        }
            //    });
            //}
            //loadVOLTAGE_STATIONS();




            function savemethodCONSTI() {


                alert("NENU yake CLICK MADIDE");
                debugger;

                var voltname = $('#txtvoltage').val();
                var voltcode = $('#txtvoltagecode').val();
                //var voltcircle = $('#ddlvoltcircle').val();
                //var voltdivision = $('#ddlvoltdivision').val();
                //var voltdistrict = $('#ddlvoltdistrict').val();
                //var volttaluk = $('#ddlvolttaluk').val();
                //var voltstation = $('#ddlvoltstation').val();


                if (voltname == "" || voltname == undefined) {
                    $("#txtvoltageerror").show();
                    return;
                }
                else {
                    $("#txtvoltageerror").hide();
                }

                if (voltcode == "" || voltcode == undefined) {
                    $("#txtvoltagecodeerror").show();
                    return;
                }
                else {
                    $("#txtvoltagecodeerror").hide();
                }


                //if (voltzone == "" || voltzone == undefined || voltzone == "0") {
                //    $("#ddlvoltzoneerror").show();
                //    return;
                //}
                //else {
                //    $("#ddlvoltzoneerror").hide();
                //}

                //if (voltcircle == "" || voltcircle == undefined || voltcircle == "0") {
                //    $("#ddlvoltcircleerror").show();
                //    return;
                //}
                //else {
                //    $("#ddlvoltcircleerror").hide();
                //}

                //if (voltdivision == "" || voltdivision == undefined || voltdivision == "0") {
                //    $("#ddlvoltdivisionerror").show();
                //    return;
                //}
                //else {
                //    $("#ddlvoltdivisionerror").hide();
                //}

                //if (voltdistrict == "" || voltdistrict == undefined || voltdistrict == "0") {
                //    $("#ddlvoltdistricterror").show();
                //    return;
                //}
                //else {
                //    $("#ddlvoltdistricterror").hide();
                //}

                //if (volttaluk == "" || volttaluk == undefined || volttaluk == "0") {
                //    $("#ddlvolttalukerror").show();
                //    return;
                //}
                //else {
                //    $("#ddlvolttalukerror").hide();
                //}

                //if (voltstation == "" || voltstation == undefined || voltstation == "0") {
                //    $("#ddlvoltstationerror").show();
                //    return;
                //}
                //else {
                //    $("#ddlvoltstationerror").hide();
                //}


                debugger;
                return "success";
            }
            $("#btnvoltsave").on("click", function () {
                debugger;
                var status = savemethodCONSTI();
                if (status != "success") {
                    return;
                }

                var voltname = $('#txtvoltage').val();
                var voltcode = $('#txtvoltagecode').val();
                //var voltcircle = $('#ddlvoltcircle').val();
                //var voltdivision = $('#ddlvoltdivision').val();
                //var voltdistrict = $('#ddlvoltdistrict').val();
                //var volttaluk = $('#ddlvolttaluk').val();
                //var voltstation = $('#ddlvoltstation').val();


                $.ajax({

                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/SaveVOLTAGE',
                    data: JSON.stringify({
                        voltname: voltname, voltcode: voltcode
                    }),
                    success: function (response) {
                        debugger;


                        alert(response.d);  // Display success message
                        ClearVOLTAGE();

                        $("#TABLE_VOLTAGE").hide();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while saving data.");
                    }
                });

            })

            $("#btnvoltupdate").on("click", function () {
                alert("heeyyyyyy ...");

                var status = savemethodCONSTI();
                if (status != "success") {
                    return;
                }
                var voltname = $('#txtvoltage').val();
                var voltcode = $('#txtvoltagecode').val();
                //var voltcircle = $('#ddlvoltcircle').val();
                //var voltdivision = $('#ddlvoltdivision').val();
                //var voltdistrict = $('#ddlvoltdistrict').val();
                //var volttaluk = $('#ddlvolttaluk').val();
                //var voltstation = $('#ddlvoltstation').val();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/AddMasterStationDetails.aspx/UpdateVOLTAGE',
                    data: JSON.stringify({
                        voltname: voltname, voltcode: voltcode, id: id
                    }),
                    success: function (response) {
                        debugger;

                        alert(response.d);  // Display success message
                        ClearVOLTAGE();
                        $("#TABLE_VOLTAGE").hide();
                        $("#btnvoltupdate").hide();
                        $("#btnvoltsave").show();
                        $("#btnvoltview").show();
                    },
                    error: function (xhr, status, error) {
                        console.error("An error occurred: " + error);
                        alert("An error occurred while updating data.");
                    }
                });


            });

        });

    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="app-content">
        <div class="panel panel-inverse">
            <div class="panel-heading">
                <h4 class="panel-title">MASTER FORMS<b class="badge d-inline-flex align-items-center p-0 ms-1">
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
                                    <li class="nav-item"><a href="#nav-tab-1" data-bs-toggle="tab" class="nav-link active">Master ESCOMS</a></li>
                                    <li class="nav-item"><a href="#nav-tab-2" data-bs-toggle="tab" class="nav-link">Master ZONES</a></li>
                                    <li class="nav-item"><a href="#nav-tab-3" data-bs-toggle="tab" class="nav-link">Master CIRCLE</a></li>
                                    <li class="nav-item"><a href="#nav-tab-4" data-bs-toggle="tab" class="nav-link">Master DIVISION</a></li>
                                    <li class="nav-item"><a href="#nav-tab-5" data-bs-toggle="tab" class="nav-link">Master TLSS DIVISION</a></li>
                                    <li class="nav-item"><a href="#nav-tab-6" data-bs-toggle="tab" class="nav-link">Master MAJOR WORK DIVISION</a></li>
                                    <li class="nav-item"><a href="#nav-tab-7" data-bs-toggle="tab" class="nav-link">Master SUB DIVISION</a></li>
                                    <li class="nav-item"><a href="#nav-tab-8" data-bs-toggle="tab" class="nav-link">Master DISTRICT</a></li>
                                    <li class="nav-item"><a href="#nav-tab-9" data-bs-toggle="tab" class="nav-link">Master TALUK</a></li>
                                    <li class="nav-item"><a href="#nav-tab-10" data-bs-toggle="tab" class="nav-link">Master STATION</a></li>
                                    <li class="nav-item"><a href="#nav-tab-11" data-bs-toggle="tab" class="nav-link">Master CONSTITUENCY</a></li>
                                    <li class="nav-item"><a href="#nav-tab-12" data-bs-toggle="tab" class="nav-link">Master VOLTAGE_CLASS</a></li>
                                    <li class="nav-item next-button"><a href="#" data-click="next-tab" class="nav-link text-primary"><i class="fa fa-arrow-right"></i></a></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="tab-content">
                        <div id="loaderShow" class="app-loader" style="display: none">
                            <span class="spinner"></span>
                        </div>

                        <div class="tab-pane fade active show" id="nav-tab-1" role="tabpanel">
                            <fieldset>
                                <div class="row">

                                    <div class="col-3">
                                        <label class="form-label" for="txtescoms">ESCOMS NAME <span class="SpColor">*</span></label>
                                        <input id="txtescoms" class="form-control" placeholder="Enter escom name" />
                                        <span id="txtescomserror" style="color: red; display: none;">Please Enter a valid escom name.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtescofficer">OFFICER</label>
                                        <input id="txtescofficer" class="form-control" placeholder="Enter the Officer" />
                                        <span id="txtescofficererror" style="color: red; display: none;">Please Enter the valid Officer Name </span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtescmobile">MOBILE NO</label>
                                        <input id="txtescmobile" class="form-control" placeholder="Enter the Mobile Number" />
                                        <span id="txtescmobileerror" style="color: red; display: none;"></span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtescemail">E-MAIL</label>
                                        <input id="txtescemail" class="form-control" placeholder="Enter the E-mail" />
                                        <span id="txtescemailerror" style="color: red; display: none;"></span>
                                    </div>


                                    <div class="col-3">
                                        <label class="form-label" for="txtescfax">FAX</label>
                                        <input id="txtescfax" class="form-control" placeholder="Enter the Fax" />
                                        <span id="txtescfaxerror" style="color: red; display: none;"></span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtescphone">PHONE NO</label>
                                        <input id="txtescphone" class="form-control" placeholder="Enter Phone number" />
                                        <span id="txtescphoneerror" style="color: red; display: none;"></span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtescadress">ADDRESS</label>
                                        <input id="txtescadress" class="form-control" placeholder="Enter the Address" />
                                        <span id="txtescadresserror" style="color: red; display: none;">Please Enter Address </span>
                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btnSaveESCOM" class="btn btn-primary" type="button">Save</button>
                                    <button id="btnUpdateESCOM" class="btn btn-primary" type="button">Update</button>
                                    <button id="btnViewESCOM" class="btn btn-secondary" type="button">View</button>
                                </div>
                            </fieldset>
                        </div>

                        <div class="tab-pane fade" id="nav-tab-2">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txtzonesname">ZONE NAME <span class="SpColor">*</span></label>
                                        <input id="txtzonesname" class="form-control" placeholder="Enter Zone name" />
                                        <span id="txtzonesnameerrors" style="color: red; display: none;">Please Enter a valid ZONE NAME.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="ddlescomszonename">ESCOMS <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddlescomszonename">
                                            <option value="">--Select ESCOMS --</option>
                                        </select>
                                        <span id="ddlescomszonenameerrors" style="color: red; display: none;">Please Select the valid ESCOMS </span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtfirsmzone">FIRM NAME</label>
                                        <input id="txtfirsmzone" class="form-control" placeholder="Enter FIRM Name" />
                                        <span id="txtfirsmzoneerrors" style="color: red; display: none;">Please Enter a Firm Name</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtzoneofficer">OFFICER</label>
                                        <input id="txtzoneofficer" class="form-control" placeholder="Enter the Officer" />
                                        <span id="txtzoneofficererror" style="color: red; display: none;">Please Enter a Officer</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtzonemob">PHONE NO</label>
                                        <input id="txtzonemob" class="form-control" placeholder="Enter the PHONE Number" />
                                        <span id="txtzonemoberror" style="color: red; display: none;"></span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtzoneemail">E-MAIL</label>
                                        <input id="txtzoneemail" class="form-control" placeholder="Enter the E-Mail" />
                                        <span id="txtzoneemailerror" style="color: red; display: none;"></span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtzonefax">FAX</label>
                                        <input id="txtzonefax" class="form-control" placeholder="Enter the Fax" />
                                        <span id="txtzonefaxerror" style="color: red; display: none;"></span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtzonephone">MOBILE NO</label>
                                        <input id="txtzonephone" class="form-control" placeholder="Enter the MOBILE Number" />
                                        <span id="txtzonephoneerror" style="color: red; display: none;"></span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtzoneaddres">ADDRESS</label>
                                        <input id="txtzoneaddres" class="form-control" placeholder="Enter the address" />
                                        <span id="txtzoneaddreserror" style="color: red; display: none;">Please Enter Address </span>
                                    </div>


                                </div>

                                <div class="text-end">
                                    <button id="btnSaveZONE" class="btn btn-primary" type="button">Save</button>
                                    <button id="btnUpdateZONE" class="btn btn-primary" type="button">Update</button>
                                    <button id="btnViewZONE" class="btn btn-secondary" type="button">View</button>
                                </div>
                            </fieldset>
                        </div>

                        <div class="tab-pane fade" id="nav-tab-3">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="circlename">CIRCLE NAME <span class="SpColor">*</span> </label>
                                        <input id="txtcirclename" class="form-control" placeholder="Enter Circle name" />
                                        <span id="circlenameError" style="color: red; display: none;">Please select a valid Circle NAME.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="zone">ZONE <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddlzone">
                                            <option value="">--Select Zone Name--</option>
                                        </select>
                                        <span id="zoneError" style="color: red; display: none;">Please select a valid ZONE NAME.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="circleoff">CIRCLE OFFICER</label>
                                        <input id="txtcircleoff" class="form-control" placeholder="Enter Circle Officer" />
                                        <span id="circleofficer" style="color: red; display: none;">Please select a valid CIRCLE OFFICER.</span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="circlemobno">PHONE NO</label>
                                        <input id="txtcirclemobno" class="form-control" placeholder="Enter Phone Number" />
                                        <span id="circlemobno" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="circlemail">E-MAIL</label>
                                        <input id="txtcirclemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="circleemail" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="circlefax">FAX</label>
                                        <input id="txtcirclefax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="circlefax" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="circlephoneno">MOB NO</label>
                                        <input id="txtcirclephoneno" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="circlephno" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="circleadd">ADDRESS</label>
                                        <input id="txtcircleadd" class="form-control" placeholder="Enter Address" />
                                        <span id="circleadd" style="color: red; display: none;">Please select a valid CIRCLE ADDRESS.</span>

                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btnSaveCIR" class="btn btn-primary" type="button">Save</button>
                                    <button id="btnUpdateCIR" class="btn btn-primary" type="button">Update</button>
                                    <button id="btnViewCIR" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>


                        <div class="tab-pane fade" id="nav-tab-4">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txtdivisionname">DIVISION NAME <span class="SpColor">*</span></label>
                                        <input id="txtdivisionname" class="form-control" placeholder="Enter DIVISION name" />
                                        <span id="txtdivisionnameerror" style="color: red; display: none;">Please select a valid DIVISION NAME.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddldivisionzone">ZONE</label>
                                            <select class="form-select" id="ddldivisionzone">
                                                <option value="">--Select ZONE Name--</option>
                                            </select>
                                            <span id="ddldivisionzoneerror" style="color: red; display: none;">Please select a valid ZONE NAME.</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="ddldivisioncircle">CIRCLE <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddldivisioncircle">
                                            <option value="">--Select CIRCLE Name--</option>
                                        </select>
                                        <span id="ddldivisioncircleerror" style="color: red; display: none;">Please select a valid CIRCLE NAME.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtdivisionofficer">OFFICER </label>
                                        <input id="txtdivisionofficer" class="form-control" placeholder="Enter Circle Officer" />
                                        <span id="txtdivisionofficererror" style="color: red; display: none;">Please select a valid DIVISION OFFICER.</span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdivisionmob">PHONE NO</label>
                                        <input id="txtdivisionmob" class="form-control" placeholder="Enter Phone Number" />
                                        <span id="txtdivisionmoberrorbel" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdivisoinemail">E-MAIL</label>
                                        <input id="txtdivisoinemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="txtdivisoinemailerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdivisioinfax">FAX</label>
                                        <input id="txtdivisioinfax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="txtdivisioinfaxerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdivisoinphone">MOB NO</label>
                                        <input id="txtdivisoinphone" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="txtdivisoinphoneerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdivisionaddress">ADDRESS</label>
                                        <input id="txtdivisionaddress" class="form-control" placeholder="Enter Address" />
                                        <span id="txtdivisionaddresserror" style="color: red; display: none;">Please select a valid CIRCLE ADDRESS.</span>

                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btndivisionSave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btndivisioinUpdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btndivisioinView" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>


                        <div class="tab-pane fade" id="nav-tab-5">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txttlssdivisionname">TLSS DIVISION NAME <span class="SpColor">*</span></label>
                                        <input id="txttlssdivisionname" class="form-control" placeholder="Enter TLSS DIVISION Name" />
                                        <span id="txttlssdivisionnameerror" style="color: red; display: none;">Please select a valid TLSS DIVISION NAME.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddltlssdivisionzone">ZONE</label>
                                            <select class="form-select" id="ddltlssdivisionzone">
                                                <option value="">--Select ZONE Name--</option>
                                            </select>
                                            <span id="ddltlssdivisionzoneerror" style="color: red; display: none;">Please select a valid ZONE Name.</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="ddltlssdivisioncircle">CIRCLE <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddltlssdivisioncircle">
                                            <option value="">--Select CIRCLE Name--</option>
                                        </select>
                                        <span id="ddltlssdivisioncircleerror" style="color: red; display: none;">Please select a valid CIRCLE Name.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddltlssdivisiondiv">DIVISION</label>
                                            <select class="form-select" id="ddltlssdivisiondiv">
                                                <option value="">--Select DIVISION Name--</option>
                                            </select>
                                            <span id="ddltlssdivisiondiverror" style="color: red; display: none;">Please select a valid DIVISION Name.</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="txttlsssdivisionofficer">OFFICER </label>
                                        <input id="txttlsssdivisionofficer" class="form-control" placeholder="Enter TLSS DIVISION Officer" />
                                        <span id="txttlsssdivisionofficererror" style="color: red; display: none;">Please select a valid Officer.</span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttlssdivisionmob">PHONE NO</label>
                                        <input id="txttlssdivisionmob" class="form-control" placeholder="Enter the Phone Number" />
                                        <span id="txttlssdivisionmoberror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttlssdivisoinemail">E-MAIL</label>
                                        <input id="txttlssdivisoinemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="txttlssdivisoinemailerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttlssdivisioinfax">FAX</label>
                                        <input id="txttlssdivisioinfax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="txttlssdivisioinfaxerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttlssdivisoinphone">MOB NO</label>
                                        <input id="txttlssdivisoinphone" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="txttlssdivisoinphoneerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttlssdivisionaddress">ADDRESS</label>
                                        <input id="txttlssdivisionaddress" class="form-control" placeholder="Enter Address" />
                                        <span id="txttlssdivisionaddresserror" style="color: red; display: none;">Please select a valid Address.</span>

                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btntlssdivisionSave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btntlssdivisioinUpdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btntlssdivisioinView" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>


                        <div class="tab-pane fade" id="nav-tab-6">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txttmwdivisionname">MAJOR WORK DIVISION NAME <span class="SpColor">*</span></label>
                                        <input id="txttmwdivisionname" class="form-control" placeholder="Enter MW DIVISION Name" />
                                        <span id="txttmwdivisionnameerror" style="color: red; display: none;">Please select a valid MW DIVISION NAME.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddlmwdivisionzone">ZONE</label>
                                            <select class="form-select" id="ddlmwdivisionzone">
                                                <option value="">--Select ZONE Name--</option>
                                            </select>
                                            <span id="ddlmwdivisionzoneerror" style="color: red; display: none;">Please select a valid ZONE NAME.</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="ddlmwdivisioncircle">CIRCLE <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddlmwdivisioncircle">
                                            <option value="">--Select CIRCLE Name--</option>
                                        </select>
                                        <span id="ddlmwdivisioncircleerror" style="color: red; display: none;">Please select a valid CIRCLE NAME.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtmwdivisionofficer">OFFICER </label>
                                        <input id="txtmwdivisionofficer" class="form-control" placeholder="Enter MW DIVISION Officer" />
                                        <span id="txtmwdivisionofficererror" style="color: red; display: none;">Please select a valid MW DIVISION OFFICER.</span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttmwdivisionmob">PHONE NO</label>
                                        <input id="txttmwdivisionmob" class="form-control" placeholder="Enter the Phone Number" />
                                        <span id="txtmwdivisionmoberror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtmwdivisoinemail">E-MAIL</label>
                                        <input id="txtmwdivisoinemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="txtmwdivisoinemailerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttmwdivisioinfax">FAX</label>
                                        <input id="txttmwdivisioinfax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="txtmwdivisioinfaxerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtmwdivisoinphone">MOBILE NO</label>
                                        <input id="txtmwdivisoinphone" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="txtmwdivisoinphoneerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttmwdivisionaddress">ADDRESS</label>
                                        <input id="txttmwdivisionaddress" class="form-control" placeholder="Enter Address" />
                                        <span id="txtmwdivisionaddresserror" style="color: red; display: none;">Please select a valid MW DIVISION ADDRESS.</span>

                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btnmwdivisionSave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btnmwdivisioinUpdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btnmwdivisioinView" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>


                        <div class="tab-pane fade" id="nav-tab-7">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txtsubdiv">SUB DIVISION NAME <span class="SpColor">*</span></label>
                                        <input id="txtsubdiv" class="form-control" placeholder="Enter Sub Division Name" />
                                        <span id="txtsubdiverror" style="color: red; display: none;">Please select a valid Name.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddlsubzone">ZONE</label>
                                            <select class="form-select" id="ddlsubzone">
                                                <option value="">--Select ZONE Name--</option>
                                            </select>
                                            <span id="ddlsubzoneerror" style="color: red; display: none;">Please select a valid ZONE NAME.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddlsubcircle">CIRCLE</label>
                                            <select class="form-select" id="ddlsubcircle">
                                                <option value="">--Select CIRCLE Name--</option>
                                            </select>
                                            <span id="ddlsubcircleerror" style="color: red; display: none;">Please select a valid CIRCLE NAME.</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="ddlsubdivision">DIVISION <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddlsubdivision">
                                            <option value="">--Select DIVISION Name--</option>
                                        </select>
                                        <span id="ddlsubdivisionerror" style="color: red; display: none;">Please select a valid Division Name </span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtsubofficer">OFFICER </label>
                                        <input id="txtsubofficer" class="form-control" placeholder="Enter Sub Division Officer" />
                                        <span id="txtsubofficererror" style="color: red; display: none;">Please select a valid Sub Division Officer.</span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtsubmobno">PHONE NO</label>
                                        <input id="txtsubmobno" class="form-control" placeholder="Enter the Phone Number" />
                                        <span id="txtsubmobnoerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtsubemail">E-MAIL</label>
                                        <input id="txtsubemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="txtsubemailerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtsubfax">FAX</label>
                                        <input id="txtsubfax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="txtsubfaxerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtsubphone">MOBILE NO</label>
                                        <input id="txtsubphone" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="txtsubphoneerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtsubaddress">ADDRESS</label>
                                        <input id="txtsubaddress" class="form-control" placeholder="Enter Address" />
                                        <span id="txtsubaddresserror" style="color: red; display: none;">Please select a valid Address.</span>

                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btnsubsave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btnsubupdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btnsubview" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>


                        <div class="tab-pane fade" id="nav-tab-8">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txtdistname">DISTRICT NAME <span class="SpColor">*</span></label>
                                        <input id="txtdistname" class="form-control" placeholder="Enter DISTRICT Name" />
                                        <span id="txtdistnameerror" style="color: red; display: none;">Please select a Valid DISTRICT NAME.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="ddldistzone">ZONE <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddldistzone">
                                            <option value="">--Select ZONE Name--</option>
                                        </select>
                                        <span id="ddldistzoneerror" style="color: red; display: none;">Please select a valid ZONE NAME.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddldistcirc">CIRCLE</label>
                                            <select class="form-select" id="ddldistcirc">
                                                <option value="">--Select CIRCLE Name--</option>
                                            </select>
                                            <span id="ddldistcircerror" style="color: red; display: none;">Please select a valid CIRCLE NAME.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddldistdivi">DIVISION</label>
                                            <select class="form-select" id="ddldistdivi">
                                                <option value="">--Select DIVISION Name--</option>
                                            </select>
                                            <span id="ddldistdivierror" style="color: red; display: none;">Please select a valid DIVISION NAME.</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="txtdistoffi">OFFICER </label>
                                        <input id="txtdistoffi" class="form-control" placeholder="Enter SUB DIVISION Officer" />
                                        <span id="txtdistoffierror" style="color: red; display: none;">Please select a valid DISTRICT OFFICER.</span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdistmob">PHONE NO</label>
                                        <input id="txtdistmob" class="form-control" placeholder="Enter Phone Number" />
                                        <span id="txtdistmoberror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdistemail">E-MAIL</label>
                                        <input id="txtdistemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="txtdistemailerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdistfax">FAX</label>
                                        <input id="txtdistfax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="txtdistfaxerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdistphone">MOB NO</label>
                                        <input id="txtdistphone" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="txtdistphoneerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtdistaddre">ADDRESS</label>
                                        <input id="txtdistaddre" class="form-control" placeholder="Enter Address" />
                                        <span id="txtdistaddreerror" style="color: red; display: none;">Please select a valid DISTRICT ADDRESS.</span>

                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btndistsave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btndistupdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btndistview" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>

                        <div class="tab-pane fade" id="nav-tab-9">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txttaluk">TALUK NAME <span class="SpColor">*</span></label>
                                        <input id="txttaluk" class="form-control" placeholder="Enter Taluk Name" />
                                        <span id="txttalukerror" style="color: red; display: none;">Please select a Valid Taluk Name.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="ddltalukdist">DISTRICT <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddltalukdist">
                                            <option value="">--Select District Name--</option>
                                        </select>
                                        <span id="ddltalukdisterror" style="color: red; display: none;">Please select a valid District Name.</span>
                                    </div>


                                    <div class="col-3">
                                        <label class="form-label" for="txttalukoffi">OFFICER </label>
                                        <input id="txttalukoffi" class="form-control" placeholder="Enter Taluk Officer" />
                                        <span id="txttalukoffierror" style="color: red; display: none;">Please select a valid Taluk Officer.</span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttalukmob">PHONE NO</label>
                                        <input id="txttalukmob" class="form-control" placeholder="Please Enter Phone Number" />
                                        <span id="txttalukmoberror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttalukemail">E-MAIL</label>
                                        <input id="txttalukemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="txttalukemailerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttalukfax">FAX</label>
                                        <input id="txttalukfax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="txttalukfaxerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttalukphone">MOBILE NO</label>
                                        <input id="txttalukphone" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="txttalukphoneerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txttalukaddre">ADDRESS</label>
                                        <input id="txttalukaddre" class="form-control" placeholder="Enter Address" />
                                        <span id="txttalukaddreerror" style="color: red; display: none;">Please select a valid TALUK ADDRESS.</span>

                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btntaluksave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btntalukpdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btntalukview" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>

                        <div class="tab-pane fade" id="nav-tab-10">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txtstnname">STATION NAME <span class="SpColor">*</span></label>
                                        <input id="txtstnname" class="form-control" placeholder="Enter Station Name" />
                                        <span id="txtstnnameerror" style="color: red; display: none;">Please select a Valid Station Name.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddlstnzone">ZONE</label>
                                            <select class="form-select" id="ddlstnzone">
                                                <option value="">--Select ZONE Name--</option>
                                            </select>
                                            <span id="ddlstnzoneerror" style="color: red; display: none;">Please select a valid Zone Name.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddlstncirc">CIRCLE</label>
                                            <select class="form-select" id="ddlstncirc">
                                                <option value="">--Select CIRCLE Name--</option>
                                            </select>
                                            <span id="ddlstncircerror" style="color: red; display: none;">Please select a valid CIRCLE NAME.</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="ddlstndivi">DIVISION <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddlstndivi">
                                            <option value="">--Select DIVISION Name--</option>
                                        </select>
                                        <span id="ddlstndivierror" style="color: red; display: none;">Please select a valid Division Name.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddlstndist">DISTRICT</label>
                                            <select class="form-select" id="ddlstndist">
                                                <option value="">--Select DISTRICT Name--</option>
                                            </select>
                                            <span id="ddlstndisterror" style="color: red; display: none;">Please select a valid DISTRICT NAME.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddlstntaluk">TALUK</label>
                                            <select class="form-select" id="ddlstntaluk">
                                                <option value="">--Select TALUK Name--</option>
                                            </select>
                                            <span id="ddlstntalukerror" style="color: red; display: none;">Please select a valid TALUK NAME.</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="txtstndateofcomm">STATION DATE 0F COMMISSION <span class="SpColor">*</span></label>
                                        <div class="input-group">
                                            <input type="text" id="txtstndateofcomm" class="form-control datepicker-default" placeholder="Select Date of Commission" data-date-format="dd-mm-yyyy">
                                            <span class="input-group-text clear-icon">
                                                <i class="fa fa-times"></i>
                                            </span>
                                        </div>
                                        <span id="txtstndateofcommerror" style="color: red; display: none;">Please Select a Date Of Commission</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtstnvoltid">VOLTAGE CLASS <span class="SpColor">*</span></label>
                                        <select class="form-select" id="txtstnvoltid">
                                            <option value="">--SELECT VOLTAGE CLASS--</option>
                                        </select>
                                        <span id="txtstnvoltiderror" style="color: red; display: none;">Please Select the Voltage Class.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="txtstnvoltid">VOLTAGE CLASS <span class="SpColor">*</span></label>
                                            <input id="txtstnvoltid" class="form-control" placeholder="Enter the Voltage Class" />
                                            <span id="txtstnvoltiderror" style="color: red; display: none;">Please Enter the Voltage Class</span>
                                        </div>--%>

                                    <div class="col-3">
                                        <label class="form-label" for="txtstnTracapacity">TRANSFORMER CAPACITY IN MVA <span class="SpColor">*</span></label>
                                        <input id="txtstnTracapacity" class="form-control" placeholder="Enter the Transformer Capacity in MVA" />
                                        <span id="txtstnTracapacityerror" style="color: red; display: none;">Please Enter Transformer Capacity </span>
                                    </div>


                                    <div class="col-3">
                                        <label class="form-label" for="txtstnoffi">OFFICER </label>
                                        <input id="txtstnoffi" class="form-control" placeholder="Enter Station Officer" />
                                        <span id="txtstnoffierror" style="color: red; display: none;">Please select a Valid Stattoin Officer.</span>

                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtstnmob">PHONE NO</label>
                                        <input id="txtstnmob" class="form-control" placeholder="Enter the Phone Number" />
                                        <span id="txtstnmoberror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtstnemail">E-MAIL</label>
                                        <input id="txtstnemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="txtstnemailerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtstnfax">FAX</label>
                                        <input id="txtstnfax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="txtstnfaxerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtstnphone">MOBILE NO</label>
                                        <input id="txtstnphone" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="txtstnphoneerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtstnaddre">ADDRESS</label>
                                        <input id="txtstnaddre" class="form-control" placeholder="Enter Address" />
                                        <span id="txtstnaddreerror" style="color: red; display: none;">Please Select a valid Station Address</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtstnlatitude">LATITUDE</label>
                                        <input id="txtstnlatitude" class="form-control" placeholder="Enter the Latitude" />
                                        <span id="txtstnlatitudeerror" style="color: red; display: none;">Please Select a valid Latitude</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtstnlongitude">LONGITUDE</label>
                                        <input id="txtstnlongitude" class="form-control" placeholder="Enter the Longitude" />
                                        <span id="txtstnlongitudeerror" style="color: red; display: none;">Please Select a valid Longitude</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="ddlstnbelongsto">BELONGS TO  <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddlstnbelongsto">
                                            <option value="0">--Select Stations Name--</option>
                                            <option value="1">KPTCL</option>
                                            <option value="2">PGCIL</option>
                                            <option value="3">ESCOM</option>
                                            <option value="4">OTHERS</option>
                                        </select>
                                        <span id="ddlstnbelongstoerror" style="color: red; display: none;">Please select a valid Stations Belongs To.</span>
                                    </div>


                                </div>

                                <div class="text-end">
                                    <button id="btnstnsave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btnstnupdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btnstnview" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>


                        <div class="tab-pane fade" id="nav-tab-11">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txtconsti">CONSTITUENCY NAME <span class="SpColor">*</span></label>
                                        <input id="txtconsti" class="form-control" placeholder="Enter Constituency Name" />
                                        <span id="txtconstierror" style="color: red; display: none;">Please select a Valid Constituency Name.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="ddlconstidist">DISTRICT <span class="SpColor">*</span></label>
                                        <select class="form-select" id="ddlconstidist">
                                            <option value="">--Select DISTRICT Name--</option>
                                        </select>
                                        <span id="ddlconstidisterror" style="color: red; display: none;">Please select a valid District Name.</span>
                                    </div>


                                    <div class="col-3">
                                        <label class="form-label" for="txttconstoffi">OFFICER </label>
                                        <input id="txttconstoffi" class="form-control" placeholder="Enter Officer Name" />
                                        <span id="txttconstoffierror" style="color: red; display: none;">Please select a valid Officer .</span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtconstimob">PHONE NO</label>
                                        <input id="txtconstimob" class="form-control" placeholder="Enter the Phone Number" />
                                        <span id="txtconstimoberror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtconstiemail">E-MAIL</label>
                                        <input id="txtconstiemail" class="form-control" placeholder="xyz@gmail.com" />
                                        <span id="txtconstiemaierror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtconstifax">FAX</label>
                                        <input id="txtconstifax" class="form-control" placeholder="Enter Fax Number" />
                                        <span id="txtconstifaxerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtconstiphone">MOB NO</label>
                                        <input id="txtconstiphone" class="form-control" placeholder="Enter Mobile Number" />
                                        <span id="txtconstiphoneerror" style="color: red; display: none;"></span>

                                    </div>
                                    <div class="col-3">
                                        <label class="form-label" for="txtconstiaddre">ADDRESS</label>
                                        <input id="txtconstiaddre" class="form-control" placeholder="Enter Address" />
                                        <span id="txtconstiaddreerror" style="color: red; display: none;">Please select a valid Address.</span>
                                    </div>
                                </div>

                                <div class="text-end">
                                    <button id="btnconstisave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btnconstiupdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btnconstiview" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>


                        <div class="tab-pane fade" id="nav-tab-12">
                            <fieldset>
                                <div class="row mb-3">

                                    <div class="col-3">
                                        <label class="form-label" for="txtvoltage">VOLTAGE CLASS NAME <span class="SpColor">*</span></label>
                                        <input id="txtvoltage" class="form-control" placeholder="Enter Voltage Class Name" />
                                        <span id="txtvoltageerror" style="color: red; display: none;">Please select a Valid Voltage Name.</span>
                                    </div>

                                    <div class="col-3">
                                        <label class="form-label" for="txtvoltagecode">VOLTAGE CODE <span class="SpColor">*</span></label>
                                        <input id="txtvoltagecode" class="form-control" placeholder="Enter Voltage Code" />
                                        <span id="txtvoltagecodeerror" style="color: red; display: none;">Please select a Valid Voltage Code.</span>
                                    </div>

                                    <%--<div class="col-3">
                                            <label class="form-label" for="ddlvoltzone">ZONE</label>
                                            <select class="form-select" id="ddlvoltzone">
                                                <option value="">--Select ZONE Name--</option>
                                            </select>
                                            <span id="ddlvoltzoneerror" style="color: red; display: none;">Please select a valid DISTRICT NAME.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddlvoltcircle">CIRCLE</label>
                                            <select class="form-select" id="ddlvoltcircle">
                                                <option value="">--Select CIRCLE Name--</option>
                                            </select>
                                            <span id="ddlvoltcircleerror" style="color: red; display: none;">Please select a valid CIRCLE NAME.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddlvoltdivision">DIVISION</label>
                                            <select class="form-select" id="ddlvoltdivision">
                                                <option value="">--Select DIVISION Name--</option>
                                            </select>
                                            <span id="ddlvoltdivisionerror" style="color: red; display: none;">Please select a valid DIVISION NAME.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddlvoltdistrict">DISTRICT</label>
                                            <select class="form-select" id="ddlvoltdistrict">
                                                <option value="">--Select DISTRICT Name--</option>
                                            </select>
                                            <span id="ddlvoltdistricterror" style="color: red; display: none;">Please select a valid DISTRICT NAME.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddlvolttaluk">TALUK</label>
                                            <select class="form-select" id="ddlvolttaluk">
                                                <option value="">--Select TALUK Name--</option>
                                            </select>
                                            <span id="ddlvolttalukerror" style="color: red; display: none;">Please select a valid TALUK NAME.</span>
                                        </div>

                                        <div class="col-3">
                                            <label class="form-label" for="ddlvoltstation">STATION</label>
                                            <select class="form-select" id="ddlvoltstation">
                                                <option value="">--Select STATION Name--</option>
                                            </select>
                                            <span id="ddlvoltstationerror" style="color: red; display: none;">Please select a valid STATION NAME.</span>
                                        </div>--%>
                                </div>

                                <div class="text-end">
                                    <button id="btnvoltsave" type="button" class="btn btn-primary">Save</button>
                                    <button id="btnvoltupdate" class="btn btn-primary" type="button">Update</button>
                                    <button id="btnvoltview" class="btn btn-secondary" type="button">View</button>
                                </div>

                            </fieldset>
                        </div>
                    </div>
                </div>
            </div>
            <div class="panel-body">
                <div id="TABLE_ESCOMS" style="display: none">
                    <table id="tblESCOMS" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">ESCOM  ID</th>
                                <th class="table-active">ESCOME NAMES</th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="tblBODY1">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div id="TABLE_ZONE" style="display: none">
                    <table id="tblZONE" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">ZONE ID</th>
                                <th class="table-active">ZONE NAMES </th>
                                <th class="table-active">ESCOM </th>
                                <th class="table-active">ESCOM NAME </th>
                                <th class="table-active">FIRM NAME</th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyZONE">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div id="TABLE_CIR" style="display: none">
                    <table id="tblCIRCLE" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">CIRCLE ID</th>
                                <th class="table-active">CIRCLE NAMES</th>
                                <th class="table-active">ZONE </th>
                                <th class="table-active">ZONE NAMES </th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyCIR">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_DIVISION">
                    <table id="tblDIVISION" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">DIVISION NAMES</th>
                                <th class="table-active">CIRCLE </th>
                                <th class="table-active">CIRCLE NAMES</th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyDIVI">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_TLSSDIVISION">
                    <table id="tblTLSSDIVISION" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">TLSS DIVISION NAMES</th>
                                <th class="table-active">CIRCLE </th>
                                <th class="table-active">CIRCLE NAMES</th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyTLSSDIVISION">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_MWDIVISION">
                    <table id="tblMWDIVISION" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">MW DIVISION NAMES</th>
                                <th class="table-active">CIRCLE </th>
                                <th class="table-active">CIRCLE NAMES</th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyMWDIVISION">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_SUBDIVISION">
                    <table id="tblSUBDIVISION" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">SUB DIVISION NAMES</th>
                                <th class="table-active">DIVISION </th>
                                <th class="table-active">DIVISION NAME</th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodySUBDIVISION">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_DISTRICT">
                    <table id="tblDISTRICT" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">DISTRICT NAMES</th>
                                <th class="table-active">ZONE </th>
                                <th class="table-active">ZONE NAMES </th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyDISTRICT">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_TALUK">
                    <table id="tblTALUK" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">TALUK NAMES</th>
                                <th class="table-active">DISTRICT</th>
                                <th class="table-active">DISTRICT NAME</th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyTALUK">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_STATION">
                    <table id="tblSTATION" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">STATION NAMES</th>
                                <th class="table-active">DIVISION </th>
                                <th class="table-active">DIVISION NAME </th>
                                <th class="table-active">STATION DATE 0F COMMISSION </th>
                                <th class="table-active">VOLTAGE ID </th>
                                <th class="table-active">VOLTAGE </th>
                                <th class="table-active">TRANSFORMER CAPACITY IN MVA </th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">LATITUDE</th>
                                <th class="table-active">LONGITUDE</th>
                                <th class="table-active">BELONGS TO</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodySTATION">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_CONSTITUENCY">
                    <table id="tblCONSTITUENCY" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">CONSTITUENCY NAMES</th>
                                <th class="table-active">DISTRICT </th>
                                <th class="table-active">DISTRICT NAME</th>
                                <th class="table-active">OFFICER</th>
                                <th class="table-active">PHONE NUMBER</th>
                                <th class="table-active">EMAIL</th>
                                <th class="table-active">FAX</th>
                                <th class="table-active">MOB NUMBER</th>
                                <th class="table-active">ADDRESS</th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyCONSTITUENCY">
                            <!-- Dynamic table rows go here -->

                        </tbody>
                    </table>
                </div>

                <div style="display: none" id="TABLE_VOLTAGE">
                    <table id="tblVOLTAGE" width="100%" class="table table-striped table-bordered align-middle text-nowrap">
                        <thead>
                            <tr>
                                <th class="table-active">ACTIONS</th>
                                <th class="table-active">SLNO</th>
                                <th class="table-active">VOLATGE CLASS NAMES</th>
                                <th class="table-active">VOLATGE CODE </th>
                                <th class="table-active">Added By</th>
                                <th class="table-active">Added On</th>
                            </tr>
                        </thead>
                        <tbody id="bodyVOLTAGE">
                            <!-- Dynamic table rows go here -->
                        </tbody>
                    </table>
                </div>


            </div>
        </div>
    </div>

</asp:Content>

