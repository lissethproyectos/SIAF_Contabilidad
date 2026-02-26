<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="frmGenPolizas.aspx.cs" Inherits="SAF.Contabilidad.Form.frmGenPolizas" %>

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
            <div class="col-sm-2">
                Tipo
           
                <asp:UpdatePanel ID="updPnlTipo" runat="server">
                    <ContentTemplate>
                        <asp:DropDownList ID="ddlTipo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlTipo_SelectedIndexChanged">
                            <asp:ListItem Value="01">Pólizas de Ingresos</asp:ListItem>
                            <asp:ListItem Value="02">Pólizas de Rendimientos</asp:ListItem>
                        </asp:DropDownList>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
            <div class="col-sm-2">
                Fecha Inicial
                <asp:UpdatePanel ID="updPnlMes" runat="server">
                    <ContentTemplate>
                          

                        <div class="input-group date" id="dateFechaInicial" data-date-format="dd/mm/yyyy">
                                                                <asp:TextBox ID="txtFechaIni" runat="server" CssClass="form-control"></asp:TextBox>
                                                                <span class="input-group-addon">
                                                                    <button class="btn btn-secondary text-white" type="button" onclick="FechaInicio();" id="inputGroupFInicio">
                                                                        <span class="fa fa-calendar"></span>
                                                                    </button>
                                                                </span>
                                                            </div>

                    </ContentTemplate>
                </asp:UpdatePanel>

            </div>
            <div class="col-sm-2">
                Fecha Final
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="input-group">

                            <div class="input-group">
                                                        <div class="input-group date" id="dateFechaFinal" data-date-format="dd/mm/yyyy">

                            <asp:TextBox ID="txtFechaFin" runat="server" CssClass="form-control"></asp:TextBox>
                                                            <span class="input-group-addon">
                                                                <button class="btn btn-secondary text-white" type="button" onclick="FechaFinal();" id="inputGroupFFinal">
                                                                    <span class="fa fa-calendar"></span>
                                                                </button>
                                                            </span>
                                                        </div>
                                                    </div>
                        </div>

                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
            <div class="col-sm-3">
                <br />
                <asp:UpdatePanel ID="updPnlVerPolizas" runat="server">
                    <ContentTemplate>
                        <asp:LinkButton ID="linkBttnVerPolizas" runat="server" CssClass="btn btn-info" OnClick="linkBttnVerPolizas_Click">Ver Pólizas</asp:LinkButton>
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
                <asp:UpdateProgress ID="updPgrVerPolizas" runat="server"
                    AssociatedUpdatePanelID="updPnlVerPolizas">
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
                <asp:UpdateProgress ID="UpdateProgress1" runat="server"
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
            <div class="col text-right">
                                                                                <asp:LinkButton ID="linkBttnGenPolizas2" runat="server"  OnClick="linkBttnGenPolizas_Click" CssClass="btn btn-info">Generar Polizas</asp:LinkButton>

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
                                <asp:TemplateField>
                                    <HeaderTemplate>
                                        <asp:LinkButton ID="linkBttnSelMes" runat="server" CssClass="btn btn-secondary" data-toggle="modal" data-target="#exampleModal">Modificar Fechas</asp:LinkButton>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label2" runat="server" Text='<%# Bind("fecha") %>'></asp:Label>
                                    </ItemTemplate>
                                    <ItemStyle Width="8%" />
                                </asp:TemplateField>
                                <asp:BoundField HeaderText="STATUS" DataField="STATUS" />
                                <asp:BoundField HeaderText="CONCEPTO" DataField="CONCEPTO" />
                                <asp:BoundField HeaderText="CARGO" DataField="TOT_CARGO" DataFormatString="{0:c}" />
                                <asp:BoundField HeaderText="ABONO" DataField="TOT_ABONO" DataFormatString="{0:c}" />
                                <asp:TemplateField>
                                    <HeaderTemplate>
                                        <asp:LinkButton ID="linkBttnGenPolizas" runat="server"  OnClick="linkBttnGenPolizas_Click"></asp:LinkButton>

                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="LinkButton1" runat="server" CausesValidation="False" CommandName="Select"><i class="fa fa-file fa-2x" aria-hidden="true"></i></asp:LinkButton>
                                    </ItemTemplate>
                                    <ItemStyle Width="8%" HorizontalAlign="Center" />
                                </asp:TemplateField>
                                <asp:TemplateField ShowHeader="False">
                                    <HeaderTemplate>
                                        <asp:LinkButton ID="linkBttnEliminarTodo" runat="server" CssClass="btn btn-danger" OnClientClick="return confirm('¿Desea eliminar TODAS LAS PÓLIZAS?');" OnClick="linkBttnEliminarTodo_Click">Borrar Todo</asp:LinkButton>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="linkBttnEliminar" runat="server"  CommandName="Delete" Width="100%" OnClientClick="return confirm('¿Desea eliminar la Póliza?');"><i class="fa fa-trash fa-2x" aria-hidden="true"></i></asp:LinkButton>
                                    </ItemTemplate>
                                    <ItemStyle Width="8%" HorizontalAlign="Center"  />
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
        <div class="row">
                                    <div class="col text-center">
                                        <asp:UpdateProgress ID="updPgrBotones" runat="server" AssociatedUpdatePanelID="updPnlBotones">
                                            <ProgressTemplate>
                                                <asp:Image runat="server" ImageUrl="https://sysweb.unach.mx/resources/imagenes/ajax_loader_gray_512.gif" AlternateText="Espere un momento, por favor.."
                                                    ToolTip="Espere un momento, por favor.." Width="50px" Height="50px" />
                                            </ProgressTemplate>
                                        </asp:UpdateProgress>
                                    </div>
                                </div>
                                <div class="row">
                            <div class="col text-right">
                                  <asp:UpdatePanel ID="updPnlBotones" runat="server">
            <ContentTemplate>
                                <asp:ImageButton ID="ImageButton1" runat="server"
                                    ImageUrl="http://sysweb.unach.mx/resources/imagenes/pdf.png"  title="Reporte PDF" Visible="False" />
                                &nbsp;<asp:ImageButton ID="imgBttnLotesPdf" runat="server" ImageUrl="http://sysweb.unach.mx/resources/imagenes/pdf2.png" OnClick="imgBttnLotesPdf_Click" title="Reporte/Lote" ValidationGroup="RepLotes" />
                                &nbsp;<asp:ImageButton ID="imgBttnExcel" runat="server" ImageUrl="http://sysweb.unach.mx/resources/imagenes/excel.png"  title="Reporte Excel" Visible="False" />
                                &nbsp;<asp:ImageButton ID="imgBttnExcelLotes" runat="server" ImageUrl="http://sysweb.unach.mx/resources/imagenes/EXCEL2.png" OnClick="imgBttnExcelLotes_Click" title="Reporte Excel" ValidationGroup="RepLotes" />
                </ContentTemplate>
                                      </asp:UpdatePanel>
                </div>
                        </div>
    </div>

    <div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Mes de la Póliza</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    Seleccionar fecha de la póliza
                    <asp:UpdatePanel ID="UpdatePanel13" runat="server">
                        <ContentTemplate>
                            <div class="input-group">
                                <asp:TextBox ID="txtFechaGen" runat="server" CssClass="form-control"></asp:TextBox>
                                <ajaxToolkit:CalendarExtender ID="calFechaGen" runat="server" PopupButtonID="imgCalendarioGen" TargetControlID="txtFechaGen" BehaviorID="_content_CalendarExtenderFechaGen" />
                                <asp:LinkButton ID="imgCalendarioGen" runat="server" CssClass="input-group-text"><i class="fa fa-calendar-o" aria-hidden="true"></i></asp:LinkButton>
                            </div>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
                <div class="modal-footer">
                    <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                        <ContentTemplate>
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Cerrar</button>
                                                        <asp:LinkButton ID="linkBttnCambiarFecha" runat="server" OnClick="linkBttnCambiarFecha_Click">Cambiar Fechas</asp:LinkButton>

                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript">        
     function Polizas() {
            $('#<%= grvPolizas.ClientID %>').prepend($("<thead></thead>").append($('#<%= grvPolizas.ClientID %>').find("tr:first"))).DataTable({
                language: {
                    bProcessing: 'Procesando...',
                    sLengthMenu: 'Mostrar _MENU_ registros',
                    sZeroRecords: 'No se encontraron resultados',
                    sEmptyTable: 'Ningún dato disponible en esta tabla',
                    sInfo: 'Mostrando registros del _START_ al _END_ de un total de _TOTAL_ registros',
                    sInfoEmpty: 'Mostrando registros del 0 al 0 de un total de 0 registros',
                    sInfoFiltered: '(filtrado de un total de _MAX_ registros)',
                    sInfoPostFix: '',
                    sSearch: 'Buscar:',
                    sUrl: '',
                    sInfoThousands: '',
                    sLoadingRecords: 'Cargando...',
                    oPaginate: {
                        sFirst: 'Primero',
                        sLast: 'Último',
                        sNext: 'Siguiente',
                        sPrevious: 'Anterior'
                    }
                },
                scrollResize: true,
                scrollY: '500px',
                scrollCollapse: true,
                order: [
                    [0, "asc"]
                ],
                lengthMenu: [[5, 10, 25, 50, -1], [5, 10, 25, 50, "Todos"]],
                "autoWidth": true,
                dom: '<"top"if>rt<"bottom"lBp><"clear">',

                stateSave: true
            });
        };


        function FechaInicio() {
            $('#dateFechaInicial').datepicker(
                {
                    autoclose: true,
                    language: 'es'
                }
            );
        };


        function FechaFinal() {
            $('#dateFechaFinal').datepicker(
                {
                    autoclose: true,
                    language: 'es'
                }
            );
        };
    </script>
</asp:Content>
