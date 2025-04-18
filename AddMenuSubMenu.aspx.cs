using Newtonsoft.Json.Linq;
using SqlCmdS;
using System;
using System.Collections.Generic;
using System.Data;
using System.IdentityModel.Protocols.WSTrust;
using System.Linq;
using System.Security.Cryptography;
using System.Security.Policy;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

public partial class AddMenuSubMenu : System.Web.UI.Page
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
    public static List<Data> BindSubMenu()
    {
        List<Data> list = new List<Data>();
        try
        {
            DataTable dt = SQLcmd.SelectData("[SP_BIND_SUBMENU_Q1]", Param, PName, Count = 0);
            list = dt.Rows.Count > 0 ? dt.AsEnumerable().Select(dr => new Data { id = dr["SMID"].ToString(), name = dr["SMNAME"].ToString() }).ToList() : new List<Data>();
        }
        catch (Exception ex) { }
        return list;
    }
    public class Data
    {
        public string id { get; set; }
        public string name { get; set; }

    }
    [WebMethod]
    public static object BindData()
    {
        object[][] obj = new object[0][];
        try
        {
            return SQLcmd.SelectData("SP_BIND_DATA_Q1", Param, PName, Count = 0).Rows.Count > 0 ? SQLcmd.SelectData("SP_BIND_DATA_Q1", Param, PName, Count = 0).AsEnumerable().Select(row => row.ItemArray).ToArray() : obj;
        }
        catch (Exception ex)
        {

        }
        return obj;
    }
    [WebMethod]
    public static string SaveData(List<Dictionary<string, string>> fields, string BtnType, string mid)
    {

        try
        {

            DataTable dtFields = ConvertTable(fields);


            Param[0] = dtFields.Rows[0]["MenuName"].ToString().Trim();
            Param[1] = dtFields.Rows[0]["MenuName"].ToString().Trim();
            Param[2] = dtFields.Rows[0]["MenuType"].ToString();
            Param[3] = (string.IsNullOrEmpty(dtFields.Rows[0]["MenuUrl"].ToString()) || dtFields.Rows[0]["MenuUrl"].ToString() == "#undefined") ? "#" : dtFields.Rows[0]["MenuUrl"].ToString();
            Param[4] = dtFields.Rows[0]["MenuOrder"].ToString();
            Param[5] = dtFields.Rows[0]["MenuStyle"].ToString();
            Param[6] = dtFields.Rows[0]["MenuClass"].ToString();
            Param[7] = dtFields.Rows[0]["MenuStatus"].ToString();
            Param[8] = dtFields.Rows[0]["Comment"].ToString();
            Param[9] = dtFields.Rows[0]["MId"].ToString();
            Param[10] = BtnType.Trim();
            Param[11] = mid;
            Param[12] = user;


            string[] PName = { "@MNAME", "@MVALUE", "@MTYPE", "@MURL", "@MORDER", "@MSTYLE", "@MCLASS", "@STATUS", "@COMMENTS", "@SMID", "@methodType", "@mid", "@ADDEDBY" };
            return SQLcmd.ExecNonQuery("[SP_INSERT_MENU]", Param, PName, Count = 13) > 0 ? (BtnType == "Save" ? "saved" : "Update") : "";

        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }
    }

    [WebMethod]
    public static string DeleteData(string deletMid)
    {

        try
        {
            Param[0] = deletMid;
            PName[0] = "@mid";
            return SQLcmd.ExecNonQuery("SP_DELETE_MENU", Param, PName, Count = 1) > 0 ? "delete" : "";

        }
        catch (Exception ex)
        {

        }
        return "";
    }


    [WebMethod]
    public static object BindSubMenuData()
    {
        object[][] obj = new object[0][];
        try
        {
            return SQLcmd.SelectData("SP_BIND_DATA_Q2", Param, PName, Count = 0).Rows.Count > 0 ? SQLcmd.SelectData("SP_BIND_DATA_Q2", Param, PName, Count = 0).AsEnumerable().Select(row => row.ItemArray).ToArray() : obj;

        }
        catch (Exception ex)
        {

        }
        return obj;
    }

    [WebMethod]
    public static string Save_SubMenu_Data(List<Dictionary<string, string>> fields, string BtnType, string mid)
    {
        try
        {

            DataTable dtFields = ConvertTable(fields);

            Param[0] = dtFields.Rows[0]["SubMenuName"].ToString().Trim();
            Param[1] = dtFields.Rows[0]["SubMenuName"].ToString().Trim();
            Param[2] = (string.IsNullOrEmpty(dtFields.Rows[0]["SubMenuUrl"].ToString()) || dtFields.Rows[0]["SubMenuUrl"].ToString() == "#undefined") ? "#" : dtFields.Rows[0]["SubMenuUrl"].ToString();
            Param[3] = dtFields.Rows[0]["Order"].ToString();
            Param[4] = dtFields.Rows[0]["class"].ToString();
            Param[5] = dtFields.Rows[0]["style"].ToString();
            Param[6] = dtFields.Rows[0]["MenuStatus"].ToString();
            Param[7] = dtFields.Rows[0]["cmt"].ToString();
            Param[8] = BtnType;
            Param[9] = mid;
            Param[10] = dtFields.Rows[0]["NSMId"].ToString();
            Param[11] = dtFields.Rows[0]["MENUTYPE"].ToString();
            Param[12] = user;



            string[] PName = { "@SMNAME", "@SMVALUE", "@SMURL", "@SMORDER", "@SMCLASS", "@SMSTYLE", "@STATUS", "@COMMENTS", "@Methodtype", "@MID", "@NSMID", "@SMTYPE", "@ADDEDBY" };

            return SQLcmd.ExecNonQuery("[SP_INSERT_SUB_MENU_Q1]", Param, PName, Count = 13) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";

        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }
    }

    [WebMethod]
    public static string Delete_SUBMemu_Data(string deletMid)
    {
        try
        {
            Param[0] = deletMid;
            PName[0] = "@mid";
            return SQLcmd.ExecNonQuery("[SP_DELETE_MENU_Q1]", Param, PName, Count = 1) > 0 ? "delete" : "";
        }
        catch (Exception ex)
        {

        }
        return "";
    }
    [WebMethod]
    public static string Save_NestedSubMneu_Data(List<Dictionary<string, string>> fields, string BtnType, string mid)
    {
        try
        {
            DataTable dtFields = ConvertTable(fields);
            if (dtFields.Rows.Count > 0)
            {

                Param[0] = dtFields.Rows[0]["SubMenuName"].ToString().Trim(); Param[1] = dtFields.Rows[0]["SubMenuName"].ToString().Trim(); Param[2] = dtFields.Rows[0]["SubMenuUrl"].ToString();
                Param[3] = dtFields.Rows[0]["Order"].ToString(); Param[4] = dtFields.Rows[0]["class"].ToString(); Param[5] = dtFields.Rows[0]["style"].ToString();
                Param[6] = dtFields.Rows[0]["MenuStatus"].ToString(); Param[7] = dtFields.Rows[0]["cmt"].ToString(); Param[8] = BtnType; Param[9] = mid;
                Param[10] = user;


                string[] PName = { "@NSMNAME", "@NSMVALUE", "@NSMURL", "@NSMORDER", "@NSMCLASS", "@NSMSTYLE", "@STATUS", "@COMMENTS", "@Methodtype", "@NSMID", "@ADDEDBY" };

                return SQLcmd.ExecNonQuery("[SP_INSERT_NESTED_SUB_MENU_Q1]", Param, PName, Count = 11) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";

            }
        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }
        return "";
    }
    public static DataTable ConvertTable(List<Dictionary<string, string>> fields)
    {
        DataTable dt = new DataTable();
        try
        {
            foreach (var row in fields)
            {
                foreach (var key in row.Keys)
                {
                    if (!dt.Columns.Contains(key))
                    {
                        dt.Columns.Add(key);
                    }
                }
            }
            int c = 0;
            dt.Rows.Add();
            foreach (var row in fields)
            {
                foreach (var key in row.Keys)
                {
                    dt.Rows[0][c] = row[key];
                    c++;
                }
            }

        }
        catch (Exception e)
        {

        }
        return dt;
    }
    [WebMethod]
    public static object BindNested_SubMenuData()
    {
        object[][] obj = new object[0][];
        try
        {
            obj = SQLcmd.SelectData("[SP_BIND_DATA_Q4]", Param, PName, Count = 0).Rows.Count > 0 ? SQLcmd.SelectData("SP_BIND_DATA_Q4", Param, PName, Count = 0).AsEnumerable().Select(row => row.ItemArray).ToArray() : obj;
        }
        catch (Exception ex)
        {

        }
        return obj;
    }
    [WebMethod]
    public static string Delete_Nested_SubMemu_Data(string deletMid)
    {
        try
        {
            Param[0] = deletMid;
            PName[0] = "@NSMID";
            return SQLcmd.ExecNonQuery("SP_DELETE_CHILDSUBMENU", Param, PName, Count = 1) > 0 ? "delete" : "";
        }
        catch (Exception ex)
        {

        }
        return "";
    }
    [WebMethod]
    public static List<Data> bindNestedSubMenu()
    {
        List<Data> list = new List<Data>();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_BIND_NESTEDSUBMENU", Param, PName, Count = 0);

            list = dt.Rows.Count > 0 ? dt.AsEnumerable().Select(dr => new Data { id = dr["NSMID"].ToString(), name = dr["NSMNAME"].ToString() }).ToList() : new List<Data>();

        }
        catch (Exception ex)
        {
        }
        return list;
    }
}