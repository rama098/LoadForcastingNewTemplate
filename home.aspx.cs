using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Script.Services;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class home : System.Web.UI.Page
{
	static string user = "";
	protected void Page_Load(object sender, EventArgs e)
	{
		if (string.IsNullOrEmpty(HttpContext.Current.Session["USER_ID"] as string))
		{
			Response.Redirect("Login.aspx");
		}
		else
		{

			string newSession = HttpContext.Current.Session["SessionId"].ToString();
			int userId = Convert.ToInt32(HttpContext.Current.Session["UserId"]);
			user = HttpContext.Current.Session["userName"].ToString();
		}
	}

    [System.Web.Services.WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static void ClearLogoutSessions()
    {
        if (HttpContext.Current.Session["UserId"] != null)
        {
            // Try parsing the UserId to an integer
            int userId;
            if (Int32.TryParse(HttpContext.Current.Session["UserId"].ToString(), out userId))
            {
                SessionManager.InvalidateSession(userId);
                HttpContext.Current.Session.Abandon();
                FormsAuthentication.SignOut();
            }
        }
    }

	protected void txtMonthYear_TextChanged(object sender, EventArgs e)
	{
		// You can access the updated value from the TextBox here
		string selectedMonthYear = txtMonthYear.Text;

		// Process the selected month and year
		Response.Write("Selected Month-Year: " + selectedMonthYear);
	}

	protected void BtnMonthChangeView_Click(object sender, EventArgs e)
	{

	}

	protected void BtnMonthChangeView_Click1(object sender, EventArgs e)
	{

	}
}