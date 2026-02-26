using System;
using System.Collections;
using System.Collections.Specialized;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using CapaEntidad;
using CapaNegocio;
using System.Drawing;

namespace SAF
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        
        #region <Variables>
        Sesion SesionUsu = new Sesion();
        Mnu menu = new Mnu();
        Comun comun = new Comun();
        CN_Mnu CN_mnu = new CN_Mnu();
        CN_Comun CNComun = new CN_Comun();
        protected System.Web.UI.WebControls.Repeater SubMenu;
        protected System.Web.UI.WebControls.Repeater SubSubMenu;
        protected System.Web.UI.WebControls.Repeater CategoryRepeater;
        #endregion
        protected void Page_Load(object sender, EventArgs e)
        {

            Inicializar();

            if (!IsPostBack)
            {
                if (Convert.ToInt32(SesionUsu.Usu_Ejercicio) > 2024)
                    CNComun.LlenaCombo("pkg_contabilidad.Obt_Combo_Ejercicios", ref ddlUsu_Ejercicio, "p_tipo_usuario", "C0NTR4");
                else
                    CNComun.LlenaCombo("pkg_contabilidad.Obt_Combo_Ejercicios", ref ddlUsu_Ejercicio);



                if (SesionUsu.Modifica_Ejercicio == true)
                {
                    ddlUsu_Ejercicio.SelectedValue = SesionUsu.Usu_Ejercicio;
                    SesionUsu.Modifica_Ejercicio = false;
                    SesionUsu.Inicio = false;
                }
                else
                    ddlUsu_Ejercicio.SelectedValue = SesionUsu.Usu_Ejercicio;


            }




        }
        #region <Funciones y Sub>
        private void Inicializar()
        {
            string siteMap = string.Empty;
            try
            {


                if (Session["Usuario"] == null)
                    Response.Redirect(" /Acceso.aspx");
                else
                {
                    SesionUsu = (Sesion)Session["Usuario"];

                    lblUsuario.Text = SesionUsu.Nombre_Completo;
                    lblCorreo.Text = SesionUsu.Correo_UNACH;
                    imgFoto.ImageUrl = SesionUsu.Link_Foto; //"https://sysweb.unach.mx/SIE/Fotos/GUGL821221428222.JPG";
                    //if (imgFoto.ImageUrl.Length < 100)
                    //    imgFoto.ImageUrl = "";
                    
                    if (SesionUsu.Usu_TipoUsu == "2")
                        lblTipoUsu.Text = "Usuario Administrador";
                    else if (SesionUsu.Usu_TipoUsu == "3")
                        lblTipoUsu.Text = "Usuario Super Administrador";
                    else if (SesionUsu.Usu_TipoUsu == "4")
                        lblTipoUsu.Text = "Usuario solo consulta";
                    else if (SesionUsu.Usu_TipoUsu == "6")
                        lblTipoUsu.Text = "Usuario Tesoreria";
                    else if (SesionUsu.Usu_TipoUsu == "1")
                        lblTipoUsu.Text = "Usuario Dependencia";


                    menu.NombreMenu = "MenuTop";
                    menu.UsuarioNombre = SesionUsu.Usu_Nombre;
                    menu.Grupo = 15830;


                    siteMap = "ArchivosMenu/Web" + SesionUsu.Usu_Nombre + ".sitemap";


                    string fullPath = Path.Combine(Server.MapPath("~"), siteMap);
                    if (!File.Exists(fullPath))
                        CN_mnu.GenerateXMLFile(menu, fullPath);

                    XmlSiteMapProvider testXmlProvider = new XmlSiteMapProvider();
                    NameValueCollection providerAttributes = new NameValueCollection(1);
                    providerAttributes.Add("siteMapFile", siteMap);
                    testXmlProvider.Initialize("MyXmlSiteMapProvider", providerAttributes);
                    testXmlProvider.BuildSiteMap();
                    SiteMapDataSource smd = new SiteMapDataSource();
                    smd.ShowStartingNode = false;
                    smd.Provider = testXmlProvider;
                    SiteMapPath1.Provider = testXmlProvider;
                    SiteMapPath2.Provider = testXmlProvider;




                    menu1.DataSource = smd;
                    menu1.DataBind();

                }
            }
            catch (Exception ex)
            {

                //lblMsjE.Text = ex.Message;
            }
        }
        #endregion

        protected void MenuTop_MenuItemClick(object sender, MenuEventArgs e)
        {

        }

        protected void btnSistemas_Click(object sender, EventArgs e)
        {
            //if (ddlSistemas.SelectedValue != "X")
            //    Response.Redirect(ddlSistemas.SelectedValue);
        }

        protected void bttnCerrarSesion_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("~/Acceso.aspx", false);
        }

        protected void mnu_ItemDataBound(object sender, System.Web.UI.WebControls.RepeaterItemEventArgs e)
        {
            //smd.ShowStartingNode = false;
            //smd.Provider = testXmlProvider;
            //SiteMapPath1.Provider = testXmlProvider;

            RepeaterItem item = e.Item;
            if ((item.ItemType == ListItemType.Item) || (item.ItemType == ListItemType.AlternatingItem))
            {
                SubMenu = (Repeater)item.FindControl("SubMenu");
                SiteMapNode drv = (SiteMapNode)item.DataItem;
                SubMenu.DataSource = drv.ChildNodes;
                SubMenu.DataBind();
            }
        }

        protected void SubMenu_ItemDataBound(object sender, System.Web.UI.WebControls.RepeaterItemEventArgs e)
        {
            //smd.ShowStartingNode = false;
            //smd.Provider = testXmlProvider;
            //SiteMapPath1.Provider = testXmlProvider;

            RepeaterItem item = e.Item;
            if ((item.ItemType == ListItemType.Item) || (item.ItemType == ListItemType.AlternatingItem))
            {
                SubSubMenu = (Repeater)item.FindControl("SubSubMenu");
                SiteMapNode drv = (SiteMapNode)item.DataItem;
                SubSubMenu.DataSource = drv.ChildNodes;
                SubSubMenu.DataBind();
            }
        }

        protected void BusyBoxButton1_Click(object sender, EventArgs e)
        {
            SesionUsu.Usu_Ejercicio = ddlUsu_Ejercicio.SelectedValue;
            SesionUsu.Modifica_Ejercicio = true;
            string currentPage = Request.UrlReferrer.ToString(); //this.Page.Request.AppRelativeCurrentExecutionFilePath;
            Response.Redirect(currentPage);
        }

    }
}
