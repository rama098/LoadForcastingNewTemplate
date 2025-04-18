<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="panNoValidation.aspx.cs" Inherits="panNoValidation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    
    <script src="JSFOLDER/FirstTS.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="panel">
        <div class="panel-body">
            <div class="row">
                <div class="col-3">
                    <label class="form-label">Pan Number</label>
                    <input id="txtPan" class="form-control" />
                </div>
            </div>
        </div>

    </div>
    <%--<script type="text/javascript">
        $(document).ready(function () {
            $("#txtPan").on("blur", function () {
                debugger;
                var pan = $(this).val().toUpperCase();
                var panRegex = /^[A-Z]{5}[0-9]{4}[A-Z]$/;

                if (!panRegex.test(pan)) {
                    alert("Invalid PAN format. Please enter a valid PAN.");
                    $(this).val("");
                }
            });

        });
    </script>--%>
</asp:Content>

