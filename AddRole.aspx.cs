using Newtonsoft.Json;
using SqlCmdS;
using System;
using System.Activities.Statements;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Security.Cryptography;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


public partial class AddRole : System.Web.UI.Page
{
    static SqlCmd SQLcmd = new SqlCmd();
    static string[] Param = new string[50];
    static string[] PName = new string[50];
    static int Count = 0;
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
    [WebMethod]
    public static string SaveData(List<Dictionary<string, string>> fields, string BtnType, string mid)
    {
        try
        {
            DataTable dtFields =TableData.ConvertDataTable(fields);

            Param[0] = dtFields.Rows[0]["Name"].ToString();
            Param[1] = dtFields.Rows[0]["fullName"].ToString();
            Param[2] = dtFields.Rows[0]["Order"].ToString();
            Param[3] = dtFields.Rows[0]["cmt"].ToString();
            Param[4] = dtFields.Rows[0]["MenuStatus"].ToString();
            Param[5] = BtnType.Trim();
            Param[6] = mid;
            Param[7] = user;

            string[] PName = { "@RNAME", "@FULL_NAME", "@RODER", "@COMMENTS", "@STATUS", "@MethodType", "@RID", "@ADDEDBY" };


            return SQLcmd.ExecNonQuery("[SP_INSERT_ROLES_Q1]", Param, PName, Count = 8) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";

        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }

    }
  
