<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="frmDescargaPolizas.aspx.cs" Inherits="SAF.Contabilidad.Form.frmDescargaPolizas" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <CR:CrystalReportViewer ID="CR_Reportes" runat="server" AutoDataBind="true" />
    <div class="container-fluid">
        <div class="row">
            <div class="col text-center">
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <asp:Button ID="bttnGenerar" runat="server" Text="Genenar" CssClass="btn btn-info" OnClick="bttnGenerar_Click" />
                    <br />
                        <asp:Label ID="lblMsj" runat="server" Text="" CssClass="text-danger"></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </div>
</asp:Content>
