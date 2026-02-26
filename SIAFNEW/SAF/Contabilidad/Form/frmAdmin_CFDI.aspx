<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="frmAdmin_CFDI.aspx.cs" Inherits="SAF.Contabilidad.Form.frmAdmin_CFDI" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <script src="../../Scripts/DataTables/jquery.dataTables.min.js"></script>
    <link href="../../Content/DataTables/css/jquery.dataTables.min.css" rel="stylesheet" />

    <style>
        .btn {
            display: inline-block;
            font-size: 14px;
            font-weight: 400;
            line-height: 1.42857143;
            text-align: center;
            white-space: nowrap;
            vertical-align: middle;
            cursor: pointer;
            user-select: none;
            background-image: none;
            border: 1px solid transparent;
            border-radius: 4px;
        }


        .btn-app {
            color: white;
            box-shadow: none;
            border-radius: 3px;
            position: relative;
            padding: 10px 15px;
            margin: 0;
            min-width: 40px;
            /*max-width: 60px;*/
            text-align: center;
            border: 1px solid #ddd;
            background-color: #f4f4f4;
            font-size: 10px;
            transition: all .2s;
            background-color: steelblue !important;
        }

            .btn-app > .fa, .btn-app > .glyphicon, .btn-app > .ion {
                font-size: 20px;
                display: block;
            }

            .btn-app:hover {
                border-color: #aaa;
                transform: scale(1.1);
            }

        .pdf {
            background-color: #414141 !important;
            /*background-color: #dc2f2f !important;*/
        }

        .excel {
            background-color: #3ca23c !important;
        }

        .csv {
            background-color: #e86c3a !important;
        }
    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <div class="form-row">
            <div class="col-sm-10">
                Centro Contable         
                <asp:DropDownList ID="DDLCentro_Contable" runat="server" CssClass="form-control">
                </asp:DropDownList>
            </div>
            <div class="col-sm-2">
                Tipo Beneficiario
                <asp:DropDownList ID="ddlTipo_Beneficiario" runat="server" CssClass="form-control">
                </asp:DropDownList>
            </div>
        </div>
        <div class="form-row">
            <div class="col-sm-4">
                Tipo Gasto          
                <asp:DropDownList ID="ddlTipo_Gasto" runat="server" CssClass="form-control">
                </asp:DropDownList>
            </div>
            <div class="col-sm-4">
                Mes         
                <asp:DropDownList ID="ddlMes" runat="server" CssClass="form-control">
                    <asp:ListItem Value="00">--TODOS--</asp:ListItem>
                    <asp:ListItem Value="01">ENERO</asp:ListItem>
                    <asp:ListItem Value="02">FEBRERO</asp:ListItem>
                    <asp:ListItem Value="03">MARZO</asp:ListItem>
                    <asp:ListItem Value="04">ABRIL</asp:ListItem>
                    <asp:ListItem Value="05">MAYO</asp:ListItem>
                    <asp:ListItem Value="06">JUNIO</asp:ListItem>
                    <asp:ListItem Value="07">JULIO</asp:ListItem>
                    <asp:ListItem Value="08">AGOSTO</asp:ListItem>
                    <asp:ListItem Value="09">SEPTIEMBRE</asp:ListItem>
                    <asp:ListItem Value="10">OCTUBRE</asp:ListItem>
                    <asp:ListItem Value="11">NOVIEMBRE</asp:ListItem>
                    <asp:ListItem Value="12">DICIEMBRE</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="reqMes" runat="server" ErrorMessage="* Requerido" CssClass="text-danger" ValidationGroup="reporte" InitialValue="00" ControlToValidate="ddlMes"></asp:RequiredFieldValidator>
            </div>
            <div class="col-sm-4">
                Buscar          
                <div class="input-group">
                    <asp:TextBox ID="txtBuscar" runat="server" CssClass="form-control" PlaceHolder="Folio/Nombre/UUID"></asp:TextBox>
                    <div class="input-group-prepend">
                        <asp:UpdatePanel ID="updPnlBuscar" runat="server">
                            <ContentTemplate>
                                <%--<asp:ImageButton ID="imgbtnBuscar" runat="server" CausesValidation="False" ImageUrl="http://sysweb.unach.mx/resources/imagenes/buscar.png" OnClick="imgbtnBuscar_Click" Style="text-align: right" title="Buscar" />--%>
                                <asp:LinkButton ID="linkBttnBuscar" runat="server" OnClick="linkBttnBuscar_Click" CssClass="btn btn-info"><i class="fa fa-search" aria-hidden="true"></i></asp:LinkButton>
                                &nbsp;<asp:LinkButton ID="linkDescargarOficios" runat="server" CssClass="btn btn-info" OnClick="linkDescargarOficios_Click" Visible="False"><i aria-hidden="true" class="fa fa-cloud-download"></i> Descargar Oficios</asp:LinkButton>
                                &nbsp;<asp:LinkButton ID="linkBttnDescargarCFDIS" runat="server" CssClass="btn btn-info" OnClick="linkBttnDescargarCFDIS_Click" ><i aria-hidden="true" class="fa fa-cloud-download"></i> Descargar Cfdis</asp:LinkButton>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col text-center">
                <asp:UpdateProgress ID="updPrgBuscar" runat="server" AssociatedUpdatePanelID="updPnlBuscar">
                    <ProgressTemplate>
                        <asp:Image ID="imgBuscar" runat="server" Height="50px" ImageUrl="http://sysweb.unach.mx/resources/imagenes/ajax_loader_gray_512.gif"
                            Width="50px" AlternateText="Espere un momento, por favor.."
                            ToolTip="Espere un momento, por favor.." />
                    </ProgressTemplate>
                </asp:UpdateProgress>
            </div>
        </div>
        <div class="row">
            <div class="col text-center">
                <asp:UpdateProgress ID="UpdateProgress5" runat="server" AssociatedUpdatePanelID="UpdatePanel11">
                    <ProgressTemplate>
                        <asp:Image ID="Image7" runat="server" Height="50px" ImageUrl="http://sysweb.unach.mx/resources/imagenes/ajax_loader_gray_512.gif"
                            Width="50px" AlternateText="Espere un momento, por favor.."
                            ToolTip="Espere un momento, por favor.." />
                    </ProgressTemplate>
                </asp:UpdateProgress>
            </div>
        </div>
        <div class="row">
            <div class="col text-center">
                <asp:UpdateProgress ID="updPrgAct" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                    <ProgressTemplate>
                        <asp:Image ID="imgAct" runat="server" Height="50px" ImageUrl="http://sysweb.unach.mx/resources/imagenes/ajax_loader_gray_512.gif"
                            Width="50px" AlternateText="Espere un momento, por favor.."
                            ToolTip="Espere un momento, por favor.." />
                    </ProgressTemplate>
                </asp:UpdateProgress>
            </div>
        </div>
        <div class="row">
            <div class="col text-center">
                <asp:UpdatePanel ID="UpdatePanel11" runat="server">
                    <ContentTemplate>
                        <asp:GridView ID="grvPolizaCFDI" runat="server" AutoGenerateColumns="False" CssClass="mGrid" ShowFooter="True" Width="100%" OnPageIndexChanging="grvPolizaCFDI_PageIndexChanging" OnSelectedIndexChanged="grvPolizaCFDI_SelectedIndexChanged" EmptyDataText="No hay registros para mostrar" ShowHeaderWhenEmpty="True">
                            <Columns>
                                <asp:BoundField DataField="ID_CFDI" />
                                <asp:BoundField DataField="Centro_Contable" HeaderText="Centro Contable" />
                                <asp:BoundField DataField="Numero_poliza" HeaderText="# Póliza" />
                                <asp:BoundField DataField="Mes_anio" HeaderText="Mes Anio" />
                                <asp:BoundField DataField="Beneficiario_Tipo" HeaderText="Tipo Beneficiario" />
                                <asp:BoundField DataField="CFDI_Folio" HeaderText="Folio" />
                                <asp:BoundField DataField="CFDI_Fecha" HeaderText="Fecha" />
                                <asp:BoundField DataField="CFDI_RFC" HeaderText="RFC" />
                                <asp:BoundField DataField="CFDI_Nombre" HeaderText="Nombre" />
                                <asp:BoundField DataField="CFDI_UUID" HeaderText="UUID" />
                                <asp:BoundField DataField="RegimenFiscal" HeaderText="REGIMEN FISCAL" />
                                <asp:BoundField DataField="CFDI_Total" HeaderText="Total" DataFormatString="{0:c}" />
                                <asp:BoundField HeaderText="Fecha Registro" DataField="Fecha_Captura" />
                                <asp:BoundField HeaderText="Usuario Registra" DataField="Usuario_Captura" />
                                <asp:TemplateField HeaderText="Archivos">
                                    <FooterTemplate>
                                    </FooterTemplate>
                                    <ItemTemplate>
                                        <asp:HyperLink ID="linkArchivoXML" runat="server" NavigateUrl='<%# Bind("Ruta_XML") %>' Target="_blank">XML</asp:HyperLink>
                                        &nbsp;<asp:HyperLink ID="linkArchivoPDF" runat="server" NavigateUrl='<%# Bind("Ruta_PDF") %>' Target="_blank">PDF</asp:HyperLink>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Ver">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="linkBttnVer" runat="server" OnClick="linkBttnVer_Click">Conceptos</asp:LinkButton>
                                    </ItemTemplate>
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
        <br />
        <div class="row">
            <div class="col text-right">
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <asp:LinkButton ID="linkBttnPDF1" runat="server" CssClass="btn btn-secondary buttons-pdf buttons-html5 btn-app export pdf" OnClick="linkBttnPDF1_Click" title="PDF"><i class="fa fa-file-pdf-o"></i>CFDI's</asp:LinkButton>
                        &nbsp;                        
                <asp:LinkButton ID="linkBttnPDF2" runat="server" CssClass="btn btn-secondary buttons-pdf buttons-html5 btn-app export pdf" OnClick="linkBttnPDF2_Click" title="PDF" Width="100px" ValidationGroup="reporte"><i class="fa fa-file-pdf-o"></i>Por Partidas</asp:LinkButton>
                        &nbsp;
                <asp:LinkButton ID="linkBttnPDFPartidas" runat="server" CssClass="btn btn-secondary buttons-excel buttons-html5 btn-app export excel" title="Excel" OnClick="linkBttnExcel1_Click"><i class="fa fa-file-excel-o"></i>CFDI's</asp:LinkButton>
                        &nbsp;
                <asp:LinkButton ID="linkBttnExcelPartidas" runat="server" CssClass="btn btn-secondary buttons-excel buttons-html5 btn-app export excel" title="Excel" OnClick="linkBttnExcelPartidas_Click" ValidationGroup="reporte"><i class="fa fa-file-excel-o"></i>Por Partidas</asp:LinkButton>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>

        <hr />

    </div>
    <div class="modal fade" id="modalConceptos" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="modConceptos">Conceptos</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="container-fluid">
                        <div class="row">
                            <div class="col text-center">
                                <asp:UpdatePanel ID="UpdatePanel18" runat="server">
                                    <ContentTemplate>
                                        <asp:TextBox ID="lblConceptos" runat="server" TextMode="MultiLine" Width="100%" Height="350px" Font-Size="12px"></asp:TextBox>
                                        <%--<asp:Label ID="lblConceptos" runat="server" Text="Sin conceptos..." Font-Names="Calibri" Font-Size="10pt"></asp:Label>--%>
                                    </ContentTemplate>
                                </asp:UpdatePanel>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript">
        function PolizasCFDI() {
            $('#<%= grvPolizaCFDI.ClientID %>').prepend($("<thead></thead>").append($('#<%= grvPolizaCFDI.ClientID %>').find("tr:first"))).DataTable({
                "destroy": true,
                "stateSave": true,
                "ordering": false
            });
        };
    </script>
</asp:Content>