    [WebMethod]
    public static object BindData()
    {
        object[][] obj = new object[0][];
        try
        {
            return SQLcmd.SelectData("SP_BIND_DATA_Q3", Param, PName, Count = 0).Rows.Count > 0 ? SQLcmd.SelectData("SP_BIND_DATA_Q3", Param, PName, Count = 0).AsEnumerable().Select(row => row.ItemArray).ToArray() : obj;
        }
        catch (Exception ex)
        {

        }
        return obj;
    }
    [WebMethod]
    public static string DeleteData(string DeleteRoleID)
    {
        try
        {
            Param[0] = DeleteRoleID;
            PName[0] = "@RID";
            return SQLcmd.ExecNonQuery("SP_DELETE_ROLE_Q1", Param, PName, Count = 1) > 0 ? "delete" : "";

        }
        catch (Exception ex) { }
        return "";
    }
    [WebMethod]
    public static string BindAssignData()
    {

        string Menu = "<div><input type='checkbox' id='fullAccess' class='form-check-input' onclick='FullAccessHandler(this);'> <label class='form-label'>FullAccess</label></div>&nbsp";

        try
        {
            DataTable Menudt = SQLcmd.SelectData("SP_BIND_ASSIGN_DATA_Q1", Param, PName, Count = 0);

            if (Menudt.Rows.Count > 0)
            {
                foreach (DataRow menuRow in Menudt.Rows)
                {
                    // Main menu
                    string mainMenuHtml = $@"
                <section class='col-12'>
                    <div class='panel panel-inverse'>
                        <div class='panel-title panel-heading'>
                            &nbsp;&nbsp;&nbsp;&nbsp;
                            <input class='form-check-input' onclick='checkMain(this)' type='checkbox' id='{menuRow["MID"]}' value='{menuRow["MID"]}M'>
                            &nbsp;&nbsp;
                            <label class='form-check-label'>{menuRow["MNAME"]}</label>
                        </div>
                        <div class='panel-body'>
                      
                            <div class='row' id='childContainer_{menuRow["MID"]}'>
            ";

                    // Submenus
                    string subMenuHtml = "";
                    string[] subMenuIds = menuRow["SMID"].ToString().Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);

                    foreach (string smid in subMenuIds)
                    {
                        Param[0] = smid.Trim();
                        PName[0] = "@SMID";
                        DataTable subMenuDt = SQLcmd.SelectData("[SP_BIND_ASSIGN_DATA_Q2]", Param, PName, Count = 1);

                        if (subMenuDt.Rows.Count > 0)
                        {
                            DataRow subMenuRow = subMenuDt.Rows[0];
                            string[] nestedSubMenuIds = subMenuRow["NSMID"].ToString().Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);

                            string nestedSubMenuHtml = "";
                            foreach (string nsmid in nestedSubMenuIds)
                            {
                                Param[0] = nsmid.Trim();
                                PName[0] = "@NSMID";
                                DataTable nestedSubMenuDt = SQLcmd.SelectData("[SP_BIND_ASSIGN_DATA_Q3]", Param, PName, Count = 1);

                                if (nestedSubMenuDt.Rows.Count > 0)
                                {
                                    nestedSubMenuHtml += $@"
                                <ul style='list-style: none;'>
                                    <li style='margin-top: 1em;'>
                                        <label class='form-label'>
                                            <input type='checkbox' class='subOption' onclick='Nested(this)' value='{nsmid}'>
                                            &nbsp;{nestedSubMenuDt.Rows[0]["NSMNAME"]}
                                        </label>
                                    </li>
                                </ul>";
                                }
                            }

                            subMenuHtml += $@"
                        <div class='col-4 sub'>
                            <ul class='maniul' style='list-style: none;'>
                                <li style='margin-top: 1em;'>
                                    <input type='checkbox' class='option' onclick='submenuClick(this)' value='{subMenuRow["SMID"]}'>
                                    &nbsp;
                                    <label style='font-weight: bold;'>{subMenuRow["SMNAME"]}</label>
                                    {nestedSubMenuHtml}
                                </li>
                            </ul>
                        </div>";
                        }
                    }

                    // Closing divs for the main menu
                    string closingDivs = @"
                            </div>
  
                        </div>
                    </div>
                </section>";

                    Menu += mainMenuHtml + subMenuHtml + closingDivs;
                }
            }
        }
        catch (Exception ex)
        {

        }

        return Menu;

    }
    public class MenuSection
    {
        public string SectionName { get; set; }
        public string sectionId { get; set; }
        public List<SubCheckbox> SubCheckboxes { get; set; }
    }
    public class SubCheckbox
    {
        public string SubmenuVal { get; set; }
        public List<string> ChildCheckboxes { get; set; }
    }
    [WebMethod]
    public static string SaveModal(string jsonData, string roleId)
    {
        try
        {
            string finalText = "";


            if (jsonData == "[\"fullAccess\"]")
            {
                finalText = "fullAccess";
            }
            else
            {
                var menuData = JsonConvert.DeserializeObject<List<MenuSection>>(jsonData);
                foreach (var section in menuData)
                {
                    string sectionId = section.sectionId;
                    string SemiFinalText = "";

                    foreach (var subSection in section.SubCheckboxes)
                    {
                        string SubMenu = subSection.SubmenuVal;
                        string ChildMenu = string.Join(",", subSection.ChildCheckboxes);


                        SemiFinalText += $"[{SubMenu}:{ChildMenu}],";
                    }

                    SemiFinalText = SemiFinalText.TrimEnd(',');
                    finalText += $"{{{sectionId}{SemiFinalText}}},";
                }


                finalText = finalText.TrimEnd(',');
            }


            Param[0] = finalText;
            Param[1] = roleId;
            PName[0] = "@MENU_IDS";
            PName[1] = "@Roles";


            return SQLcmd.ExecNonQuery("SP_ASSIGN_DATA_Q2", Param, PName, Count = 2) > 0 ? "saved" : "";
        }
        catch (Exception ex)
        {
            return "error: " + ex.Message;
        }
    }

    [WebMethod]
    public static object btnAssign(string roleId)
    {
        object[][] obj = new object[0][];
        try
        {
            Param[0] = roleId;
            PName[0] = "@RID";
            return SQLcmd.SelectData("SP_BIND_MENU_DATA_Q1", Param, PName, Count = 1).Rows.Count > 0 ? SQLcmd.SelectData("SP_BIND_MENU_DATA_Q1", Param, PName, Count = 1).AsEnumerable().Select(row => row.ItemArray).ToArray() : obj;

        }
        catch (Exception ex) { }
        return obj;
    }
}