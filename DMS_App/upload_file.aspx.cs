using System;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;

namespace DMS_App
{
    public partial class upload_file : System.Web.UI.Page
    {
        // Connection string from Web.config
        string connStr = ConfigurationManager.ConnectionStrings["DMS"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void BtnUpload_Click(object sender, EventArgs e)
        {
            try
            {
                // Validation
                if (string.IsNullOrEmpty(txtFileCode.Text.Trim()))
                {
                    ShowMessage("File Code is required.", false);
                    return;
                }
                if (!fuDocument.HasFile)
                {
                    ShowMessage("Please select a file to upload.", false);
                    return;
                }

                // File Details
                string originalFileName = Path.GetFileName(fuDocument.FileName);
                string fileExtension = Path.GetExtension(originalFileName).TrimStart('.').ToLower();
                long fileSize = fuDocument.PostedFile.ContentLength;
                string storedName = Guid.NewGuid().ToString() + "_" + originalFileName;
                string uploadFolder = Server.MapPath("~/Uploads/");
                string filePath = "/Uploads/";

                // Create folder if not exists
                if (!Directory.Exists(uploadFolder))
                    Directory.CreateDirectory(uploadFolder);

                // Save file to server
                fuDocument.SaveAs(uploadFolder + storedName);

                // Get next FileID
                int newFileID = GetNextFileID();

                // Save to Database
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO [DMS].[dbo].[upload_file] 
                (FileCode, FileName, FileType, FilePath, FileSize, 
                 Description, Tags, Status, IsDelete, UploadedBy, CreatedAt, UpdatedAt) 
                VALUES 
                (@FileCode, @FileName, @FileType, @FilePath, @FileSize, 
                 @Description, @Tags, @Status, @IsDelete, @UploadedBy, @CreatedAt, @UpdatedAt)";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@FileCode", txtFileCode.Text.Trim());
                    cmd.Parameters.AddWithValue("@FileName", txtFileName.Text.Trim());
                    cmd.Parameters.AddWithValue("@FileType", fileExtension);
                    cmd.Parameters.AddWithValue("@FilePath", filePath);
                    cmd.Parameters.AddWithValue("@FileSize", fileSize);
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@Tags", txtTags.Text.Trim());
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                    cmd.Parameters.AddWithValue("@IsDelete", 0);
                    cmd.Parameters.AddWithValue("@UploadedBy", 1); // Replace with Session UserID
                    cmd.Parameters.AddWithValue("@CreatedAt", DateTime.Now);
                    cmd.Parameters.AddWithValue("@UpdatedAt", DateTime.Now);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                ShowMessage("✅ File uploaded successfully!", true);
                ClearForm();
            }
            catch (Exception ex)
            {
                ShowMessage("❌ Error: " + ex.Message, false);
            }
        }

        private int GetNextFileID()
        {
            int nextID = 1;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT ISNULL(MAX(FileID), 0) + 1 FROM [DMS].[dbo].[upload_file]";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                nextID = Convert.ToInt32(cmd.ExecuteScalar());
            }
            return nextID;
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isSuccess ? "alert-success" : "alert-error";
            lblMessage.Visible = true;
        }

        private void ClearForm()
        {
            txtFileCode.Text = "";
            txtFileName.Text = "";
            txtDescription.Text = "";
            txtTags.Text = "";
            ddlStatus.SelectedIndex = 0;
        }
    }
}