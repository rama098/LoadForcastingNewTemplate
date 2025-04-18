using connection;
using SqlCmdS;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Script.Services;
using System.Web.Security;
using System.Web.SessionState;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

public partial class login : System.Web.UI.Page
{
    sms SMSMessage = new sms();
    static sms SMSMessage1 = new sms();
    static SqlCmd SqlCmd = new SqlCmd();
    static string[] Param = new string[30];
    static string[] PName = new string[30];
    static int Count = 0;
    static string msg = "";
    protected void Page_Load(object sender, EventArgs e)
    {
    }
    [System.Web.Services.WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string btnOfficerLogin(string userName, string password, string flag)
    {
        try
        {
            msg = loginMethod("OFFICER", userName, password, flag);
            return msg;
        }
        catch (Exception ex)
        {
            // Log exception (consider logging stack trace)
            return "Error: " + ex.Message;
        }
    }

    [System.Web.Services.WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string btnIppLogin(string userName, string password, string flag)
    {
        try
        {
            msg = "";
            msg = loginMethod("IPP", userName, password, flag);
            return msg;
        }
        catch (Exception ex)
        {
            // Log exception (consider logging stack trace)
            return "Error: " + ex.Message;
        }
    }
    public static string loginMethod(string type, string userName, string password, string flag)
    {
        msg = "";
        try
        {
            if (string.IsNullOrEmpty(userName) || string.IsNullOrEmpty(password))
            {
                return "Please enter all details";
            }
            Param[0] = userName;
            PName[0] = "@USER_NAME";
            Param[1] = type;
            PName[1] = "@USER_TYPE";
            DataTable dt1 = SqlCmd.SelectData("SP_LOGINFRM_Q1", Param, PName, Count = 2);
            if (dt1.Rows.Count == 0)
            {
                return "Please Enter Valid User Name...!";
            }
            string name = dt1.Rows[0]["UNAME"].ToString();
            string cipher = Decrypt(dt1.Rows[0]["PASSWORD"].ToString());
            int miscount = string.IsNullOrEmpty(dt1.Rows[0]["MISMACH_COUNT"].ToString())
                ? 0 : Convert.ToInt32(dt1.Rows[0]["MISMACH_COUNT"]);
            DateTime? mismatchDate = string.IsNullOrEmpty(dt1.Rows[0]["MISMACH_DATE"].ToString())
    ? (DateTime?)null
    : Convert.ToDateTime(dt1.Rows[0]["MISMACH_DATE"].ToString());
            if (password != cipher)
            {
                IncrementMismatchCount(miscount, userName, type);
                return msg;
            }
            if (miscount >= 5 && mismatchDate.HasValue && DateTime.Now < mismatchDate.Value.AddHours(3))
            {
                TimeSpan timeLeft = mismatchDate.Value.AddHours(3) - DateTime.Now;
                return msg = $"Account blocked for {timeLeft.Hours} hours and {timeLeft.Minutes} minutes.";
            }
            int userId = Convert.ToInt32(dt1.Rows[0]["UID"]);
            if (flag == "Second")
            {
                SessionManager.InvalidateSession(userId);
            }
            var existingSession = SessionManager.GetActiveSession(userId);
            if (!string.IsNullOrEmpty(existingSession))
            {
                return "EXISTS";
            }
            var newSession = SessionManager.CreateSession(userId);
            HttpContext.Current.Session["SessionId"] = newSession;
            HttpContext.Current.Session["UserId"] = userId;

            if (miscount >= 5 && mismatchDate.HasValue && DateTime.Now >= mismatchDate.Value.AddHours(3))
            {
                ResetMismatchCount(userName, type);
            }
            if (userName.Equals(name, StringComparison.OrdinalIgnoreCase))
            {
                ResetMismatchCount(userName, type);
                InitializeSession(dt1);
                return "Y";
            }
        }
        catch (Exception ex)
        {
            msg = "An error occurred. Please try again.";
        }
        return msg;
    }

    private static string IncrementMismatchCount(int miscount, string empId, string type)
    {
        try
        {
            miscount = Math.Min(miscount + 1, 5);
            Param[0] = empId;
            PName[0] = "@USER_NAME";
            PName[1] = "@MISMACH_COUNT";
            Param[1] = miscount.ToString();
            Param[2] = type;
            PName[2] = "@USER_TYPE";
            SqlCmd.ExecNonQuery("SP_LOGINFRM_Q3", Param, PName, Count = 3);
            if (miscount < 5)
                msg = $"Invalid credentials. You have {5 - miscount} attempts left.";
            else
                msg = "Your login attempts are completed. Account is blocked for 3 hours.";
        }
        catch (Exception ex)
        {
        }
        return msg;
    }
    private static void ResetMismatchCount(string empId, string type)
    {
        try
        {
            Param[0] = empId;
            PName[0] = "@USER_NAME";
            Param[1] = type;
            PName[1] = "@USER_TYPE";
            SqlCmd.ExecNonQuery("SP_LOGINFRM_Q2", Param, PName, Count = 2);
        }
        catch (Exception ex)
        {
        }
    }
    private static void InitializeSession(DataTable userData)
    {
        try
        {
            HttpContext.Current.Session["USER_ID"] = userData.Rows[0]["UID"].ToString();
            HttpContext.Current.Session["USERNAME"] = userData.Rows[0]["UNAME"].ToString();
            HttpContext.Current.Session["DESIGNATION"] = userData.Rows[0]["DESIGNATION"].ToString();
            HttpContext.Current.Session["ROLE_ID"] = userData.Rows[0]["ROLE_ID"].ToString();
            HttpContext.Current.Session["PROFILE_FULL_PATH"] = userData.Rows[0]["PROFILE_FULL_PATH"].ToString();
            HttpContext.Current.Session["PROFILE_IMAGE_NAME"] = userData.Rows[0]["PROFILE_IMAGE_NAME"].ToString();
        }
        catch (Exception ex)
        {
        }
    }
    private static string Decrypt(string password)
    {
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
    [System.Web.Services.WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string btnSubmit(string userName, string activeTabTexts)
    {
        msg = "";
        try
        {
            string passsword = "", mobileNO = "", email = "";
            Param[0] = userName; Param[1] = userName;
            PName[0] = "@USER_NAME"; PName[1] = "@USER_EMAIL";
            Count = 2;
            DataTable dt1 = SqlCmd.SelectData("SP_LOGINFRM_Q4", Param, PName, Count);
            if (dt1.Rows.Count > 0)
            {
                userName = dt1.Rows[0]["UNAME"].ToString();
                mobileNO = dt1.Rows[0]["MOBILE_NO"].ToString();
                string Pwd = dt1.Rows[0]["PASSWORD"].ToString();
                passsword = Decrypt(Pwd);
                email = dt1.Rows[0]["EMAIL_ID"].ToString();
                string[] email1 = { dt1.Rows[0]["EMAIL_ID"].ToString() };
                EmailandSMS mailsend = new EmailandSMS();
                mailsend.ForgotPassword(userName, passsword, email1);
                //string filePath = @"" + "D" + ":\\EVACUATION_DOCS\\" + "TBMeeting" + "/" + "September 2024" + "/" + "1229" + "/" + "70" + "/" + "TB MEETING NOTICE_70.pdf";
                //mailsend.mailAndSMSSendWithAttachment(email1, mobileNO, "test", "test", "test", filePath);
                msg = "Y";
                return msg;
            }
            else
            {
                msg = "N";
                return msg;
            }
        }
        catch (Exception Ex)
        {
        }
        finally
        {
        }
        return msg;
    }
}