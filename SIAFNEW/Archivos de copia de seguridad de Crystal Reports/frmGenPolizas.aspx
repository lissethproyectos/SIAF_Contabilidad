<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="frmGenPolizas.aspx.cs" Inherits="SAF.Contabilidad.Form.frmGenPolizas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <script src="../../Scripts/DataTables/jquery.dataTables.min.js"></script>
    <link href="../../Content/DataTables/css/jquery.dataTables.min.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <div class="row">
            <div class="col">
                <h4>
                    <asp:Label ID="lblTitulo" runat="server" Text=""></asp:Label></h4>
            </div>
        </div>
        <div class="row">
            <div class="col-md-1">
                Tipo
            </div>
            <div class="col-md-2">
                <asp:UpdatePanel ID="updPnlTipo" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlTipo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlTipo_SelectedIndexChanged">
                            <asp:ListItem Value="01">Pólizas de Ingresos</asp:ListItem>
                            <asp:ListItem Value="02">Pólizas de Rendimientos</asp:ListItem>
                        </asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
            <div class="col-md-1">
                Fecha Inicial
            </div>
            <div class="col-md-2">
                <asp:UpdatePanel ID="updPnlMes" runat="server">
                    <ContentTemplate>
                        <div class="input-group">
                            <asp:TextBox ID="txtFechaIni" runat="server" CssClass="form-control"></asp:TextBox>
                            <ajaxToolkit:CalendarExtender ID="calFechaIni" runat="server" TargetControlID="txtFechaIni" PopupButtonID="imgFechaIni" />
                            <asp:ImageButton ID="imgFechaIni" runat="server" CssClass="btn btn-info fa fa-calendar" AlternateText="." ImageUrl="https://sysweb.unach.mx/resources/imagenes/calendario.gif" />
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
            <div class="col-md-1">
                Fecha Final
            </div>
            <div class="col-md-2">
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="input-group">
                            <asp:TextBox ID="txtFechaFin" runat="server" CssClass="form-control"></asp:TextBox>
                            <ajaxToolkit:CalendarExtender ID="calFechaFin" runat="server" TargetControlID="txtFechaFin" PopupButtonID="imgFechaFin" />
                            <asp:ImageButton ID="imgFechaFin" runat="server" CssClass="btn btn-info fa fa-calendar" ImageUrl="https://sysweb.unach.mx/resources/imagenes/calendario.gif" />

                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
            <div class="col-md-3">
                <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                    <ContentTemplate>
                        <asp:LinkButton ID="linkBttnVerPolizas" runat="server" CssClass="btn btn-primary" OnClick="linkBttnVerPolizas_Click">Ver Pólizas</asp:LinkButton>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>

        <div class="row">
            <div class="col text-center">
                <asp:UpdateProgress ID="updPgrTipo" runat="server"
                    AssociatedUpdatePanelID="updPnlTipo">
                    <ProgressTemplate>
                        <span>
                            <img height="40px" src="https://sysweb.unach.mx/SIAF-Contabilidad/images/ajax_loader_gray_512.gif" />
                        </span>
                    </ProgressTemplate>
                </asp:UpdateProgress>
            </div>
        </div>
        <div class="row">
            <div class="col text-center">
                <asp:UpdateProgress ID="updPgrMes" runat="server"
                    AssociatedUpdatePanelID="updPnlMes">
                    <ProgressTemplate>
                        <span>
                            <img height="40px" src="https://sysweb.unach.mx/SIAF-Contabilidad/images/ajax_loader_gray_512.gif" />
                        </span>
                    </ProgressTemplate>
                </asp:UpdateProgress>
            </div>
        </div>
        <div class="row">
            <div class="col">
                <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                    <ContentTemplate>
                        <asp:Label ID="lblMsjError" runat="server" Font-Bold="True" Visible="False"></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
        <hr />
        <div class="row">
            <div class="col text-center">
                <asp:UpdateProgress ID="updPgrPolizas" runat="server"
                    AssociatedUpdatePanelID="updPnlPolizas">
                    <ProgressTemplate>
                        <span>
                            <img height="40px" src="https://sysweb.unach.mx/SIAF-Contabilidad/images/ajax_loader_gray_512.gif" />
                        </span>
                    </ProgressTemplate>
                </asp:UpdateProgress>
            </div>
        </div>
        <div class="row">
            <div class="col">
                <asp:UpdatePanel ID="updPnlPolizas" runat="server">
                    <ContentTemplate>
                        <asp:GridView ID="grvPolizas" runat="server" AutoGenerateColumns="False" CssClass="mGrid" Width="100%" OnRowDeleting="grvPolizas_RowDeleting" EmptyDataText="No se encontraron pólizas." ShowHeaderWhenEmpty="True" OnSelectedIndexChanged="grvPolizas_SelectedIndexChanged">
                            <Columns>
                                <asp:BoundField HeaderText="ID" DataField="IdPoliza" />
                                <asp:BoundField HeaderText="CC" DataField="CENTRO_CONTABLE" />
                                <asp:BoundField HeaderText="# PÓL	" DataField="NUMERO_POLIZA" />
                                <asp:BoundField HeaderText="TIPO" DataField="TIPO" />
                                <asp:BoundField HeaderText="FECHA" DataField="FECHA" />
                                <asp:BoundField HeaderText="STATUS" DataField="STATUS" />
                                <asp:BoundField HeaderText="CONCEPTO" DataField="CONCEPTO" />
                                <asp:BoundField HeaderText="CARGO" DataField="TOT_CARGO" DataFormatString="{0:c}" />
                                <asp:BoundField HeaderText="ABONO" DataField="TOT_ABONO" DataFormatString="{0:c}" />
                                <asp:TemplateField ShowHeader="False">
                                    <HeaderTemplate>
                                        <asp:LinkButton ID="linkBttnGenPolizas" runat="server" CssClass="btn btn-primary" OnClick="linkBttnGenPolizas_Click">Generar Pólizas</asp:LinkButton>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn_grid btn-mdb-color" Width="100%" CausesValidation="False" CommandName="Select"><i class="fa fa-file" aria-hidden="true"></i> Ver Póliza</asp:LinkButton>
                                    </ItemTemplate>
                                    <ItemStyle Width="8%" />
                                </asp:TemplateField>
                                <asp:TemplateField ShowHeader="False">
                                    <HeaderTemplate>
                                        <asp:LinkButton ID="linkBttnEliminarTodo" runat="server" CssClass="btn btn-danger" OnClientClick="return confirm('¿Desea eliminar TODAS LAS PÓLIZAS?');" OnClick="linkBttnEliminarTodo_Click">Borrar Todo</asp:LinkButton>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="linkBttnEliminar" runat="server" CssClass="btn btn_grid btn-mdb-color" CommandName="Delete" Width="100%" OnClientClick="return confirm('¿Desea eliminar la Póliza?');"><i class="fa fa-trash" aria-hidden="true"></i> Borrar</asp:LinkButton>
                                    </ItemTemplate>
                                    <ItemStyle Width="8%" />
                                </asp:TemplateField>
                            </Columns>
                            <FooterStyle CssClass="enc" />
                            <PagerStyle CssClass="enc" HorizontalAlign="Center" />
                            <SelectedRowStyle CssClass="sel" />
                            <HeaderStyle CssClass="enc" />
                            <AlternatingRowStyle CssClass="alt" />
                        </asp:GridView>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </div>


    <script type="text/javascript">        
        function Polizas() {
            ////$('#<%= grvPolizas.ClientID %>').empty();
            $('#<%= grvPolizas.ClientID %>').prepend($("<thead></thead>").append($('#<%= grvPolizas.ClientID %>').find("tr:first"))).DataTable({
                "destroy": true,
                "stateSave": true,
                "columns": [
                    null,
                    null,
                    null,
                    null,

                    null,
                    null,
                    null,
                    null,
                    null,
                    null,
                    null
                ]
            })
        };
    </script>
</asp:Content>
