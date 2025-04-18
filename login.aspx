<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <title>Login</title>
    <meta content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" name="viewport" />
    <meta content="" name="description" />
    <meta content="" name="author" />
    <script src="assets/js/dist-sweetalert.min.js"></script>
    <link href="assets/css/vendor.min.css" rel="stylesheet" />
    <link href="assets/css/app.min.css" rel="stylesheet" />
    <script src="assets/js/jquery/jquery.min.js"></script>
    <link href="assets/css/Site.css" rel="stylesheet" />


    <link href="assets/css/font-bootstrap-icons.css" rel="stylesheet">
    <link href="assets/css/css-simple-line-icons.css" rel="stylesheet">
    <%--    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>--%>


    <script>
        $(document).ready(function () {
            //function startVoiceRecognition() {
            //    debugger;
            //    //if (!('SpeechRecognition' in window || 'webkitSpeechRecognition' in window)) {
            //    //    alert('Your browser does not support speech recognition. Please use a supported browser like Chrome or Edge.');
            //    //    return;
            //    //}

            //    //const recognition = new (window.SpeechRecognition || window.webkitSpeechRecognition)();
            //    //recognition.lang = 'en-US';
            //    //recognition.interimResults = false;
            //    //recognition.maxAlternatives = 1;

            //    //recognition.start();

            //    //recognition.onresult = function (event) {
            //    //    const spokenText = event.results[0][0].transcript;
            //    //    document.getElementById('lblEmpID').value = spokenText;
            //    //};

            //    //recognition.onerror = function (event) {
            //    //    console.error('Speech recognition error:', event.error);
            //    //};

            //    //recognition.onspeechend = function () {
            //    //    recognition.stop();
            //    //};
            //}

            $("#btnMic1").click(function () {
                debugger;
                if (!('SpeechRecognition' in window || 'webkitSpeechRecognition' in window)) {
                    alert('Your browser does not support speech recognition. Please use a supported browser like Chrome or Edge.');
                    return;
                }

                const recognition = new (window.SpeechRecognition || window.webkitSpeechRecognition)();
                recognition.lang = 'en-US';
                recognition.interimResults = false;
                recognition.maxAlternatives = 1;

                recognition.start();

                recognition.onresult = function (event) {
                    const spokenText = event.results[0][0].transcript;
                    document.getElementById('txtEmpID').value = spokenText;
                };

                recognition.onerror = function (event) {
                    console.error('Speech recognition error:', event.error);
                };

                recognition.onspeechend = function () {
                    recognition.stop();
                };
            });
            let text = `KARNATAKA POWER TRANSMISSION CORPORATION LIMITED
METER DATA ACQUISITION SYSTEM (MDAS)`;

            let container = document.getElementById("animated-header");
            container.innerHTML = ""; // Clear existing text

            text.split("").forEach((char, index) => {
                let span = document.createElement("span");

                if (char === "\n") {
                    container.appendChild(document.createElement("br"));
                } else {
                    span.innerHTML = char === " " ? "&nbsp;" : char;
                    span.classList.add("animated-letter");
                    span.style.animationDelay = `${index * 0.03}s`;
                    container.appendChild(span);
                }
            });



            $('#txtEmpID').on('input', function () {
                var userName = $(this).val().trim();
                if (userName !== "") {
                    $('#lblEmpID').hide();
                }
            });
            $('#txtEmpPassword').on('input', function () {
                var password = $(this).val().trim();
                if (password !== "") {
                    $('#lblEmpPassword').hide();
                }
            });
            $('#txtVendorID').on('input', function () {
                var vendorID = $(this).val().trim();
                if (vendorID !== "") {
                    $('#lblVendorID').hide();
                }
            });
            $('#txtVendorPassword').on('input', function () {
                var vendorPassword = $(this).val().trim();
                if (vendorPassword !== "") {
                    $('#lblVendorPassword').hide();
                }
            });
            $('#txtUser_Name').on('input', function () {
                var userName = $(this).val().trim();
                if (userName !== "") {
                    $('#lblUserEmail').hide();
                }
            });
            $('button[type="reset"]').click(function () {
                $('#lblVendorID').hide();
                $('#lblVendorPassword').hide();
                $('#lblEmpID').hide();
                $('#lblEmpPassword').hide();
            });
            $('#btnEmployeeLogin').click(function () {
                $("#loaderShow").show();
                var userName = $('#txtEmpID').val().trim();
                var password = $('#txtEmpPassword').val().trim();
                var flag = "First";
                var lblEmpID = $('#lblEmpID');
                var lblEmpPassword = $('#lblEmpPassword');
                var isValid = true;
                lblEmpID.toggle(userName === "");
                lblEmpPassword.toggle(password === "");
                if (!isValid) return;

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/login.aspx/btnOfficerLogin',
                    data: JSON.stringify({ userName, password, flag }),
                    success: function (response) {
                        if (response.d === "Y") {
                            window.location.href = 'Home.aspx';
                        } else if (response.d === "EXISTS") {
                            swal({
                                title: 'Are you sure?',
                                text: 'A session already exists. Do you want to log out and continue?',
                                icon: 'warning',
                                buttons: {
                                    confirm: {
                                        text: 'Yes',
                                        value: true,
                                        visible: true,
                                        className: 'btn btn-primary',
                                        closeModal: true
                                    },
                                    cancel: {
                                        text: 'Cancel',
                                        value: null,
                                        visible: true,
                                        className: 'btn btn-default',
                                        closeModal: true,
                                    }
                                }
                            }).then((result) => {
                                if (result) {
                                    const flag = "Second";
                                    $.ajax({
                                        type: 'post',
                                        dataType: 'json',
                                        contentType: 'application/json;charset=utf-8',
                                        url: '/login.aspx/btnOfficerLogin',
                                        data: JSON.stringify({ userName, password, flag }),
                                        success: function (data) {
                                            if (data.d === "Y") {
                                                window.location.href = 'Home.aspx';
                                            }
                                        }
                                    });
                                }
                            });
                        } else {
                            swal({ title: 'Warning', text: response.d, icon: 'warning' });
                        }
                    },
                    error: function () {
                        swal({ title: 'Error', text: 'Login failed. Try again.', icon: 'error' });
                    }
                });
            });

            $('#btnIPPLogin').click(function () {
                $("#loaderShow").show();
                var userName = $('#txtVendorID').val().trim();
                var password = $('#txtVendorPassword').val().trim();
                var flag = "First";
                var lblVendorID = $('#lblVendorID');
                var lblVendorPassword = $('#lblVendorPassword');
                var isValid = true;
                lblVendorID.toggle(userName === "");
                lblVendorPassword.toggle(password === "");
                if (!isValid) return;

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/login.aspx/btnIppLogin',
                    data: JSON.stringify({ userName, password, flag }),
                    success: function (response) {
                        if (response.d === "Y") {
                            window.location.href = 'Home.aspx';
                        } else if (response.d === "EXISTS") {
                            swal({
                                title: 'Are you sure?',
                                text: 'A session already exists. Do you want to log out and continue?',
                                icon: 'warning',
                                buttons: {
                                    confirm: {
                                        text: 'Yes',
                                        value: true,
                                        visible: true,
                                        className: 'btn btn-primary',
                                        closeModal: true
                                    },
                                    cancel: {
                                        text: 'Cancel',
                                        value: null,
                                        visible: true,
                                        className: 'btn btn-default',
                                        closeModal: true,
                                    }
                                }
                            }).then((result) => {
                                if (result) {
                                    const flag = "Second";
                                    $.ajax({
                                        type: 'post',
                                        dataType: 'json',
                                        contentType: 'application/json;charset=utf-8',
                                        url: '/login.aspx/btnIppLogin',
                                        data: JSON.stringify({ userName, password, flag }),
                                        success: function (data) {
                                            if (data.d === "Y") {
                                                window.location.href = 'Home.aspx';
                                            }
                                        }
                                    });
                                }
                            });

                        } else {
                            swal({ title: 'Warning', text: response.d, icon: 'warning' });
                        }
                    },
                    error: function () {
                        swal({ title: 'Error', text: 'Login failed. Try again.', icon: 'error' });
                    }
                });
            });
            $('#btnSubmit').click(function () {
                var activeTabTexts = $("#myTabjustified .nav-link.active").text();
                var userName = $('#txtUser_Name').val();
                var lblUserEmail = $('#lblUserEmail');
                var isValid = true;
                if (userName === "") {
                    lblUserEmail.show();
                    isValid = false;
                } else {
                    lblUserEmail.hide();
                }
                if (!isValid) return;
                $("#loaderShow").show();

                $.ajax({
                    type: 'post',
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    url: '/login.aspx/btnSubmit',
                    data: JSON.stringify({ userName: userName, activeTabTexts: activeTabTexts }),
                    async: true,
                    success: function (data, textStatus, jqXHR) {
                        if (data.d != "") {
                            if (data.d == "Y") {
                                swal({ title: "Password sent to registered Email Please Check your Mail...!!!", icon: 'success', timer: null }).then(() => location.reload());
                            }
                            else {
                                swal({ title: "User Name or Email ID not Present", icon: 'warning', timer: null }).then((value) => { if (value) swal.close(); });
                            }
                        }
                        else {

                        }
                        $('#txtUser_Name').val("");
                        $("#loaderShow").hide();
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                        alert("An error occurred: " + textStatus);
                        $("#loaderShow").hide();
                    }
                });
            });


        });
    </script>
    <style>
        /*.col-md-12 {
            margin-top: 4%;
        }*/

        .DivRegister {
            text-align: initial;
        }

        .modal-title {
            font-weight: bold;
            font-size: 19px;
        }

        a, .a {
            font-size: 14px;
            color: #4154f1;
            text-decoration: none;
        }

        .card-header {
            text-transform: uppercase;
        }

        .card-header, .card-footer {
            text-align: center;
            font-weight: bold;
            border-color: #ebeef4;
            background-color: #e2e3e5;
            color: #2e3846;
            padding: 10px;
        }

        .errormsg {
            font-size: 14px;
            color: red;
        }

        .btn-secondary {
            width: 48%;
        }

        .btn-primary {
            width: 48%;
            background-color: #4154f1;
            border: 1px solid #4154f1;
        }

        .card-body {
            padding: 6px 20px 20px 20px;
        }

        body {
            background-image: url("assets/images/mdasNewimg.jpg");
            background-size: cover; /* Makes sure the image covers the entire container */
            background-repeat: no-repeat; /* Prevents the image from repeating */
            background-position: center center; /* Centers the image */
            background-attachment: fixed;
        }

        /*      .transparent-card {
            background-color: rgba(255, 255, 255, 0.5);
            border: 2px solid white;
        }

            .transparent-card .card-header {
                background-color: #fff;
            }*/
        .transparent-card {
            background-color: rgb(156 156 156 / 77%);
            border: 0px solid white;
        }

            .transparent-card .card-header {
                background-color: #2f4f6f;
                color: white;
            }

        .nav-tabs .nav-item.show .nav-link, .nav-tabs .nav-link.active {
            color: #fafbfc;
            background-color: #2f4f6f;
            border-color: var(--bs-nav-tabs-link-active-border-color);
        }

        .nav-link {
            color: rgb(32 37 42 / 88%);
        }

        .cc {
            margin-left: 859px;
            margin-top: 60px;
        }
        /*
        #dd {
            background-color: rgb(2 2 40 / 50%) !important;
            opacity: 0;
            animation: fadeInUp 2s ease-in-out forwards;
            animation-delay: 0.5s;
        }*/
        .animated-letter {
            opacity: 0;
            display: inline-block;
            animation: fadeIn 0.5s forwards;
            position: relative;
            color: white;
            text-shadow: 1px 1px 2px black, 0 0 25px blue, 0 0 5px darkblue;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                top: 0px;
            }

            to {
                opacity: 1;
                top: 0px;
            }
        }
    </style>
