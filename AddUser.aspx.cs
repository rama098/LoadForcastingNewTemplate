using Microsoft.SqlServer.Server;
using SqlCmdS;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AddUser : System.Web.UI.Page
{
     static SqlCmd SqlCmds=new SqlCmd();
    static string[] Param = new string[40];
    static string[] PName = new string[40];
    static int Count = 0;
    static string login_user = "";
    static alertmsg msg = new alertmsg();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(HttpContext.Current.Session["USER_ID"] as string))
        {
            Response.Redirect("Login.aspx");
        }
        else
        {
            login_user = HttpContext.Current.Session["userName"].ToString();
        }
    }
    public class getdata
    {
        public string id { get; set; }
        public string name { get; set; }

    }
    [System.Web.Services.WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<getdata> getdetails(string id)
    {
        List<getdata> d = new List<getdata>();

        try
        {
            Param[0] = id;
            PName[0] = "@ID";
            DataTable dt = SqlCmds.SelectData("SP_ADDUSER_Q1", Param, PName, Count = 1);

            foreach (DataRow dr in dt.Rows)
            {
                getdata detials = new getdata();
                detials.id = dr["ID"].ToString();
                detials.name = dr["NAME"].ToString();
                d.Add(detials);
            }
        }
        catch (Exception ex)
        {

        }


        return d;
    }
    [System.Web.Services.WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<getdata> getroles()
    {
        List<getdata> d = new List<getdata>();
        try
        {
            DataTable dt = SqlCmds.SelectData("SP_ADDUSER_Q2", Param, PName, Count =0 );
            foreach (DataRow dr in dt.Rows)
            {
                getdata detials = new getdata();
                detials.id = dr["RID"].ToString();
                detials.name = dr["RNAME"].ToString();
                d.Add(detials);
            }
        }
        catch (Exception ex)
        {

        }
        return d;
    }
    [WebMethod]
    public static string saveuser(string username, string designation, string phonenumber, string email,
    string password, string address, string userfrom, string masteruser,
    string role, string remarks, string status, string profilename,string base64Image,
    string loginfrom)

    {
        string fileName=""; string uid = ""; string profileImagesDirectory = "";
        try
        {
            DataTable dt = SqlCmds.SelectQuery("SP_ADDUSER_Q3");
            if (dt.Rows.Count > 0)
            {
                uid = dt.Rows[0]["uid"].ToString();
                int numericUid = int.Parse(uid);
                fileName = "ProfileImage_" + (numericUid + 1) + ".jpg";

            }
            if (base64Image.StartsWith("data:image"))
            {
                int base64Index = base64Image.IndexOf("base64,") + 7;
                base64Image = base64Image.Substring(base64Index);
            }
            string baseDirectory = AppDomain.CurrentDomain.BaseDirectory;
             profileImagesDirectory = Path.Combine(baseDirectory, "assets", "images", "ProfileImages");
            Directory.CreateDirectory(profileImagesDirectory);

            string fullFilePath = Path.Combine(profileImagesDirectory, fileName);
            byte[] fileBytes = Convert.FromBase64String(base64Image);
            System.IO.File.WriteAllBytes(fullFilePath, fileBytes);
            Param[0] = username; PName[0] = "@username";
            Param[1] = designation; PName[1] = "@designation";
            Param[2] = phonenumber; PName[2] = "@phonenumber";
            Param[3] = email; PName[3] = "@email";
            Param[4] = Encryptus(password); PName[4] = "@password";
            Param[5] = address; PName[5] = "@address";
            if (userfrom == "1"){Param[6] = "MASTER_ZONE"; PName[6] = "@userfrom";}
            else if(userfrom == "2"){ Param[6] = "MASTER_CIRCLE"; PName[6] = "@userfrom";}
            else if (userfrom == "3"){ Param[6] = "MASTER_DIVISION"; PName[6] = "@userfrom";}
            else if (userfrom == "4"){Param[6] = "MASTER_ESCOMS"; PName[6] = "@userfrom"; }
            else if (userfrom == "5"){ Param[6] = "MSTGENSTATIONSTN"; PName[6] = "@userfrom";}
            Param[7] = masteruser; PName[7] = "@masteruser";
            Param[8] = role; PName[8] = "@role";
            Param[9] = remarks; PName[9] = "@remarks";
            Param[10] = status; PName[10] = "@status";
            Param[11] = fileName; PName[11] = "@imagename";
            Param[12] = loginfrom; PName[12] = "@loginfrom";
            Param[13] = profileImagesDirectory + "/" + fileName; PName[13] = "@profilepath";
            Param[14] = login_user; PName[14] = "@addedby";

            int i = SqlCmds.ExecNonQuery("SP_ADDUSER_Q4", Param, PName, Count = 15);
            if (i > 0)
            {
                return "User Saved Successfully";
            }
            else
            {
                return "Failed To Save the User";
            }
        }
        catch (Exception ex)
        {
            return ex.Message;
        }

    }
    private static string Encryptus(string password)
    {
        string EncryptionKey = "TVDCOMKPTCLKARN123";
        byte[] clearBytes = Encoding.Unicode.GetBytes(password);
        using (Aes encryptor = Aes.Create())
        {
            Rfc2898DeriveBytes pdb = new Rfc2898DeriveBytes(EncryptionKey, new byte[] { 0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76 });
            encryptor.Key = pdb.GetBytes(32);
            encryptor.IV = pdb.GetBytes(16);
            using (MemoryStream ms = new MemoryStream())
            {
                using (CryptoStream cs = new CryptoStream(ms, encryptor.CreateEncryptor(), CryptoStreamMode.Write))
                {
                    cs.Write(clearBytes, 0, clearBytes.Length);
                    cs.Close();
                }
                password = Convert.ToBase64String(ms.ToArray());
            }
        }
        return password;
    }

    [System.Web.Services.WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string DECPASS(string pass)
    {
        string password = pass;
        string EncryptionKey = "TVDCOMKPTCLKARN123";
        byte[] cipherBytes = Convert.FromBase64String(password);
        using (Aes encryptor = Aes.Create())
        {
            Rfc2898DeriveBytes pdb = new Rfc2898DeriveBytes(EncryptionKey, new byte[] { 0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76 });
            encryptor.Key = pdb.GetBytes(32);
            encryptor.IV = pdb.GetBytes(16);
            using (MemoryStream ms = new MemoryStream())
            {
                using (CryptoStream cs = new CryptoStream(ms, encryptor.CreateDecryptor(), CryptoStreamMode.Write))
                {
                    cs.Write(cipherBytes, 0, cipherBytes.Length);
                    cs.Close();
                }
                password = Encoding.Unicode.GetString(ms.ToArray());
            }
        }
        return password;
    }

    [WebMethod]
    //method to get the detials to bind for the handsontable
    public static object BindData()
    {
        try
        {
            
            DataTable dt1 = SqlCmds.SelectQuery("SP_ADDUSER_Q5");
            if (dt1 != null)
            {
                object[][] obj = new object[100][];

                int rowCount = 0, colCount = 0;
                rowCount = dt1.Rows.Count;
                colCount = dt1.Columns.Count;

                obj = new object[rowCount][];
                for (int currentrow = 0; currentrow < rowCount; currentrow++)
                {
                    obj[currentrow] = new object[colCount];
                    for (int currentcolumn = 0; currentcolumn < colCount; currentcolumn++)
                    {
                        obj[currentrow][currentcolumn] = dt1.Rows[currentrow][currentcolumn];
                    }
                }

                return obj;
            }
            else
            {
                return "no data found";
            }
        }
        catch (Exception ex)
        {
            return ex.Message;
        }
    }
}