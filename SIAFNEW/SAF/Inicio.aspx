<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="SAF.Inicio" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

        <div class="container-fluid">  
             <div class="row">       
        <div class="col"> 
            <h4>Sistema Integral de Administración y Finanzas</h4>
<h2 style="color: #b19630;">SIAF-Contabilidad</h2>
        </div>
                 </div>
            <hr />
    <%--<div class="row">       
        <div class="col text-center">            
                            <asp:UpdateProgress ID="updPnlCC" runat="server" AssociatedUpdatePanelID="UpdatePanel11">
                                <ProgressTemplate>
                                    <asp:Image ID="img5" runat="server" AlternateText="Espere un momento, por favor.." Height="50px" ImageUrl="https://sysweb.unach.mx/resources/imagenes/ajax_loader_gray_512.gif" ToolTip="Espere un momento, por favor.." />
                                </ProgressTemplate>
                            </asp:UpdateProgress>
                        </div>
        </div>--%>
     <div class="row">       
        <div class="col-sm-12">    
            Centro Contable
                        <asp:UpdatePanel ID="UpdatePanel11" runat="server">
                            <ContentTemplate>
                                <asp:DropDownList ID="DDLCentro_Contable" runat="server" CssClass="form-control"
                                    AutoPostBack="True"
                                    OnSelectedIndexChanged="DDLCentro_Contable_SelectedIndexChanged">
                                </asp:DropDownList>
                            </ContentTemplate>
                        </asp:UpdatePanel>
            </div>
         </div>
         <div class="row">       
        <div class="col">   

                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <asp:GridView ID="grvMonitorCont" runat="server"
                                    BorderStyle="None" CellPadding="4" Width="100%"
                                    GridLines="Vertical" AutoGenerateColumns="False" OnPageIndexChanging="grvMonitorCont_PageIndexChanging"
                                    PageSize="15" CssClass="mGrid" EmptyDataText="Sin ninguna incidencia">
                                    <Columns>
                                        <asp:BoundField DataField="Descripcion" HeaderText="Monitor" />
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
    <asp:HiddenField ID="HiddenField1" runat="server" />
            </div>


<!-- Modal -->



    <div class="modal fade bd-example-modal-lg" id="modalAviso" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" >
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="modOficios">Aviso</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="container-fluid">
 <div>
                        <div class="row">
                            <div class="col">
                                <asp:UpdatePanel ID="UpdatePanel9" runat="server">
                                    <ContentTemplate>
                                        <asp:Label ID="lblMsg_Observaciones" runat="server" Text="" Font-Size="12px"></asp:Label>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
</div>

                    </div>
                </div>
            </div>
        </div>
    </div>


   
</asp:Content>