</head>
<body>
    <center>
        <form id="form1" runat="server">
            <asp:HiddenField ID="hfActiveTab" runat="server" />
            <br />

            <%-- <div class="row">
                <pre><h1 id="dd" class="text-white fs-40px bg-blue animated-header">KARNATAKA POWER TRANSMISSION CORPORATION LIMITED
METER DATA ACQUISITION SYSTEM(MDAS)</h1></pre>
            </div>--%>
            <div class="row text-center">
                <pre><h1 id="animated-header" class="text-white fs-40px"></h1></pre>
            </div>

            <div class="col-md-12">
                <div class="col-md-4.5">
                </div>
                <div class="col-md-3 cc">
                    <div class="card transparent-card">
                        <h5 class="card-header">Master Login</h5>
                        <div class="card-body">
                            <ul class="nav nav-tabs d-flex mb-2" id="myTabjustified" role="tablist">
                                <li class="nav-item flex-fill" role="presentation">
                                    <button class="nav-link w-100 active" id="Officer-tab" data-bs-toggle="tab" data-bs-target="#Officer-justified" type="button" role="tab" aria-controls="Officer" aria-selected="false">Officer</button>
                                </li>
                                <li class="nav-item flex-fill" role="presentation">
                                    <button class="nav-link w-100" id="IPP-tab" data-bs-toggle="tab" data-bs-target="#IPP-justified" type="button" role="tab" aria-controls="IPP" aria-selected="true">IPP</button>
                                </li>
                            </ul>
                            <div class="tab-content" id="myTabjustifiedContent">
                                <div class="tab-pane fade show active" id="Officer-justified" role="tabpanel" aria-labelledby="Officer-tab">
                                    <div class="col-md-12 mb-2">
                                        <div class="col-md-12 DivRegister mb-2">
                                            <input class="form-control" type="text" id="txtEmpID" placeholder="User Name">
                                            <label for="txtEmpID" id="lblEmpID" style="display: none; font-size: 14px; color: red;"><b>Please enter Name</b></label>
                                            <button type="button" class="icon-microphone" id="btnMic1">
                                            </button>
                                        </div>
                                        <div class="col-md-12 DivRegister mb-2">
                                            <input class="form-control" type="password" id="txtEmpPassword" placeholder="Password">
                                            <label for="txtEmpPassword" id="lblEmpPassword" style="display: none; font-size: 14px; color: red;"><b>Please enter Password</b></label>
                                        </div>
                                        <div class="col-md-12 mb-2">
                                            <div class="text-center">
                                                <button id="btnEmployeeLogin" type="button" class="btn btn-primary">Log In</button>
                                                <button type="reset" class="btn btn-secondary">Reset</button>
                                            </div>
                                        </div>
                                        <div class="col-md-12 text-start mb-2">
                                            <div class="credits">
                                                <a href="#" data-bs-toggle="modal" class="text-white" data-bs-target="#ForgotPasswordOfficer">Forgot Password?</a>
                                                <a href="#" data-bs-toggle="modal" class="text-white" data-bs-target="#MyMode">Need Help?</a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="tab-pane fade" id="IPP-justified" role="tabpanel" aria-labelledby="IPP-tab">
                                    <div class="col-md-12 mb-2">
                                        <div class="col-md-12 DivRegister mb-2">
                                            <input class="form-control" type="text" id="txtVendorID" placeholder="User Name" />
                                            <button type="button" id="btnMic" class="icon-microphone">
                                                <i class="fas fa-microphone"></i>
                                            </button>
                                            <label for="txtVendorID" id="lblVendorID" style="display: none; font-size: 14px; color: red;"><b>Please enter Name</b></label>

                                        </div>
                                        <div class="col-md-12 DivRegister mb-2">
                                            <input class="form-control" type="password" id="txtVendorPassword" placeholder="Password">
                                            <label for="txtVendorPassword" id="lblVendorPassword" style="display: none; font-size: 14px; color: red;"><b>Please enter Password</b></label>
                                        </div>
                                        <div class="col-md-12 mb-2">
                                            <div class="text-center">
                                                <button id="btnIPPLogin" type="button" class="btn btn-primary">Log In</button>
                                                <button type="reset" class="btn btn-secondary">Reset</button>
                                            </div>
                                        </div>
                                        <div class="col-md-12 text-start mb-2">
                                            <div class="credits">
                                                <a href="#" data-bs-toggle="modal" class="text-white" data-bs-target="#ForgotPasswordOfficer">Forgot Password?</a>
                                                <a href="#" data-bs-toggle="modal" class="text-white" data-bs-target="#MyMode">Need Help?</a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-12 mb-2">
                            <div class="modal fade" id="MyMode">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h5 class="modal-title">Contact Us</h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                                        </div>
                                        <div class="modal-body">
                                            <div class="text-start">
                                                <p>
                                                    <b>EMAIL Id :</b>  transvision.kptcl@gmail.com
                                <br />
                                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp projects@transvisionsolutions.in
                           <br />
                                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp dr.zoola@transvisionsolutions.in
                                                </p>
                                                <p>
                                                    <b>MOBILE NO :</b> +91 7530086903<br />
                                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp +91 8277888573<br />
                                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp +91 8105506753
                                                </p>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <div class="row">
                                                <button type="button" style="width: 100%;" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="modal fade" id="ForgotPasswordOfficer" tabindex="-1">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h5 class="modal-title">Forgot Password</h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
                                        </div>
                                        <div class="modal-body">
                                            <div id="loaderShow" class="app-loader" style="display: none">
                                                <span class="spinner"></span>
                                            </div>
                                            <div class="row ">
                                                <div class="col-md-5">
                                                    <div class="text-start">
                                                        <label class="form-label">User Name / Email ID :<span class="required" style="color: red">*</span></label>
                                                    </div>
                                                </div>
                                                <div class="col-md-7">
                                                    <input class="form-control" type="text" id="txtUser_Name" placeholder="User Name/Email">
                                                    <label for="txtUser_Name" id="lblUserEmail" style="display: none; font-size: 14px; color: red;"><b>Please Enter User Name / Email ID</b></label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <div class="col-md-12">
                                                <button id="btnSubmit" type="button" class="btn btn-primary">Submit</button>
                                                <button type="button" style="width: 35%" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4.5">
                </div>
            </div>
        </form>
        <script src="assets/js/vendor.min.js"></script>
        <script src="assets/js/app.min.js"></script>
        <script src="assets/js/jquery/jquery.min.js"></script>
    </center>
</body>
</html>
