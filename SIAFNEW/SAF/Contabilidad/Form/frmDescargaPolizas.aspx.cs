using CapaEntidad;
using CapaNegocio;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SAF.Contabilidad.Form
{
    public partial class frmDescargaPolizas : System.Web.UI.Page
    {
        CN_Poliza CNPoliza = new CN_Poliza();
        ConnectionInfo connectionInfo = new ConnectionInfo();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void bttnGenerar_Click(object sender, EventArgs e)
        {
            List<Poliza> lstPolizas = new List<Poliza>();
            System.Web.UI.Page p = new System.Web.UI.Page();
            CrystalDecisions.CrystalReports.Engine.ReportDocument report = new CrystalDecisions.CrystalReports.Engine.ReportDocument();

            try
            {
                lstPolizas = CNPoliza.lstPolizas();
                //"\\Reportes\\Ficha_Referenciada.rpt"
                foreach (var lst in lstPolizas)
                {
                    //string rpt= p.Server.MapPath("~") + "Contabilidad\\Reportes\\RP-005.rpt";
                    //report.Load(p.Server.MapPath("~") + "\\" + "Reportes\\rptFicha_Referenciada.rpt");


                    string report_p = "Contabilidad\\Reportes\\RP-005-sincfdi.rpt";

                    p = new System.Web.UI.Page();
                    string Ruta = p.Server.MapPath("~") + "\\" + report_p;
                    report.Load(p.Server.MapPath("~") + "\\" + report_p);
                    report.SetParameterValue(0, 2025); 
                    report.SetParameterValue(1, lst.IdPoliza);
                    report.PrintOptions.PaperSize = PaperSize.PaperLetter;
                    connectionInfo.ServerName = "dsia";
                    connectionInfo.UserID = "SAF";
                    connectionInfo.Password = "DSIA2014";
                    SetDBLogonForReport(connectionInfo, report);

                    //report.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "poliza");
                    //CR_Reportes.ReportSource = report;


                    report.PrintOptions.PaperSize = PaperSize.PaperLetter;
                    string archivo = p.Server.MapPath("~") + "/PolizasAuditoria/Todo/" + lst.Key_poliza + ".PDF";
                    //string archivo = "D:\\Polizas\\" + lst.Key_poliza + ".PDF";

                    report.ExportToDisk(ExportFormatType.PortableDocFormat, archivo); // "FichaReferenciada-" + Nombre.Substring(0, 15));

                }

            }
            catch (Exception ex)
            {
                lblMsj.Text = ex.Message;
            }
        }

        private void SetDBLogonForReport(ConnectionInfo connectionInfo, ReportDocument reportDocument)
        {
            try
            {
                Tables tables = reportDocument.Database.Tables;

                foreach (CrystalDecisions.CrystalReports.Engine.Table table in tables)
                {
                    TableLogOnInfo tableLogonInfo = table.LogOnInfo;
                    tableLogonInfo.ConnectionInfo = connectionInfo;
                    table.ApplyLogOnInfo(tableLogonInfo);
                }

            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
            }
        }
    }
}