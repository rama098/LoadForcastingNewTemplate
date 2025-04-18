using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class home1 : System.Web.UI.Page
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
}