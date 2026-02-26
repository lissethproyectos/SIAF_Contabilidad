<ajaxToolkit:TabPanel ID="TabPanel1" runat="server" HeaderText="TabPanel1">
    <HeaderTemplate>
        Información General                                                    
    </HeaderTemplate>
    <ContentTemplate>
        <div class="container-fluid">
            <div class="row" id="rowCFDI" runat="server">
                <div class="col-sm-4">
                    Tipo Documento
                                    <asp:DropDownList ID="ddlTipoDocto" runat="server" CssClass="form-control">
                                    </asp:DropDownList>
                             
                    <asp:RequiredFieldValidator ID="reqTipoDocto" runat="server" ControlToValidate="ddlTipoDocto" ErrorMessage="*Tipo Docto" InitialValue="X" ValidationGroup="Poliza">*Requerido</asp:RequiredFieldValidator>

                </div>
                <div class="col-sm-8" id="rowEgreso3" runat="server">
                    # de Cta. de Cheques
                            <asp:DropDownList ID="ddlCheque_Cuenta" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>
            </div>

            <div class="row" id="rowEgreso" runat="server">
                <div class="col-sm-2">
                    Forma Pago
                            <asp:DropDownList ID="ddlFormaPago" CssClass="form-control" runat="server">
                                <asp:ListItem Value="0" Selected="True">---SELECCIONAR---.</asp:ListItem>
                                <asp:ListItem>TRANSFERENCIA</asp:ListItem>
                                <asp:ListItem>CHEQUE</asp:ListItem>
                            </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="reqFormaPago" runat="server" ControlToValidate="ddlFormaPago" ErrorMessage="*Forma de Pago" InitialValue="0" ValidationGroup="Poliza">*Requerido</asp:RequiredFieldValidator>
                </div>
                <div class="col-sm-2">
                    # de Cheque/transferencia
                            <asp:TextBox ID="txtCheque_Numero" CssClass="form-control" runat="server" MaxLength="4"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RFVCheque_Numero" runat="server" ControlToValidate="txtCheque_Numero" ErrorMessage="*Número de Cheque" ValidationGroup="Poliza">*Requerido</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" ControlToValidate="txtCheque_Numero" CssClass="MsjError" ErrorMessage="*El # de cheque/transferencia debe ser numérico" SetFocusOnError="True" ValidationExpression="^(-?\d{0,13}\.\d{0,2}|\d{0,13})$" ValidationGroup="Poliza">*Solo Números</asp:RegularExpressionValidator>
                </div>
                <div class="col-sm-2">
                    Importe
                            <asp:TextBox ID="txtCheque_Importe" CssClass="form-control" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RFVCheque_Importe" runat="server" ControlToValidate="txtCheque_Importe" ErrorMessage="*Importe del Cheque" ValidationGroup="Poliza">*Requerido</asp:RequiredFieldValidator>

                </div>


                <div class="col-sm-6" id="rowEgreso2" runat="server">
                    Beneficiario
                            <asp:TextBox ID="txtBeneficiario" runat="server" CssClass="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RFVBeneficiario" runat="server" ControlToValidate="txtBeneficiario" ErrorMessage="*Beneficiario" ValidationGroup="Poliza">*Requerido</asp:RequiredFieldValidator>

                </div>
            </div>
            <div class="row" id="rowIngreso" runat="server">
                <div class="col-sm-12">
                    # de Cédula/Adecuación
                            <asp:TextBox ID="txtCedula_Numero" runat="server" CssClass="form-control" Visible="False"></asp:TextBox>
                    <asp:DropDownList ID="ddlNumCedula" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="reqCed" runat="server" ControlToValidate="ddlNumCedula" ErrorMessage="*# Cédula" ValidationGroup="Poliza" InitialValue="000000000000000000">*Requerido</asp:RequiredFieldValidator>

                </div>
            </div>
            <div class="row" id="rowPrograma" runat="server">
                <div class="col-sm-2">
                    <asp:Label ID="lbprograma" runat="server" Text="Programa" CssClass="form-control" Visible="False"></asp:Label>

                  
                            <asp:DropDownList ID="ddlprograma" runat="server" AutoPostBack="True" Visible="False" CssClass="form-control">
                                <asp:ListItem Value="0">Seleccione Un Programa.....</asp:ListItem>
                                <asp:ListItem Value="1">No Aplica</asp:ListItem>
                                <asp:ListItem>12104_SANEAMIENTO_FINANCIERO_2017</asp:ListItem>
                                <asp:ListItem>12106_RECONOCIMIENTO_PLANTILLA_2017</asp:ListItem>
                                <asp:ListItem>12109_FAM_2014</asp:ListItem>
                                <asp:ListItem>12109_FAM_2015</asp:ListItem>
                                <asp:ListItem>12109_FAM_2016</asp:ListItem>
                                <asp:ListItem>12109_FAM_2017</asp:ListItem>
                                <asp:ListItem>12111_CARRERA_DOCENTE_2017</asp:ListItem>
                                <asp:ListItem>12118_PROEXOEES_2014</asp:ListItem>
                                <asp:ListItem>12118_PROEXOEES_2015</asp:ListItem>
                                <asp:ListItem>12118_PROEXOEES_2016</asp:ListItem>
                                <asp:ListItem>12118_PROEXOEES_2017</asp:ListItem>
                                <asp:ListItem>12119_FONSUR_2016</asp:ListItem>
                                <asp:ListItem>12122_FORTALECIMIENTO_FINANCIERO_2017</asp:ListItem>
                                <asp:ListItem>12123_INCLUSION_Y_EQUIDAD_2016</asp:ListItem>
                                <asp:ListItem>13103_PROFOCIE_2014</asp:ListItem>
                                <asp:ListItem>13103_PROFOCIE_2015</asp:ListItem>
                                <asp:ListItem>13103_PROFOCIE_2016</asp:ListItem>
                                <asp:ListItem>13103_PFCE_2017</asp:ListItem>
                                <asp:ListItem>13104_PRODEP_2014</asp:ListItem>
                                <asp:ListItem>13104_PRODEP_2015</asp:ListItem>
                                <asp:ListItem>13104_PRODEP_2016</asp:ListItem>
                                <asp:ListItem>13104_PRODEP_2017</asp:ListItem>
                                <asp:ListItem>12107_FECES_2014</asp:ListItem>
                                <asp:ListItem>12112_FAFEF_2013</asp:ListItem>
                                <asp:ListItem>12112_FAFEF_2013</asp:ListItem>
                                <asp:ListItem>13104_PRODEP_2018</asp:ListItem>
                                <asp:ListItem>12109_FAM_2018</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="val_programa" runat="server" ControlToValidate="ddlprograma" ErrorMessage="*Programa" InitialValue="0">*Requerido</asp:RequiredFieldValidator>

                      
                </div>
            </div>
            <div class="row">
                <div class="col-sm-4">
                    Tipo de Captura
                            <asp:DropDownList ID="ddlTipo_Captura" runat="server" Enabled="False" CssClass="form-control">
                                <asp:ListItem Value="MG">Manual Generada</asp:ListItem>
                                <asp:ListItem Value="AC">Automática de Cédula</asp:ListItem>
                                <asp:ListItem Value="AR">Automática de Reclasificación</asp:ListItem>
                                <asp:ListItem Value="MC">Manual Capturada</asp:ListItem>
                                <asp:ListItem Value="AN">Automática de Nómina</asp:ListItem>
                                <asp:ListItem Value="AP">Automática de Presupuesto</asp:ListItem>
                                <asp:ListItem Value="AA">Automática de Adecuación</asp:ListItem>
                                <asp:ListItem Value="AI">Automática de CHIP</asp:ListItem>
                                <asp:ListItem Value="AT">Aplicada Automatica</asp:ListItem>
                            </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="reqTipoCap" runat="server" ControlToValidate="ddlTipo_Captura" CssClass="form-control" ErrorMessage="*Tipo de Captura" ValidationGroup="Poliza">*Requerido</asp:RequiredFieldValidator>

                </div>
                <div class="col-sm-4">
                    Clasificación
                            <asp:DropDownList ID="ddlClasifica" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlClasifica_SelectedIndexChanged" CssClass="form-control">
                                <asp:ListItem Value="X">--SELECCIONAR--</asp:ListItem>
                                <asp:ListItem Value="F">FEDERAL</asp:ListItem>
                                <asp:ListItem Value="E">ESTATAL</asp:ListItem>
                                <asp:ListItem Value="I">INGRESOS PROPIOS</asp:ListItem>
                            </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="reqClasifica" runat="server" ControlToValidate="ddlClasifica" ErrorMessage="*Clasificación" ValidationGroup="Poliza" InitialValue="X">*Requerido</asp:RequiredFieldValidator>

                </div>
                <div class="col-sm-3">
                    # de Póliza              
                     
                               <div class="input-group">
                                   <asp:Label ID="lblIniPoliza" runat="server" CssClass="input-group-text"></asp:Label>
                                   <asp:TextBox ID="txtNumero_Poliza" runat="server" CssClass="form-control" MaxLength="4"></asp:TextBox>

                               </div>

                          
                </div>
                <div class="col-sm-1">
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator101" runat="server" ControlToValidate="txtNumero_Poliza" ErrorMessage="*El # de póliza debe ser de 7 Digitos" ValidationExpression="^[\s\S]{4,4}$" ValidationGroup="Poliza"></asp:RegularExpressionValidator>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txtNumero_Poliza" ErrorMessage="*Número de Poliza" ValidationGroup="Poliza">*Requerido</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="valNumPoliza" runat="server" ControlToValidate="txtNumero_Poliza" CssClass="MsjError" ErrorMessage="*El # de póliza debe ser numérico" SetFocusOnError="True" ValidationExpression="^(-?\d{0,13}\.\d{0,2}|\d{0,13})$" ValidationGroup="Poliza">*Solo Números</asp:RegularExpressionValidator>

                </div>
            </div>
            <div class="row">
                <div class="col-sm-12">
                    Concepto
                            <asp:TextBox ID="txtConcepto" runat="server" Height="94px" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
                    <br />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="txtConcepto" ErrorMessage="*Concepto" ValidationGroup="Poliza">*Requerido</asp:RequiredFieldValidator>
                    <asp:CustomValidator ID="CustomValidator1" runat="server" ClientValidationFunction="VerificarLongitud" ControlToValidate="txtConcepto" ErrorMessage="*Concepto, longitud minima de 100 caracteres" ValidationGroup="Poliza"></asp:CustomValidator>
                </div>
            </div>
        </div>
    </ContentTemplate>
</ajaxToolkit:TabPanel>