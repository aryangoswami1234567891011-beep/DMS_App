using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Script.Serialization;
using System.Web.UI;
namespace HMS
{
    public partial class Login : Page
    {
        private string ConStr =>
            ConfigurationManager.ConnectionStrings["DMS"]?.ConnectionString
            ?? throw new InvalidOperationException("Connection string 'DMS' not found in Web.config.");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UserID.Focus();
            }
        }
        protected void Btn_Login_Click(object sender, EventArgs e)
        {
            string userId = UserID.Text.Trim();
            string pwd = Password.Text.Trim();
            if (string.IsNullOrEmpty(userId) || string.IsNullOrEmpty(pwd))
            {
                lblStatus.Text = "Please enter User ID and Password.";
                return;
            }
            try
            {
                using (SqlConnection connection = new SqlConnection(ConStr))
                {
                    connection.Open();
                    string query = @"SELECT role FROM UserMst 
                                     WHERE User_Id  = @UserId 
                                     AND   Password = @Password 
                                     AND   ISactive = '1'";
                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.Parameters.AddWithValue("@Password", pwd);
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string role = reader["role"].ToString();
                                Session["User_ID"] = userId;   // existing
                                Session["UserID"] = userId;   // ✅ added for DMS Records page check
                                Session["role"] = role;
                                Response.Redirect("~/DMSHome.aspx"); // ✅ redirect to Dashboard
                            }
                            else
                            {
                                lblStatus.Text = "Invalid User ID or Password.";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Error: " + ex.Message;
            }
        }
        public void ClearText()
        {
            UserID.Text = "";
            Password.Text = "";
            lblStatus.Text = "";
            if (ddlRoles != null && ddlRoles.Items.Count > 0)
                ddlRoles.SelectedIndex = 0;
        }
        private void ShowMessageBox(string message, string type)
        {
            string encodedMessage = new JavaScriptSerializer().Serialize(message);
            ClientScript.RegisterStartupScript(
                this.GetType(),
                "Popup",
                $"ShowMessageBox({encodedMessage}, '{type}');",
                true);
        }
    }
}
