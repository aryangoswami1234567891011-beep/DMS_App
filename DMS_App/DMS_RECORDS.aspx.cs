using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace DMS_App
{
    public partial class DMS_RECORDS : Page
    {
        private readonly string connStr =
            ConfigurationManager.ConnectionStrings["DMS"].ConnectionString;
        #region Page Load
        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ Block direct URL access
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadDocuments();
            }
        }
        #endregion
        #region Load Documents
        private void LoadDocuments(string searchName = "", string docType = "", string status = "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(@"
    SELECT DocID, DocName, DocType, FilePath,
           UploadedBy, UploadDate, Status, Remarks
    FROM   tbl_Documents
    WHERE  (@DocName = '' OR DocName LIKE '%' + @DocName + '%')
      AND  (@DocType = '' OR DocType = @DocType)
      AND  (@Status  = '' OR Status  = @Status)
    ORDER BY UploadDate DESC", con))
                    {
                        da.SelectCommand.CommandType = CommandType.Text;
                        da.SelectCommand.Parameters.AddWithValue("@DocName", searchName);
                        da.SelectCommand.Parameters.AddWithValue("@DocType", docType);
                        da.SelectCommand.Parameters.AddWithValue("@Status", status);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvDocuments.DataSource = dt;
                        gvDocuments.DataBind();
                        int count = dt.Rows.Count;
                        lblRecordCount.Text = count + (count == 1 ? " Record" : " Records");
                    }
                }
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                lblAlert.Text = "Error: " + ex.Message;
                lblAlert.CssClass = "alert-msg alert-danger";
            }
        }
        #endregion
        #region Button Events
        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            gvDocuments.PageIndex = 0;
            LoadDocuments(
                searchName: txtSearch.Text.Trim(),
                docType: ddlDocType.SelectedValue,
                status: ddlStatus.SelectedValue
            );
        }
        protected void BtnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlDocType.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            gvDocuments.PageIndex = 0;
            pnlAlert.Visible = false;
            LoadDocuments();
        }
        #endregion
        #region GridView Paging
        protected void GvDocuments_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvDocuments.PageIndex = e.NewPageIndex;
            LoadDocuments(
                searchName: txtSearch.Text.Trim(),
                docType: ddlDocType.SelectedValue,
                status: ddlStatus.SelectedValue
            );
        }
        #endregion
    }
}
