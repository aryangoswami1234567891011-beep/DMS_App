using System;
using System.IO;
using System.Web.UI;

namespace DMS_App
{
    public partial class DMSHome : Page
    {
        // Fix: Make field readonly
        private readonly string _connStr = System.Configuration.ConfigurationManager.ConnectionStrings["DMS"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Your data loading logic (ltlTotalEmp.Text, etc.) goes here
            }
        }

        // FIX: This solves "The name 'GetActiveClass' does not exist"
        public string GetActiveClass(string pageName)
        {
            string currentPage = Path.GetFileName(Request.Url.AbsolutePath);
            if (string.IsNullOrEmpty(currentPage)) currentPage = "DMSHome.aspx";

            return currentPage.Equals(pageName, StringComparison.InvariantCultureIgnoreCase) ? "active" : "";
        }
    }
}