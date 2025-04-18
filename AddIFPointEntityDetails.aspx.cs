using Newtonsoft.Json;
using SqlCmdS;
using System;
using System.Activities.Expressions;
using System.Collections.Generic;
using System.Data;
using System.Drawing.Drawing2D;
using System.EnterpriseServices.CompensatingResourceManager;
using System.IdentityModel.Metadata;
using System.Linq;
using System.Runtime.ConstrainedExecution;
using System.Runtime.InteropServices;
using System.Runtime.InteropServices.ComTypes;
using System.Runtime.Remoting.Metadata;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
using System.Security;
using System.Security.Cryptography;
using System.Security.Policy;
using System.ServiceModel.Activities;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.DynamicData;
using System.Web.Services;
using System.Web.Services.Description;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using static TableData;

public partial class AddIFPointEntityDetails : System.Web.UI.Page
{
    static SqlCmd SQLcmd = new SqlCmd();
    static string[] Param = new string[50];
    static string[] PName = new string[50];
    static int Count = 0;
    static string user = "";

    protected void Page_Load(object sender, EventArgs e)
    {

        try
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
        catch (Exception ex)
        {

        }
    }
    [WebMethod]
    public static string SaveData(string consumerName, string GenType, string BtnType, String id)
    {
        try
        {
            if (user == "" || user == null)
            {
                return "login";
            }
            GenType = GenType == "DIST" ? "DIST" :
            GenType == "GEN" ? "GEN" :
            GenType == "TRANS" ? "TRANS" : "";

            Param[0] = consumerName.Trim();
            Param[1] = GenType;
            Param[2] = user;
            Param[3] = BtnType;
            Param[4] = id;

            PName[0] = "@CONSUMERNAME";
            PName[1] = "@GENERATIONTYPE";
            PName[2] = "@ADDBY";
            PName[3] = "@METHODTYPE";
            PName[4] = "@CONSUMERID";
            return SQLcmd.ExecNonQuery("SP_INSERT_CONSUMER_Q1", Param, PName, Count = 5) > 0 ? ((BtnType == "Save") ? "save" : "Update") : "";
        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }

    }

    [WebMethod]
    public static string deleteData(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@CONSUMERID";
            return SQLcmd.ExecNonQuery("SP_DELETE_CONSUMER", Param, PName, Count = 1) > 0 ? "delete" : "";
        }

        catch (Exception ex)
        {

        }
        return "";
    }
    [WebMethod]
    public static List<TableData.Consumer> BindData()
    {
        try
        {
            return SQLcmd.SelectData("SP_BIND_CONSUMER", Param, PName, Count = 0).Rows.Count > 0 ? SQLcmd.SelectData("SP_BIND_CONSUMER", Param, PName, Count = 0).AsEnumerable().Select(row => new TableData.Consumer
            {
                id = row.Field<int>("CONSUMERID"),
                name = row.Field<string>("CONSUMERNAME"),
                gtype = row.Field<string>("GENERATIONTYPE"),
                addedBy = row.Field<string>("ADDBY"),
                addedOn = row.IsNull("ADDON") ? null : row.Field<DateTime>("ADDON").ToString("dd-MM-yyyy"),
            }).ToList() : null;
        }
        catch (Exception ex) { }


        return null;
    }
    [WebMethod]
    public static List<TableData.Gtype> BindGTypeData()
    {
        try
        {
            return SQLcmd.SelectData("SP_BIND_GTYPE_DATA", Param, PName, Count = 0).Rows.Count > 0 ? SQLcmd.SelectData("SP_BIND_GTYPE_DATA", Param, PName, Count = 0).AsEnumerable().Select(row => new TableData.Gtype
            {
                id = row.Field<int>("GID"),
                name = row.Field<string>("GNAME"),
                addby = row.Field<string>("ADDBY"),
                addon = row.IsNull("ADDON") ? null : row.Field<DateTime>("ADDON").ToString("dd-MM-yyyy"),
            }).ToList() : null;
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindUnitType> BindUnitTypeData()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_UNIT_TYPE", Param, PName, Count = 0);

            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindUnitType
                {
                    id = x.Field<int>("id"),
                    UnitType = x.Field<string>("unittype"),
                    addby = x.Field<string>("addedby"),
                    addon = x.IsNull("addedon") ? null : x.Field<DateTime>("addedon").ToString("dd-MM-yyyy")
                }).ToList();
            }
        }
        catch (Exception ex) { }

        return null;
    }
    [WebMethod]
    public static string SaveData1(string generation, string BtnType, string id)
    {
        try
        {
            if (user == "" || user == null)
            {
                return "login";
            }
            Param[0] = generation.Trim();
            Param[1] = BtnType;
            Param[2] = id;
            Param[3] = user;

            PName[0] = "@GNAME";
            PName[1] = "@METHODTYPE";
            PName[2] = "@gid";
            PName[3] = "@ADDBY";
            return SQLcmd.ExecNonQuery("SP_INSERT_GENERATION_Q1", Param, PName, Count = 4) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";
        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }

    }
    [WebMethod]
    public static string deleteData2(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@GID";
            return SQLcmd.ExecNonQuery("SP_DELETE_GENNAME", Param, PName, Count = 1) > 0 ? "delete" : "";
        }
        catch (Exception ex)
        {

        }
        return "";
    }
    [WebMethod]
    public static string SaveData2(string GenName, string BtnType, string id)
    {
        try
        {
            if (user == "" || user == null)
            {
                return "login";
            }
            Param[0] = GenName.Trim();
            Param[1] = BtnType;
            Param[2] = id;
            Param[3] = user;

            PName[0] = "@MGNAME";
            PName[1] = "@METHODTYPE";
            PName[2] = "@MGID";
            PName[3] = "@ADDBY";
            return SQLcmd.ExecNonQuery("SP_INSERT_GENNAME", Param, PName, Count = 4) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";
        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }
    }
    [WebMethod]
    public static List<TableData.Gname> BindGnameData()
    {
        try
        {
            return SQLcmd.SelectData("SP_BIND_GENNAME_Q1", Param, PName, Count = 0).Rows.Count > 0 ? SQLcmd.SelectData("SP_BIND_GENNAME_Q1", Param, PName, Count = 0).AsEnumerable().Select(row => new TableData.Gname
            {
                id = row.Field<int>("MGID"),
                name = row.Field<string>("MGNAME"),
                addby = row.Field<string>("ADDBY"),
                addon = row.IsNull("ADDON") ? null : row.Field<DateTime>("ADDON").ToString("dd-MM-yyyy")
            }).ToList() : null;
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string deleteData3(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@MGID";
            return SQLcmd.ExecNonQuery("SP_DELETE_GENERATION_NAME_Q1", Param, PName, Count = 1) > 0 ? "delete" : "";
        }
        catch (Exception ex)
        {

        }
        return "";
    }

    [WebMethod]
    public static string SaveData3(string GenName, string GType, string GStation, string BtnType, string id)
    {
        try
        {
            if (user == "" || user == null)
            {
                return "login";
            }
            Param[0] = GenName.Trim();
            Param[1] = GType.Trim();
            Param[2] = GStation.Trim();
            Param[3] = BtnType;
            Param[4] = id;
            Param[5] = user;

            PName[0] = "@MGID";
            PName[1] = "@GID";
            PName[2] = "@GSTN_NAME";
            PName[3] = "@METHODTYPE";
            PName[4] = "@GSTID";
            PName[5] = "@ADDBY";
            return SQLcmd.ExecNonQuery("SP_INSERTGSTN_Q1", Param, PName, Count = 6) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";
        }
        catch (Exception ex)
        {
            string duplicateValue = Regex.Match(ex.Message, @"\((.*?)\)").Groups[1].Value;

            return ex.Message.Contains("duplicate key") ? "exits" + duplicateValue : "";
        }

    }

    [WebMethod]
    public static List<TableData.BindGenStation> BindGStationData()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_GENSTATION_DATA_Q1", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindGenStation
                {
                    GSTN_ID = x.Field<int>("GSTN_ID"),
                    GSTN_NAME = x.Field<string>("GSTN_NAME"),
                    GNAME = x.Field<string>("MGNAME"),
                    GID = x.Field<int>("MGID"),
                    MGNAME = x.Field<string>("GNAME"),
                    MGID = x.Field<int>("GID"),
                    ADDBY = x.Field<string>("ADDBY"),
                    ADDON = x.IsNull("ADDON") ? null : x.Field<DateTime>("ADDON").ToString("dd-MM-yyyy")

                }).ToList();


            }
        }
        catch (Exception ex) { }

        return null;
    }
    [WebMethod]
    public static string deleteData4(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@GSTN_ID";
            return SQLcmd.ExecNonQuery("SP_DELETE_GEN_STATION", Param, PName, Count = 1) > 0 ? "delete" : "";
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static string SaveData4(string unitType, string BtnType, string id)
    {
        try
        {
            if (user == "" || user == null)
            {
                return "login";
            }

            Param[0] = unitType.Trim().TrimEnd().TrimStart();
            Param[1] = BtnType;
            Param[2] = id;
            Param[3] = user;

            PName[0] = "@UNITTYPE";
            PName[1] = "@METHODTYPE";
            PName[2] = "@ID";
            PName[3] = "@ADDEDBY";
            return SQLcmd.ExecNonQuery("SP_INSERT_UNITTYPE_Q1", Param, PName, Count = 4) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";
        }
        catch (Exception ex)
        {
            string duplicateValue = Regex.Match(ex.Message, @"\((.*?)\)").Groups[1].Value;
            return ex.Message.Contains("duplicate key") ? "exits" + duplicateValue.ToUpper() : "";
        }
    }


    [WebMethod]
    public static string deleteData5(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@ID";
            return SQLcmd.ExecNonQuery("SP_DELETE_UNITTYPE_Q1", Param, PName, Count = 1) > 0 ? "delete" : "";
        }
        catch (Exception ex) { }
        return "";
    }




    [WebMethod]
    public static string SaveData5(string GenName, string GenType, string Stn, string UnitType, string check, string UnitName, string vol, string BtnType, string GenTypeName, string GenNameText, string id)
    {
        try
        {
            if (user == "" || user == null)
            {
                return "login";
            }
            if (check == "True")
            {
                if (BtnType == "Save")
                {
                    string msg = SaveData3(GenName, GenType, UnitName, BtnType, "");
                    if (msg == "save")
                    {
                        Param[0] = UnitName;
                        PName[0] = "@GSTN_NAME";
                        Stn = SQLcmd.ExecScaler("SP_BINDSTATION_DETAILS", Param, PName, Count = 1);
                    }
                }
                else if (BtnType == "Update")
                {
                    Param[0] = id;
                    PName[0] = "@UID";
                    Stn = SQLcmd.ExecScaler("SP_BINDSTATION_DETAILS_Q1", Param, PName, Count = 1);
                    string msg = SaveData3(GenName, GenType, UnitName, BtnType, Stn);
                }

            }

            string GENRATION = "GEN";
            string GENID = "";
            string GENTYPID = GenTypeName.Substring(0, 2);
            string GENESCOMID = GenNameText.Substring(0, 3);
            Param[0] = GenType;
            PName[0] = "@GID";
            string X = SQLcmd.ExecScaler("[SP_ADDMTRUNITS_Q10]", Param, PName, Count = 1);
            string GENTYPEID = "";

            if (string.IsNullOrEmpty(X))
            {
                GENID = "0001";
                GENTYPEID = "1";
            }
            else
            {
                GENTYPEID = X;
                GENID = X.PadLeft(4, '0');
            }


            string ENTITYID = GENRATION + GENTYPID + GENESCOMID + GENID;


            PName[0] = "@GSTN_ID";
            PName[1] = "@GID";
            PName[2] = "@MGID";
            PName[3] = "@ADDBY";
            PName[4] = "@UNITS";
            PName[5] = "@TYPES";
            PName[6] = "@KPCLGENID";
            PName[7] = "@KPCLENTITY_ID";
            PName[8] = "@VOLTID";
            PName[9] = "@BTNTYPE";
            PName[10] = "@UID";
            PName[11] = "@UnitCheck";

            Param[0] = Stn.Trim();
            Param[1] = GenType.Trim();
            Param[2] = GenName.Trim();
            Param[3] = user;
            Param[4] = UnitName.Trim();
            Param[5] = UnitType.Trim();
            Param[6] = GENTYPEID;
            Param[7] = ENTITYID;
            Param[8] = vol;
            Param[9] = BtnType;
            Param[10] = id;
            Param[11] = check;

            return SQLcmd.ExecNonQuery("SP_INSERT_UNITS_Q1", Param, PName, Count = 12) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";
        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }
    }

    [WebMethod]
    public static List<TableData.BindUnitTypeData> BindUnitsData()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_UNITTYPE", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindUnitTypeData
                {
                    UID = x.Field<int>("UID"),
                    GID = x.Field<int>("GID"),
                    MGID = x.Field<int>("MGID"),
                    GSTN_ID = x.Field<int>("GSTN_ID"),
                    UNITS = x.Field<string>("UNITS"),
                    TYPES = x.Field<int>("TYPES"),
                    UnitType = x.Field<string>("UNITTYPE"),
                    KPCLGENID = x.Field<int>("KPCLGENID"),
                    KPCLENTITY_ID = x.Field<string>("KPCLENTITY_ID"),
                    VOLTID = x.Field<string>("VOLTID"),
                    VoltageClass = x.Field<string>("VOLTAGE_CLASS_NAME"),
                    ADDBY = x.Field<string>("ADDBY"),
                    ADDON = x.IsNull("ADDON") ? null : x.Field<DateTime>("ADDON").ToString("dd-MM-yyyy"),
                    UnitCheck = x.Field<string>("UnitCheck")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }

    [WebMethod]
    public static string deleteData6(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@UID";
            var dataTable = SQLcmd.SelectData("SP_BIND_GSTN_Q1", Param, PName, Count = 1);
            if (dataTable != null && dataTable.Rows.Count > 0)
            {
                if (dataTable.Rows[0]["UnitCheck"].ToString() == "True")
                {
                    string FF = deleteData4(dataTable.Rows[0]["GSTN_ID"].ToString());
                }
            }

            Param[0] = deletid;
            PName[0] = "@UID";
            return SQLcmd.ExecNonQuery("SP_DELETE_GENUNITS", Param, PName, Count = 1) > 0 ? "delete" : "";
        }
        catch (Exception ex)
        {

        }
        return "";
    }

    [WebMethod]
    public static string SaveData6(string Eht, string BtnType, string id)
    {
        try
        {
            if (user == "" || user == null)
            {
                return "login";
            }
            Param[0] = Eht;
            Param[1] = BtnType;
            Param[2] = id;
            Param[3] = user;

            PName[0] = "@TYPE";
            PName[1] = "@BTNTYPE";
            PName[2] = "@ID";
            PName[3] = "@ADDBY";
            return SQLcmd.ExecNonQuery("SP_INSERT_EHT_Q1", Param, PName, Count = 4) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";
        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }
    }
    [WebMethod]
    public static List<TableData.BindEHTType> BindEHTType()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_EHT_Q1", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindEHTType()
                {
                    id = x.Field<int>("ID"),
                    Type = x.Field<string>("TYPE"),
                    addBy = x.Field<string>("ADDBY"),
                    addOn = x.IsNull("ADDON") ? null : x.Field<DateTime>("ADDON").ToString("dd-MM-yyyy")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static string deleteData7(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@ID";

            return SQLcmd.ExecNonQuery("SP_DELETE_EHTTYPE_Q1", Param, PName, Count = 1) > 0 ? "delete" : "";
        }
        catch (Exception ex)
        {

        }
        return "";
    }



    [WebMethod]
    public static List<TableData.BindStationDetails> BindStationDetails(string stn)
    {
        try
        {
            Param[0] = stn;
            PName[0] = "@STATION_ID";
            var dataTable = SQLcmd.SelectData("SP_BIND_STATIONDETAILS", Param, PName, Count = 1);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindStationDetails()
                {
                    VOLTAGE_CLASS_NAME = x.Field<string>("VOLTAGE_CLASS_NAME"),
                    STATION_DATE_OF_COMMISSION = x.IsNull("STATION_DATE_OF_COMMISSION") ? null : x.Field<DateTime>("STATION_DATE_OF_COMMISSION").ToString("dd-MM-yyyy"),
                    TRANSFORMER_CAPACITY_IN_MVA = x.Field<string>("TRANSFORMER_CAPACITY_IN_MVA")
                }).ToList();
            }
        }
        catch (Exception ex) { }

        return null;
    }
    [WebMethod]
    public static string SaveData7(List<Dictionary<string, string>> fields, string BtnType, string id)
    {
        try
        {

            if (user == "" || user == null)
            {
                return "login";
            }
            else
            {
                string[] Param = new string[100];
                string[] PName = new string[100];
                DataTable dt = TableData.ConvertDataTable(fields);


                string GenTypeID = dt.Rows[0]["GenTypeText"].ToString().Substring(0, 2);
                string Escom = dt.Rows[0]["escomText"].ToString().Substring(0, 3);
                string consumerType = dt.Rows[0]["consumer"].ToString();


                string X = string.Empty;
                if (consumerType == "1")
                {
                    Param[0] = dt.Rows[0]["GenType"].ToString();
                    PName[0] = "@GEN_ID";
                    X = SQLcmd.ExecScaler("SP_MSTIF_01", Param, PName, Count = 1);
                }
                else
                {
                    Param[0] = consumerType;
                    PName[0] = "@CONSUMERID";
                    X = SQLcmd.ExecScaler("SP_BIND_GENID_Q1", Param, PName, Count = 1);
                }

                Param[0] = consumerType;
                PName[0] = "@CID";
                string Generation = SQLcmd.ExecScaler("SP_GETGENTYPE", Param, PName, Count = 1);

                string GENTYPEID = string.IsNullOrEmpty(X) ? "1" : X;
                string GENID = string.IsNullOrEmpty(X)
                    ? "0001"
                    : new string('0', Math.Max(0, 4 - X.Length)) + X;


                string con = dt.Rows[0]["consumerText"].ToString();
                string[] tokens = con.Split('-');
                string others = tokens[0].Substring(0, 2);

                string ENTITYID;
                switch (consumerType)
                {
                    case "1":
                        ENTITYID = Generation + GenTypeID + Escom + GENID;
                        break;
                    case "2":
                        ENTITYID = Generation + "EH" + Escom + GENID;
                        break;
                    case "3":
                        ENTITYID = Generation + "IF" + Escom + GENID;
                        break;
                    case "12":
                        ENTITYID = Generation + "RLW" + Escom + GENID;
                        break;
                    case "20":
                        ENTITYID = Generation + "CPP" + Escom + GENID;
                        break;
                    default:
                        ENTITYID = Generation + others + Escom + GENID;
                        break;
                }
                Param[0] = dt.Rows[0]["stn"].ToString();
                PName[0] = "@STATION_ID";
                string StationSl = SQLcmd.ExecScaler("SP_BIND_STNSLNO", Param, PName, Count = 1);

                Param[0] = dt.Rows[0]["zone"].ToString();
                PName[0] = "@ZONE_ID";
                string District = SQLcmd.ExecScaler("SP_BIND_DISTRICT_Q1", Param, PName, Count = 1);

                DateTime date1 = DateTime.ParseExact(dt.Rows[0]["date"].ToString(), "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);


                string[] Param1 = { dt.Rows[0]["escom"].ToString() , dt.Rows[0]["zone"].ToString() , District, dt.Rows[0]["cir"].ToString(), dt.Rows[0]["div"].ToString()
                               , dt.Rows[0]["stn"].ToString(),dt.Rows[0]["vol"].ToString(),dt.Rows[0]["entity"].ToString(),dt.Rows[0]["consumer"].ToString(),dt.Rows[0]["remark"].ToString()
                             ,user,  dt.Rows[0]["Eht"].ToString(),dt.Rows[0]["GenType"].ToString(),dt.Rows[0]["address"].ToString(),dt.Rows[0]["contact"].ToString(), dt.Rows[0]["email"].ToString(),
                            dt.Rows[0]["lat"].ToString(),dt.Rows[0]["long"].ToString(),dt.Rows[0]["capacity"].ToString(),dt.Rows[0]["WOPR"].ToString(),dt.Rows[0]["PPADetails"].ToString(),
                          GENTYPEID,ENTITYID,date1.ToString("yyyy-MM-dd"),StationSl,dt.Rows[0]["stn"].ToString(),BtnType,id};

                string[] PName1 ={ "@COMPID", "@ZONEID", "@DISTID", "@CIRCLEID", "@DIVID", "@SUBSTNID", "@VOLTID", "@IFPOINTNAME", "@CONSUMERID", "@REMARKS", "@ADDBY", "@TYPE_EHT_ID",
                              "@GEN_ID","@ADDRES","@CONTACT","@EMAILID","@LAT","@LONG","@CAPACITY","@PPAWBOA","@PPAESCOM","@GENID", "@ENTITY_ID","@DOC","@STNID","@STATIONCODE","@METHODTYPE","@IFID"};


                return SQLcmd.ExecNonQuery("SP_INSERT_IFPOINT_Q1", Param1, PName1, Count = 28) > 0 ? (BtnType == "Save" ? "save" : "Update") : "";

            }

        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }

    }
    [WebMethod]
    public static List<TableData.BindEntity> BindEnityDetails(string escom, string zone, string cir, string div, string stn, string consumer)
    {
        try
        {
            string[] Param = { escom, zone, cir, div, stn, consumer };
            string[] PName = { "@COMPID", "@ZONEID", "@CIRCLEID", "@DIVID", "@SUBSTNID", "@CONSUMER" };
            var dataTable = SQLcmd.SelectData("SP_BIND_IFPOINT_Q1", Param, PName, Count = 6);

            if (dataTable != null && dataTable.Rows.Count > 0)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindEntity
                {
                    IFID = x.Field<int>("IFID"),
                    COMPID = x.Field<string>("COMPID"),
                    ESCOM_NAME = x.Field<string>("ESCOM_NAME"),
                    ZONEID = x.Field<string>("ZONEID"),
                    ZONE_NAME = x.Field<string>("ZONE_NAME"),
                    DISTID = x.Field<string>("DISTID"),
                    DISTRICT_NAME = x.Field<string>("DISTRICT_NAME"),
                    CIRCLEID = x.Field<string>("CIRCLEID"),
                    CIRCLE_NAME = x.Field<string>("CIRCLE_NAME"),
                    DIVID = x.Field<string>("DIVID"),
                    DIVISION_NAME = x.Field<string>("DIVISION_NAME"),
                    SUBSTNID = x.Field<string>("SUBSTNID"),
                    STATION_NAME = x.Field<string>("STATION_NAME"),
                    VOLTID = x.Field<string>("VOLTID"),
                    VOLTAGE_CLASS_NAME = x.Field<string>("VOLTAGE_CLASS_NAME"),
                    IFPOINTNAME = x.Field<string>("IFPOINTNAME"),
                    doc = x.IsNull("DOC") ? null : x.Field<DateTime>("DOC").ToString("dd-MM-yyyy"),
                    CONSUMERID = x.Field<int>("CONSUMERID"),
                    CONSUMERNAME = x.Field<string>("CONSUMERNAME"),
                    TYPE_EHT_ID = x.Field<int>("TYPE_EHT_ID"),
                    TYPE = x.Field<string>("TYPE"),
                    GEN_ID = x.Field<int>("GEN_ID"),
                    GNAME = x.Field<string>("GNAME"),
                    PPAWBOA = x.Field<string>("PPAWBOA"),
                    PPAESCOM = x.Field<string>("PPAESCOM"),
                    LAT = x.Field<string>("LAT"),
                    LONG = x.Field<string>("LONG"),
                    CAPACITY = x.IsNull("CAPACITY") ? 0f : Convert.ToSingle(x["CAPACITY"]),
                    REMARKS = x.Field<string>("REMARKS"),
                    ADDRES = x.Field<string>("ADDRES"),
                    CONTACT = x.Field<long>("CONTACT"),
                    EMAILID = x.Field<string>("EMAILID"),
                    ADDBY = x.Field<string>("ADDBY"),
                    ADDON = x.IsNull("ADDON") ? null : x.Field<DateTime>("ADDON").ToString("dd-MM-yyyy")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string deleteData8(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@IFID";
            Param[1] = user;
            PName[1] = "@ADDBY";
            return SQLcmd.ExecNonQuery("SP_DELETE_ENTITY_DETAILS", Param, PName, Count = 2) > 0 ? "delete" : "";
        }
        catch (Exception ex)
        {

        }
        return null;
    }


    [WebMethod]
    public static string SaveData8(List<Dictionary<string, string>> fields, string BtnType, string id, List<string> hideStatus)
    {
        try
        {

            if (HttpContext.Current.Session["userName"] == null || string.IsNullOrEmpty(HttpContext.Current.Session["userName"].ToString()))
            {
                return "login";
            }
            string[] param = new string[100];
            string[] pname;
            int update = 0;
            DataTable dt = TableData.ConvertDataTable(fields);
            DateTime date1 = DateTime.ParseExact(dt.Rows[0]["date"].ToString(), "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);
            if (BtnType == "Update")
            {
                if (dt.Rows[0]["Gen_Name_Text"].ToString().Trim() == "IST-LINES".Trim())
                {
                    if (hideStatus[0] == "False")
                    {
                        param = new string[] { dt.Rows[0]["Gen_Name"].ToString(), dt.Rows[0]["zone"].ToString(), dt.Rows[0]["cir"].ToString(), dt.Rows[0]["div"].ToString(), dt.Rows[0]["stn"].ToString(),
                                    dt.Rows[0]["lineName"].ToString(),dt.Rows[0]["lineCode"].ToString(),dt.Rows[0]["vol"].ToString(),date1.ToString("yyyy-MM-dd"),dt.Rows[0]["MainMeterSlno"].ToString(),
                                    dt.Rows[0]["mf"].ToString(),dt.Rows[0]["abt"].ToString(),dt.Rows[0]["MeterMake"].ToString(), dt.Rows[0]["Ct"].ToString(),dt.Rows[0]["pt"].ToString(),user,dt.Rows[0]["MeterMake_id"].ToString(),
                                    id };
                    }
                    else if (hideStatus[1] == "False")
                    {

                        param = new string[] { dt.Rows[0]["Gen_Name"].ToString(), dt.Rows[0]["zone"].ToString(), dt.Rows[0]["cir"].ToString(), dt.Rows[0]["div"].ToString(), dt.Rows[0]["stn"].ToString(), dt.Rows[0]["lineName"].ToString(),
                                   dt.Rows[0]["lineCode"].ToString(),dt.Rows[0]["vol"].ToString(),date1.ToString("yyyy-MM-dd"),dt.Rows[0]["ChkMeter"].ToString(),dt.Rows[0]["mff1"].ToString(),dt.Rows[0]["abtt1"].ToString(),
                                   dt.Rows[0]["MeterMake11Text"].ToString(), dt.Rows[0]["Ct"].ToString(),dt.Rows[0]["pt"].ToString(),user,dt.Rows[0]["MeterMake11"].ToString(),id};

                    }

                    pname = new string[] { "@GenerationID" , "@Zone", "@Circle", "@Division", "@Station" , "@LineName" , "@LineCode" , "@Voltage" , "@DateOfCom" , "@MTRSLNO", "@MTRMF", "@MTR_TYPE", "@MTR_MAKE",
                         "@CTID","@PTID","@ADDBY","@MTR_MAKE_ID","@SLNO"};

                    update = SQLcmd.ExecNonQuery("SP_UPDATE_GENERATION_Q2", param, pname, Count = pname.Length);
                }
                else
                {
                    if (hideStatus[0] == "False")
                    {
                        param = new string[] { dt.Rows[0]["MainMeterSlno"].ToString(), dt.Rows[0]["MeterMake"].ToString(), dt.Rows[0]["Ct"].ToString(), dt.Rows[0]["pt"].ToString(), user, dt.Rows[0]["cap"].ToString() ,
                                  date1.ToString("yyyy-MM-dd"),dt.Rows[0]["MeterMake_id"].ToString(),id,dt.Rows[0]["abt"].ToString(),dt.Rows[0]["type"].ToString(),dt.Rows[0]["mf"].ToString(),dt.Rows[0]["Exp"].ToString()};
                    }
                    else if (hideStatus[1] == "False")
                    {
                        param = new string[] { dt.Rows[0]["ChkMeter"].ToString(), dt.Rows[0]["MeterMake11Text"].ToString(), dt.Rows[0]["Ct"].ToString(), dt.Rows[0]["pt"].ToString(), user,
                            dt.Rows[0]["cap"].ToString(),date1.ToString("yyyy-MM-dd"),dt.Rows[0]["MeterMake11"].ToString(),id,dt.Rows[0]["abtt1"].ToString(),dt.Rows[0]["type"].ToString(),
                              dt.Rows[0]["mff1"].ToString(),dt.Rows[0]["Expp1"].ToString()};
                    }
                    pname = new string[] { "@MTRSRLNO", "@METER_MAKE", "@CTID", "@PTID", "@ADDBY", "@CAPICITY", "@DATEOFCOMM", "@METER_MAKE_ID", "@ID", "@Abt", "@MTR_FLAG", "@MF", "@FWD_REV_STATUS" };

                    update = SQLcmd.ExecNonQuery("[SP_UPDATE_GENERATION_Q1]", param, pname, Count = pname.Length);
                }

                return update > 0 ? "Update" : "";

            }
            else
            {

                if (dt.Rows[0]["Gen_Name_Text"].ToString() == "IST-LINES")
                {
                    param = new string[] { dt.Rows[0]["Gen_Name"].ToString(), dt.Rows[0]["zone"].ToString(), dt.Rows[0]["cir"].ToString(), dt.Rows[0]["div"].ToString() , dt.Rows[0]["stn"].ToString()
                         ,"2",dt.Rows[0]["lineName"].ToString(),dt.Rows[0]["lineCode"].ToString(),dt.Rows[0]["vol"].ToString(),date1.ToString("yyyy-MM-dd"),dt.Rows[0]["MainMeterSlno"].ToString(),
                           dt.Rows[0]["mf"].ToString(),dt.Rows[0]["abt"].ToString(),dt.Rows[0]["MeterMake"].ToString(),"MM", dt.Rows[0]["Ct"].ToString(),dt.Rows[0]["pt"].ToString(),user, dt.Rows[0]["MeterMake_id"].ToString()};

                    pname = new string[] { "@GenerationID", "@ZONE", "@Circle", "@Division", "@Station", "@Type", "@LineName", "@LineCode", "@Voltage", "@DateOfCom", "@MTRSLNO", "@MTRMF",
                                     "@MTR_TYPE", "@MTR_MAKE","@MMCH","@CTID","@PTID","@ADDEDBY","@MTR_MAKE_ID"};


                    int first = SQLcmd.ExecNonQuery("SP_INSERT_ISTLINES_Q1", param, pname, Count = pname.Length);
                    int second = 0;
                    if (dt.Rows[0]["ChkMeter"].ToString() != "")
                    {
                        param = new string[] { dt.Rows[0]["Gen_Name"].ToString(), dt.Rows[0]["zone"].ToString(), dt.Rows[0]["cir"].ToString(), dt.Rows[0]["div"].ToString(), dt.Rows[0]["stn"].ToString(),
                       "2",dt.Rows[0]["lineName"].ToString(), dt.Rows[0]["lineCode"].ToString(),dt.Rows[0]["vol"].ToString(),date1.ToString("yyyy-MM-dd"),dt.Rows[0]["ChkMeter"].ToString(),dt.Rows[0]["mff1"].ToString(),
                         dt.Rows[0]["abtt1"].ToString(),dt.Rows[0]["MeterMake11Text"].ToString(),"CH",dt.Rows[0]["Ct"].ToString(),dt.Rows[0]["pt"].ToString(),user,dt.Rows[0]["MeterMake11"].ToString()};

                        pname = new string[] { "@GenerationID" , "@ZONE" , "@Circle", "@Division", "@Station" , "@Type" , "@LineName" , "@LineCode" , "@Voltage" , "@DateOfCom" , "@MTRSLNO" ,
                                    "@MTRMF","@MTR_TYPE","@MTR_MAKE","@MMCH","@CTID","@PTID","@ADDEDBY","@MTR_MAKE_ID"};


                        second = SQLcmd.ExecNonQuery("SP_INSERT_ISTLINES_Q1", param, pname, Count = pname.Length);
                    }

                    return first > 0 || second > 0 ? "save" : "";
                }
                else
                {
                    Param[0] = dt.Rows[0]["unit"].ToString();
                    PName[0] = "@UID";
                    string ENTITYID = SQLcmd.ExecScaler("SP_ADDMTRUNITS_Q11", Param, PName, Count = 1);
                    param = new string[] { dt.Rows[0]["MainMeterSlno"].ToString(), dt.Rows[0]["Ct"].ToString() , dt.Rows[0]["Pt"].ToString() , dt.Rows[0]["mf"].ToString() , dt.Rows[0]["MeterMake"].ToString() ,
                         user,date1.ToString("yyyy-MM-dd"),"MM","KPCL",ENTITYID,string.IsNullOrEmpty(dt.Rows[0]["Exp"].ToString()) ? "F" : dt.Rows[0]["Exp"].ToString(), dt.Rows[0]["unit"].ToString(),
                        dt.Rows[0]["cap"].ToString(),dt.Rows[0]["Type"].ToString(),"0",dt.Rows[0]["MeterMake_id"].ToString()};

                    pname = new string[] { "@MTRSRLNO", "@CTID" , "@PTID" , "@MF" , "@METER_MAKE" , "@ADDBY" , "@DATEOFCOMM" , "@MMCH" , "@KPCL_FLAG" , "@GENENTITY_ID", "@FWD_REV_STATUS",
                                   "@unitid","@CAPICITY","@TYPES","@MAINMTR_ID", "@METER_MAKE_ID"};

                    int first = SQLcmd.ExecNonQuery("SP_INSERT_GENERATOR_DETAILS", param, pname, Count = pname.Length);

                    Param[0] = dt.Rows[0]["MainMeterSlno"].ToString(); Param[1] = "MM";
                    PName[0] = "@MTRSRLNO"; PName[1] = "@MMCH";

                    var dtt = SQLcmd.SelectData("SP_ADDMTRUNITS_Q8", Param, PName, Count = 2);
                    int second = 0;
                    int third = 0;
                    if (dtt != null && dtt.Rows.Count > 0)
                    {
                        if (first > 0)
                        {
                            param = new string[] { dt.Rows[0]["Gen_Stn"].ToString(), dt.Rows[0]["unitText"].ToString(), dt.Rows[0]["Gen_Name"].ToString(), dt.Rows[0]["Gen_Type"].ToString() ,
                                       dt.Rows[0]["cap"].ToString(),dt.Rows[0]["vol"].ToString(), dt.Rows[0]["abt"].ToString(),dt.Rows[0]["MainMeterSlno"].ToString(),dt.Rows[0]["MeterMake"].ToString(),
                                       dt.Rows[0]["Type"].ToString(),user, dtt.Rows[0]["ID"].ToString(),dt.Rows[0]["unit"].ToString()};

                            pname = new string[] { "@GSTN_ID", "@UNITS", "@MGID", "@GID" , "@capacity" , "@Voltage_Class" , "@ABT", "@Main_Meter" , "@mtr_type" , "@MTR_FLAG" , "@ADDBY" ,
                                         "@MMCHID","@UNIT_ID"};
                            second = SQLcmd.ExecNonQuery("SP_INSERT_GENERATOR_DETAILS_Q2", param, pname, Count = pname.Length);
                        }
                        if (dt.Rows[0]["ChkMeter"].ToString() != "")
                        {
                            param = new string[] { dt.Rows[0]["ChkMeter"].ToString() , dt.Rows[0]["Ct"].ToString() , dt.Rows[0]["Pt"].ToString() , dt.Rows[0]["mff1"].ToString(), dt.Rows[0]["MeterMake11Text"].ToString() ,
                                                  user,date1.ToString("yyyy-MM-dd"),"CH","KPCL",ENTITYID,string.IsNullOrEmpty(dt.Rows[0]["Expp1"].ToString()) ? "F" : dt.Rows[0]["Expp1"].ToString(),dt.Rows[0]["unit"].ToString(),
                                                  dt.Rows[0]["cap"].ToString(),dt.Rows[0]["Type"].ToString(),dtt.Rows[0]["ID"].ToString(),dt.Rows[0]["MeterMake11"].ToString()};

                            pname = new string[] { "@MTRSRLNO" , "@CTID" , "@PTID" , "@MF" , "@METER_MAKE" , "@ADDBY" , "@DATEOFCOMM" , "@MMCH" , "@KPCL_FLAG" , "@GENENTITY_ID" , "@FWD_REV_STATUS" ,
                                     "@unitid","@CAPICITY","@TYPES","@MAINMTR_ID","@METER_MAKE_ID"};


                            third = SQLcmd.ExecNonQuery("SP_INSERT_GENERATOR_DETAILS", param, pname, Count = pname.Length);
                        }
                        if (third > 0)
                        {

                            param = new string[] { dt.Rows[0]["Gen_Stn"].ToString() , dt.Rows[0]["unitText"].ToString(), dt.Rows[0]["Gen_Name"].ToString(), dt.Rows[0]["Gen_Type"].ToString(), dt.Rows[0]["cap"].ToString(),
                                    dt.Rows[0]["vol"].ToString(),dt.Rows[0]["abtt1"].ToString(),dt.Rows[0]["ChkMeter"].ToString(),dt.Rows[0]["MeterMake11Text"].ToString(),dt.Rows[0]["Type"].ToString(),
                                    user,(Convert.ToInt32(dtt.Rows[0]["ID"]) + 1).ToString(),dt.Rows[0]["unit"].ToString()};

                            pname = new string[] { "@GSTN_ID", "@UNITS", "@MGID", "@GID", "@capacity", "@Voltage_Class", "@ABT", "@Main_Meter", "@mtr_type", "@MTR_FLAG", "@ADDBY", "@MMCHID", "@UNIT_ID" };

                            SQLcmd.ExecNonQuery("SP_INSERT_GENERATOR_DETAILS_Q2", param, pname, Count = pname.Length);
                        }
                    }
                    return first > 0 || second > 0 || third > 0 ? "save" : "";
                }
            }

        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key ") ? "exits" : "";
        }

    }
    [WebMethod]
    public static string CheckMainMeter(string MainMeter)
    {
        try
        {
            Param[0] = MainMeter;
            PName[0] = "@MTRSRLNO";
            return SQLcmd.SelectData("SP_CHECK_MAINMETER_Q1", Param, PName, Count = 1).Rows.Count > 0 ? "exits" : "";
        }
        catch (Exception ex)
        {

        }
        return null;
    }

    [WebMethod]
    public static List<TableData.BindGenerator_Details> BindGenerator_Details(List<string> allVal)
    {
        try
        {

            PName[0] = "@MGID";
            PName[1] = "@GID";
            PName[2] = "@GSTN_ID";
            PName[3] = "@TYPES";


            var dataTable = SQLcmd.SelectData("SP_BIND_GENERATOR_DETAILS_Q1", allVal.ToArray(), PName, Count = 4);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindGenerator_Details()
                {
                    ID = x.Field<int>("ID"),
                    MGNAME = x.Field<string>("MGNAME"),
                    MGID = x.Field<int>("MGID"),
                    GNAME = x.Field<string>("GNAME"),
                    GID = x.Field<int>("GID"),
                    GSTN_NAME = x.Field<string>("GSTN_NAME"),
                    GSTN_ID = x.Field<int>("GSTN_ID"),
                    UNITTYPE = x.Field<string>("UNITTYPE"),
                    TYPES = x.Field<int>("TYPES"),
                    UNITS = x.Field<string>("UNITS"),
                    UNIT_ID = x.Field<int>("UNIT_ID"),
                    Main_Meter = x.Field<string>("Main_Meter"),
                    MainType = x.Field<string>("MAIN/CHECK"),
                    MAIN_METER_TYPE = x.Field<string>("MAIN_METER_TYPE"),
                    meterId = x.Field<int>("METER_MAKE_id"),
                    CTRATIO_NAME = x.Field<string>("CTRATIO_NAME"),
                    CTID = x.Field<int>("CTID"),
                    PTRATIO_NAME = x.Field<string>("PTRATIO_NAME"),
                    PTID = x.Field<int>("PTID"),
                    MF = x.IsNull("MF") ? 0f : Convert.ToSingle(x["MF"]),
                    VOLTAGE_CLASS_NAME = x.Field<string>("VOLTAGE_CLASS_NAME"),
                    Voltage_Class = x.Field<string>("Voltage_Class"),
                    CAPICITY = x.IsNull("CAPICITY") ? 0f : Convert.ToSingle(x["CAPICITY"]),
                    ABT = x.Field<string>("ABT"),
                    DATEOFCOMM = x.IsNull("DATEOFCOMM") ? null : x.Field<DateTime>("DATEOFCOMM").ToString("dd-MM-yyyy"),
                    addby = x.Field<string>("ADDBY"),
                    addon = x.IsNull("ADDON") ? null : x.Field<DateTime>("ADDON").ToString("dd-MM-yyyy"),
                    FWD = x.Field<string>("FWD_REV_STATUS")
                }).ToList();

            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }

    [WebMethod]
    public static List<TableData.BindGenISTLine> BindGenISTLine(List<string> allVal)
    {
        try
        {
            PName[0] = "@GenerationID";
            PName[1] = "@Zone";
            PName[2] = "@Circle";
            PName[3] = "@Division";
            PName[4] = "@Station";


            var dataTable = SQLcmd.SelectData("[SP_BIND_GENERATOR_DETAILS_Q2]", allVal.ToArray(), PName, Count = 5);
            if (dataTable != null && dataTable.Rows.Count > 0)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindGenISTLine()
                {
                    SLNO = x.Field<int>("SLNO"),

                    MGNAME = x.Field<string>("MGNAME"),
                    Genid = x.Field<int>("GenerationID"),
                    ZONE_NAME = x.Field<string>("ZONE_NAME"),
                    Zone = x.Field<string>("Zone"),
                    CIRCLE_NAME = x.Field<string>("CIRCLE_NAME"),
                    Circle = x.Field<string>("Circle"),
                    DIVISION_NAME = x.Field<string>("DIVISION_NAME"),
                    Division = x.Field<string>("Division"),
                    STATION_NAME = x.Field<string>("STATION_NAME"),
                    Station = x.Field<string>("Station"),
                    LineName = x.Field<string>("LineName"),
                    LineCode = x.Field<string>("LineCode"),
                    DateOfCom = x.IsNull("DateOfCom") ? null : x.Field<DateTime>("DateOfCom").ToString("dd-MM-yyyy"),
                    MeterType = x.Field<string>("MAIN/CHECK"),
                    MTRSLNO = x.Field<string>("MTRSLNO"),
                    MTRMF = x.Field<string>("MTRMF"),
                    MTR_TYPE = x.Field<string>("MTR_TYPE"),
                    MTR_MAKE = x.Field<string>("MTR_MAKE"),
                    MTR_MAKE_ID = x.Field<int>("MTR_MAKE_ID"),
                    CTRATIO_NAME = x.Field<string>("CTRATIO_NAME"),
                    CTID = x.Field<int>("CTID"),
                    PTRATIO_NAME = x.Field<string>("PTRATIO_NAME"),
                    PTID = x.Field<int>("PTID"),
                    VOLTAGE_CLASS_NAME = x.Field<string>("VOLTAGE_CLASS_NAME"),
                    Voltage = x.Field<string>("Voltage"),
                    addby = x.Field<string>("ADDEDBY"),
                    addon = x.IsNull("ADDEDON") ? null : x.Field<DateTime>("ADDEDON").ToString("dd-MM-yyyy")

                }).ToList();

            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string BindVoltageDrop(string gen_name, string genType, string stn, string type, string unit)
    {
        try
        {
            Param[0] = gen_name;
            Param[1] = genType;
            Param[2] = stn;
            Param[3] = type;
            Param[4] = unit;

            PName[0] = "@MGID";
            PName[1] = "@GID";
            PName[2] = "@GSTN_ID";
            PName[3] = "@types";
            PName[4] = "@UID";

            return SQLcmd.ExecScaler("SP_BIND_VOLTAGE_Q3", Param, PName, Count = 5);
        }
        catch (Exception ex)
        {

        }
        return null;
    }

    [WebMethod]
    public static string deleteData9(string deletid, string test)
    {
        try
        {
            if (user == "" || user == null)
            {
                return "login";
            }
            Param[0] = deletid;
            PName[0] = "@ID";
            Param[1] = user;
            PName[1] = "@ADDBY";
            Param[2] = test;
            PName[2] = "@GenName";
            return SQLcmd.ExecNonQuery("SP_DELETE_GENERATOR", Param, PName, Count = 3) > 0 ? "delete" : "";
        }
        catch (Exception ex)
        {

        }
        return null;
    }

    [WebMethod]
    public static List<TableData.BindEntitydrop> BindEntitychkmtr(string zone, string circle, string division, string consumer)
    {
        try
        {
            string[] Param = { zone, circle, division, consumer };
            string[] PName = { "@ZONEID", "@CIRCLEID", "@DIVID", "@CONSUMERID" };

            var dataTable = SQLcmd.SelectData("SP_MSTMAINMTR_Q16", Param, PName, Count = 4);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindEntitydrop
                {
                    id = x.Field<int>("IFID"),
                    name = x.Field<string>("ifname")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindEntitydrop> Bindifpointchkmtr(string division, string substation, string consumer)
    {
        try
        {
            Param[0] = division;
            PName[0] = "@DIVID";
            Param[1] = substation;
            PName[1] = "@SUBSTNID";
            Param[2] = consumer;
            PName[2] = "@CONSUMERID";
            var dataTable = SQLcmd.SelectData("SP_MSTMAINMTR_Q25", Param, PName, Count = 3);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindEntitydrop
                {
                    id = x.Field<int>("IFID"),
                    name = x.Field<string>("IFNAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }

    [WebMethod]
    public static List<TableData.BindMainmeter> Bindmainchkmeter(string substation, string ifpoint)
    {
        try
        {
            Param[0] = substation;
            PName[0] = "@SUBSTN_CODE";
            Param[1] = ifpoint;
            PName[1] = "@IFPOINTID";

            var dataTable = SQLcmd.SelectData("SP_MSTCHECKMTR_Q21", Param, PName, Count = 2);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindMainmeter
                {
                    id = x.Field<int>("ID"),
                    name = x.Field<string>("MAINMETERNAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindMainmeter> Bindmainchkmeter1(string ifpoint)
    {
        try
        {
            Param[0] = ifpoint; PName[0] = "@IFPOINTID";
            var dataTable = SQLcmd.SelectData("SP_MSTCHECKMTR_Q22", Param, PName, Count = 1);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindMainmeter
                {
                    id = x.Field<int>("ID"),
                    name = x.Field<string>("MAINMETERNAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static string Savecheckmeter(List<Dictionary<string, string>> fields, string BtnType)
    {
        try
        {
            string[] Param = new string[100];
            string[] PName = new string[100];
            DataTable dt = TableData.ConvertDataTable(fields);

            Param[0] = dt.Rows[0]["mainchkmtr"].ToString();
            PName[0] = "@MTRSRLNO";
            var X = SQLcmd.SelectData("SP_MSTMAINMTR_Q28R", Param, PName, Count = 1);
            string meterMake = X.Rows[0]["METER_MAKE"].ToString();
            string ckhmtrid = X.Rows[0]["ID"].ToString();
            string chkmtrgentityid = X.Rows[0]["GENENTITY_ID"].ToString();
            string chkmtrtypes = X.Rows[0]["TYPES"].ToString();

            DateTime intialdt = DateTime.Now;
            string tdate = dt.Rows[0]["dateofcommisschkmtr"].ToString();
            tdate = tdate.Replace("/", "-");
            try
            {
                intialdt = DateTime.ParseExact(tdate, "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);
            }
            catch
            {
                intialdt = DateTime.ParseExact(tdate, "yyyy-MM-dd", System.Globalization.CultureInfo.InvariantCulture);
            }
            string doeccCHKMTR = string.Format("{0:yyyy-MM-dd}", intialdt);

            if (X == null || X.Rows.Count == 0)
                return "Meter data not found";

            Param[0] = dt.Rows[0]["txtchkmtr"].ToString();
            PName[0] = "@MTRNO";
            var Y = SQLcmd.ExecScaler("SP_MSTMAINMTR_Q73", Param, PName, Count = 1);

            if (Y != null && !string.IsNullOrEmpty(Y.ToString()))
            {
                return "exits";
            }

            //DateTime date1 = DateTime.ParseExact(dt.Rows[0]["date"].ToString(), "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);


            string[] Param1 = {  dt.Rows[0]["stationchkmtr"].ToString(),  dt.Rows[0]["entitynames"].ToString(),  dt.Rows[0]["txtchkmtr"].ToString(),
                dt.Rows[0]["ctratiochkmtr"].ToString(),dt.Rows[0]["ptratiochkmtr"].ToString(), dt.Rows[0]["txtmfchkmtr"].ToString() , meterMake,HttpContext.Current.Session["USERNAME"].ToString(), dt.Rows[0]["txtremarkchkmtr"].ToString(),
                 "","",dt.Rows[0]["zonechkmtr"].ToString() ,dt.Rows[0]["circlechkmtr"].ToString(), dt.Rows[0]["divchkmtr"].ToString(),dt.Rows[0]["consuchkmtr"].ToString(),ckhmtrid,"CH",doeccCHKMTR,
                "",chkmtrgentityid,dt.Rows[0]["checkmeter"].ToString(),chkmtrtypes };


            string[] PName1 = { "@SUBSTN_CODE", "@IFPOINTID", "@MTRSRLNO", "@CTID", "@PTID", "@MF", "@METER_MAKE", "@ADDBY", "@REMARKS", "@REFMTRFLAG","@REFMTRREMARKS" ,"@zoneid", "@circleid", "@divisionid", "@etype",
             "@MAINMTR_ID","@MMCH","@DATEOFCOMM","@rrno","@GENENTITY_ID","@FWDREV","@types"};

            return SQLcmd.ExecNonQuery("SP_MSTMAINMTR_Q27", Param1, PName1, Count = 22) > 0 ? "save" : "";
        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }
    }

    [WebMethod]
    public static List<TableData.Bind_IF_POINT_ENTITY> Bind_IF_POINT(string substation, string division, string consumer)
    {
        try
        {


            Param[0] = division;
            PName[0] = "@DIVID";
            Param[1] = consumer;
            PName[1] = "@CONSUMERID";
            Param[2] = substation;
            PName[2] = "@SUBSTNID";

            var dataTable = SQLcmd.SelectData("SP_MSTMAINMTR_Q25", Param, PName, Count = 3);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.Bind_IF_POINT_ENTITY()
                {
                    id = x.Field<int>("IFID"),
                    name = x.Field<string>("ifname")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }


    [WebMethod]
    public static List<TableData.Bind_IF_POINT_ENTITY> Bind_Meter(string substation, string entityid, string consumer)
    {
        try
        {

            var dataTable = new DataTable();

            if (consumer == "3")
            {
                Param[0] = substation; PName[0] = "@SUBSTN_CODE";
                Param[1] = entityid; PName[1] = "@IFPOINTID";
                dataTable = SQLcmd.SelectData("SP_MSTCHECKMTR_Q1", Param, PName, Count = 2);
            }
            else
            {
                Param[0] = entityid; PName[0] = "@IFPOINTID";
                dataTable = SQLcmd.SelectData("SP_MSTCHECKMTR_Q18", Param, PName, Count = 1);
            }
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.Bind_IF_POINT_ENTITY()
                {
                    id = x.Field<int>("ID"),
                    name = x.Field<string>("MAINMETERNAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.Bind_IF_POINT_ENTITY> Bind_KPCLMeter(string genname, string gentype, string gensta, string genunittype, string genunit)
    {
        try
        {

            var dataTable = new DataTable();

            Param[0] = genname; Param[1] = gentype; Param[2] = gensta;
            Param[3] = genunittype; Param[4] = genunit;
            PName[0] = "@MGID"; PName[1] = "@GID"; PName[2] = "@GSTN_ID"; PName[3] = "@MTR_FLAG"; PName[4] = "@UNIT_ID";
            dataTable = SQLcmd.SelectData("SP_MSTRPLDTLSKPCL_Q1", Param, PName, Count = 5);

            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.Bind_IF_POINT_ENTITY()
                {
                    id = x.Field<int>("ID"),
                    name = x.Field<string>("MTRSRLNO")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindBlock> BindBlock()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_GET_BLOCK", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindBlock()
                {
                    id = x.Field<string>("MTR_TOTIME"),
                    name = x.Field<string>("MTR_TOTIME")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }

    [WebMethod]
    public static string savemc(List<Dictionary<string, string>> fields, string BtnType, string id)

    {
        try
        {
            int result = 0;
            DataTable dt = TableData.ConvertDataTable(fields);
            DateTime date1 = DateTime.ParseExact(dt.Rows[0]["date"].ToString(), "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);
            string mtrno1 = "";
            if (dt.Rows[0]["Gen_Name"].ToString() == "0")
            {


                Param[0] = dt.Rows[0]["meterno"].ToString(); PName[0] = "@MTR";
                DataTable dtm = SQLcmd.SelectData("SP_FUMTR", Param, PName, Count = 1);
                if (dtm.Rows.Count > 0)
                {
                    mtrno1 = dtm.Rows[0]["MTRSRLNO"].ToString();
                }
                else
                {

                }
            }
            else
            {
                Param[0] = dt.Rows[0]["meterno"].ToString(); PName[0] = "@MTR";
                DataTable dtm = SQLcmd.SelectData("SP_FUMTR", Param, PName, Count = 1);
                if (dtm.Rows.Count > 0)
                {
                    mtrno1 = dtm.Rows[0]["MTRSRLNO"].ToString();
                }
                else
                {

                }
            }

            if (dt.Rows[0]["Gen_Name"].ToString() == "0")
            {
                Param[0] = dt.Rows[0]["stn"].ToString(); Param[1] = dt.Rows[0]["Entity"].ToString(); Param[2] = dt.Rows[0]["meterno"].ToString(); Param[3] = mtrno1; Param[4] = "14"; Param[5] = "NO";
                Param[6] = dt.Rows[0]["Ct"].ToString(); Param[7] = dt.Rows[0]["pt"].ToString(); Param[8] = dt.Rows[0]["mf"].ToString(); Param[9] = ""; Param[10] = "";
                Param[11] = ""; Param[12] = dt.Rows[0]["remarks"].ToString(); Param[13] = user; Param[14] = "";
                Param[15] = date1.ToString("yyyy-MM-dd"); Param[16] = date1.ToString("yyyy-MM-dd"); Param[17] = ""; Param[18] = dt.Rows[0]["block"].ToString(); Param[19] = dt.Rows[0]["block"].ToString(); Param[20] = dt.Rows[0]["Exp"].ToString();
                Param[21] = dt.Rows[0]["finalai"].ToString(); Param[22] = dt.Rows[0]["finalae"].ToString(); Param[23] = dt.Rows[0]["initialai"].ToString(); Param[24] = dt.Rows[0]["initialae"].ToString();
                PName[0] = "@SUBSTN_CODE"; PName[1] = "@IFPOINTID"; PName[2] = "@MAINMTRID"; PName[3] = "@MTRCHECK"; PName[4] = "@MTRFAULTY"; PName[5] = "@MTRFAULTYREASON";
                PName[6] = "@CTID"; PName[7] = "@PTID"; PName[8] = "@MF"; PName[9] = "@METER_MAKE"; PName[10] = "@REFMTRFLAG";
                PName[11] = "@REFMTRREMARKS"; PName[12] = "@REMARKS"; PName[13] = "@ADDBY"; PName[14] = "@CKMTRFILE"; PName[15] = "@DOEXPIRY";
                PName[16] = "@DOCOMM"; PName[17] = "@EXPIRY_REASON"; PName[18] = "@MBLOCK"; PName[19] = "@RBLOCK"; PName[20] = "@FWDREV";
                PName[21] = "@AI"; PName[22] = "@AE"; PName[23] = "@REPAI"; PName[24] = "@REPAE";

                Count = 25;
                // SP_ADD_MTRMFCHANGE_DATA OLD 
                result = SQLcmd.ExecNonQuery("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                if (result > 0)
                {
                    try
                    {
                        //SqlCmd.ExecNonQueryMDAS08("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                        //SqlCmd.ExecNonQueryMDAS116("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                    }
                    catch (Exception ex)
                    {
                    }


                }
            }
            else
            {

                Param[0] = "0"; Param[1] = "0"; Param[2] = dt.Rows[0]["meterno"].ToString(); Param[3] = mtrno1; Param[4] = "14"; Param[5] = "NO"; Param[6] = dt.Rows[0]["Ct"].ToString(); Param[7] = dt.Rows[0]["pt"].ToString();
                Param[8] = dt.Rows[0]["mf"].ToString(); Param[9] = ""; Param[10] = "";
                Param[11] = ""; Param[12] = dt.Rows[0]["remarks"].ToString(); Param[13] = user; Param[14] = "";
                Param[15] = date1.ToString("yyyy-MM-dd"); Param[16] = date1.ToString("yyyy-MM-dd"); Param[17] = ""; Param[18] = ""; Param[19] = dt.Rows[0]["block"].ToString();
                Param[20] = dt.Rows[0]["Exp"].ToString(); Param[21] = dt.Rows[0]["finalai"].ToString(); Param[22] = dt.Rows[0]["finalae"].ToString(); Param[23] = dt.Rows[0]["initialai"].ToString(); Param[24] = dt.Rows[0]["initialae"].ToString();
                PName[0] = "@SUBSTN_CODE"; PName[1] = "@IFPOINTID"; PName[2] = "@MAINMTRID"; PName[3] = "@MTRCHECK"; PName[4] = "@MTRFAULTY"; PName[5] = "@MTRFAULTYREASON";
                PName[6] = "@CTID"; PName[7] = "@PTID"; PName[8] = "@MF"; PName[9] = "@METER_MAKE"; PName[10] = "@REFMTRFLAG";
                PName[11] = "@REFMTRREMARKS"; PName[12] = "@REMARKS"; PName[13] = "@ADDBY"; PName[14] = "@CKMTRFILE"; PName[15] = "@DOEXPIRY";
                PName[16] = "@DOCOMM"; PName[17] = "@EXPIRY_REASON"; PName[18] = "@MBLOCK"; PName[19] = "@RBLOCK"; PName[20] = "@FWDREV";
                PName[21] = "@AI"; PName[22] = "@AE"; PName[23] = "@REPAI"; PName[24] = "@REPAE";
                Count = 25;
                result = SQLcmd.ExecNonQuery("SP_MSTCHECKMTR1_Q19", Param, PName, Count);
                if (result > 0)
                {
                    try
                    {
                        //inserting from mdas142 to 08 & 116
                        //SqlCmd.ExecNonQueryMDAS08("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                        //SqlCmd.ExecNonQueryMDAS116("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                    }
                    catch (Exception ex)
                    {
                    }

                }
            }

            return result > 0 ? "save" : "";

        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }

    }
    [WebMethod]
    public static string MeterFaulty(string meterfaulty)
    {
        try
        {
            Param[0] = meterfaulty;
            PName[0] = "@MTRFALTYTYPE";
            DataTable dt = SQLcmd.SelectData("SP_MSTCHECKMTR_Q17", Param, PName, Count = 1);
            if (dt.Rows.Count > 0)
            {
                return "Data Already Exist";
            }
            else
            {
                Param[0] = meterfaulty; Param[1] = user;
                PName[0] = "@MTRFALTYTYPE"; PName[1] = "@ADDBY";
                Count = 2;
                int z = SQLcmd.ExecNonQuery("SP_MSTCHECKMTR_Q3", Param, PName, Count);
                if (z > 0)
                {
                    return "Success";
                }
            }
        }
        catch (Exception ex)
        {

        }
        return "";
    }
    [WebMethod]
    public static List<TableData.BindMeterMake> BindMeterFaulty()
    {
        try
        {
            var dataData = SQLcmd.SelectData("SP_MSTCHECKMTR_Q6", Param, PName, Count = 0);
            if (dataData.Rows.Count > 0 && dataData != null)
            {
                return dataData.AsEnumerable().Select(x => new TableData.BindMeterMake()
                {
                    id = x.Field<int>("ID"),
                    name = x.Field<string>("FAULTYRNAME")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string savemcRP(List<Dictionary<string, string>> fields, string BtnType, string id)

    {
        try
        {
            int result = 0;
            DataTable dt = TableData.ConvertDataTable(fields);
            DateTime date1 = DateTime.ParseExact(dt.Rows[0]["date"].ToString(), "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);
            DateTime dateexp = DateTime.ParseExact(dt.Rows[0]["dateexp"].ToString(), "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);
            string mtrno1 = "";
            if (dt.Rows[0]["Gen_Name"].ToString() == "0")
            {


                Param[0] = dt.Rows[0]["meterno"].ToString(); PName[0] = "@MTR";
                DataTable dtm = SQLcmd.SelectData("SP_FUMTR", Param, PName, Count = 1);
                if (dtm.Rows.Count > 0)
                {
                    mtrno1 = dtm.Rows[0]["MTRSRLNO"].ToString();
                }
                else
                {

                }
            }
            else
            {
                Param[0] = dt.Rows[0]["meterno"].ToString(); PName[0] = "@MTR";
                DataTable dtm = SQLcmd.SelectData("SP_FUMTR", Param, PName, Count = 1);
                if (dtm.Rows.Count > 0)
                {
                    mtrno1 = dtm.Rows[0]["MTRSRLNO"].ToString();
                }
                else
                {

                }
            }

            if (dt.Rows[0]["Gen_Name"].ToString() == "0")
            {
                Param[0] = dt.Rows[0]["stn"].ToString(); Param[1] = dt.Rows[0]["Entity"].ToString(); Param[2] = dt.Rows[0]["meterno"].ToString(); Param[3] = dt.Rows[0]["Repmeterno"].ToString(); Param[4] = dt.Rows[0]["meterfaulty"].ToString(); Param[5] = dt.Rows[0]["meterfaultyreason"].ToString();
                Param[6] = dt.Rows[0]["Ct"].ToString(); Param[7] = dt.Rows[0]["pt"].ToString(); Param[8] = dt.Rows[0]["mf"].ToString(); Param[9] = dt.Rows[0]["metermake"].ToString(); Param[10] = "";
                Param[11] = ""; Param[12] = dt.Rows[0]["remarks"].ToString(); Param[13] = user; Param[14] = "";
                Param[15] = dateexp.ToString("yyyy-MM-dd"); Param[16] = date1.ToString("yyyy-MM-dd"); Param[17] = dt.Rows[0]["remarksexp"].ToString(); Param[18] = dt.Rows[0]["blockexp"].ToString(); Param[19] = dt.Rows[0]["block"].ToString(); Param[20] = dt.Rows[0]["Exp"].ToString();
                Param[21] = dt.Rows[0]["finalai"].ToString(); Param[22] = dt.Rows[0]["finalae"].ToString(); Param[23] = dt.Rows[0]["initialai"].ToString(); Param[24] = dt.Rows[0]["initialae"].ToString();
                PName[0] = "@SUBSTN_CODE"; PName[1] = "@IFPOINTID"; PName[2] = "@MAINMTRID"; PName[3] = "@MTRCHECK"; PName[4] = "@MTRFAULTY"; PName[5] = "@MTRFAULTYREASON";
                PName[6] = "@CTID"; PName[7] = "@PTID"; PName[8] = "@MF"; PName[9] = "@METER_MAKE"; PName[10] = "@REFMTRFLAG";
                PName[11] = "@REFMTRREMARKS"; PName[12] = "@REMARKS"; PName[13] = "@ADDBY"; PName[14] = "@CKMTRFILE"; PName[15] = "@DOEXPIRY";
                PName[16] = "@DOCOMM"; PName[17] = "@EXPIRY_REASON"; PName[18] = "@MBLOCK"; PName[19] = "@RBLOCK"; PName[20] = "@FWDREV";
                PName[21] = "@AI"; PName[22] = "@AE"; PName[23] = "@REPAI"; PName[24] = "@REPAE";

                Count = 25;
                // SP_ADD_MTRMFCHANGE_DATA OLD 
                result = SQLcmd.ExecNonQuery("SP_MSTCHECKMTR_Q20", Param, PName, Count);
                if (result > 0)
                {
                    try
                    {
                        //SqlCmd.ExecNonQueryMDAS08("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                        //SqlCmd.ExecNonQueryMDAS116("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                    }
                    catch (Exception ex)
                    {
                    }


                }
            }
            else
            {

                Param[0] = "0"; Param[1] = "0"; Param[2] = dt.Rows[0]["meterno"].ToString(); Param[3] = dt.Rows[0]["Repmeterno"].ToString(); Param[4] = dt.Rows[0]["meterfaulty"].ToString(); Param[5] = dt.Rows[0]["meterfaultyreason"].ToString(); Param[6] = dt.Rows[0]["Ct"].ToString(); Param[7] = dt.Rows[0]["pt"].ToString();
                Param[8] = dt.Rows[0]["mf"].ToString(); Param[9] = dt.Rows[0]["metermake"].ToString(); Param[10] = "";
                Param[11] = ""; Param[12] = dt.Rows[0]["remarks"].ToString(); Param[13] = user; Param[14] = "";
                Param[15] = dateexp.ToString("yyyy-MM-dd"); Param[16] = date1.ToString("yyyy-MM-dd"); Param[17] = dt.Rows[0]["remarksexp"].ToString(); Param[18] = dt.Rows[0]["blockexp"].ToString(); Param[19] = dt.Rows[0]["block"].ToString();
                Param[20] = dt.Rows[0]["Exp"].ToString(); Param[21] = dt.Rows[0]["finalai"].ToString(); Param[22] = dt.Rows[0]["finalae"].ToString(); Param[23] = dt.Rows[0]["initialai"].ToString(); Param[24] = dt.Rows[0]["initialae"].ToString();
                PName[0] = "@SUBSTN_CODE"; PName[1] = "@IFPOINTID"; PName[2] = "@MAINMTRID"; PName[3] = "@MTRCHECK"; PName[4] = "@MTRFAULTY"; PName[5] = "@MTRFAULTYREASON";
                PName[6] = "@CTID"; PName[7] = "@PTID"; PName[8] = "@MF"; PName[9] = "@METER_MAKE"; PName[10] = "@REFMTRFLAG";
                PName[11] = "@REFMTRREMARKS"; PName[12] = "@REMARKS"; PName[13] = "@ADDBY"; PName[14] = "@CKMTRFILE"; PName[15] = "@DOEXPIRY";
                PName[16] = "@DOCOMM"; PName[17] = "@EXPIRY_REASON"; PName[18] = "@MBLOCK"; PName[19] = "@RBLOCK"; PName[20] = "@FWDREV";
                PName[21] = "@AI"; PName[22] = "@AE"; PName[23] = "@REPAI"; PName[24] = "@REPAE";
                Count = 25;
                result = SQLcmd.ExecNonQuery("SP_MSTCHECKMTR1_Q19", Param, PName, Count);
                if (result > 0)
                {
                    try
                    {
                        //inserting from mdas142 to 08 & 116
                        //SqlCmd.ExecNonQueryMDAS08("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                        //SqlCmd.ExecNonQueryMDAS116("SP_ADD_MTRMFCHANGE_DATA_Q1", Param, PName, Count);
                    }
                    catch (Exception ex)
                    {
                    }

                }
            }

            return result > 0 ? "save" : "";

        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }

    }

    [WebMethod]
    public static List<TableData.Bind_CT_Ratio> BindCT_Ratio_Details()
    {
        try
        {
            var dataTable = SQLcmd.SelectQuery("SP_MSTCT_RATIO_Q1");

            if (dataTable != null && dataTable.Rows.Count > 0)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.Bind_CT_Ratio
                {
                    ID = x.Field<int>("CTID"),
                    NAME = x.Field<string>("CTRATIO_NAME"),
                    ADDBY = x.Field<string>("ADDBY"),
                    ADDON = x.IsNull("ADDON") ? null : x.Field<DateTime>("ADDON").ToString("dd-MM-yyyy")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }

    [WebMethod]
    public static List<TableData.Bind_PT_Ratio> BindPT_Ratio_Details()
    {
        try
        {
            var dataTable = SQLcmd.SelectQuery("SP_MSTPT_RATIO_Q1");

            if (dataTable != null && dataTable.Rows.Count > 0)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.Bind_PT_Ratio
                {
                    ID = x.Field<int>("PTID"),
                    NAME = x.Field<string>("PTRATIO_NAME"),
                    ADDBY = x.Field<string>("ADDBY"),
                    ADDON = x.IsNull("ADDON") ? null : x.Field<DateTime>("ADDON").ToString("dd-MM-yyyy")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string SaveData_PT_ratio(string PT_ratio, string BtnType, string id)
    {
        try
        {
            if (BtnType == "Save")
            {

                Param[0] = PT_ratio.ToUpper().Trim();
                PName[0] = "@PTRATIO_NAME";
                DataTable dt = SQLcmd.SelectData("SP_MSTMAINMTR_Q61", Param, PName, Count = 1);
                if (dt.Rows.Count > 0)
                {

                    return "exits";
                }
                else
                {
                    Param[0] = PT_ratio.ToUpper().Trim(); Param[1] = HttpContext.Current.Session["USERNAME"].ToString();
                    PName[0] = "@PTRATIO_NAME"; PName[1] = "@ADDBY";
                    Count = 2;
                    int z = SQLcmd.ExecNonQuery("SP_MSTMAINMTR_Q5", Param, PName, Count);
                    if (z > 0)
                    {
                        return "save";
                    }

                }
            }
            else
            {
                Param[0] = PT_ratio.ToUpper().Trim();
                PName[0] = "@PTRATIO_NAME";
                Param[1] = id;
                PName[1] = "@PTID";
                DataTable dt = SQLcmd.SelectData("SP_MSTPT_RATIO_Q2", Param, PName, Count = 2);
                if (dt.Rows.Count > 0)
                {

                    return "exits";
                }
                else
                {
                    int z = SQLcmd.ExecNonQuery("SP_MSTPT_RATIO_Q3", Param, PName, Count);
                    if (z > 0)
                    {
                        return "Update";
                    }
                }
            }
            return "Not save";
        }
        catch (Exception Ex)
        {
            return "Something went wrong";
        }
    }

    [WebMethod]
    public static string delete_PT_Ratio(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@PTID";
            return SQLcmd.ExecNonQuery("SP_MSTPT_RATIO_Q4", Param, PName, Count = 1) > 0 ? "delete" : "";
        }

        catch (Exception ex)
        {

        }
        return "";
    }
    [WebMethod]
    public static List<TableData.Bind_Type_of_meter_make> Bind_Type_of_meter_make()
    {
        try
        {
            var dataTable = SQLcmd.SelectQuery("SP_MST_METER_MAKE_Q1");

            if (dataTable != null && dataTable.Rows.Count > 0)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.Bind_Type_of_meter_make
                {
                    ID = x.Field<int>("METER_MAKE_ID"),
                    NAME = x.Field<string>("METERMAKE"),
                    ADDBY = x.Field<string>("ADDBY"),
                    ADDON = x.IsNull("ADDON") ? null : x.Field<DateTime>("ADDON").ToString("dd-MM-yyyy")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string SaveData_Type_of_meter_make(string Type_of_meter_make, string BtnType, string id)
    {
        try
        {
            if (BtnType == "Save")
            {

                Param[0] = Type_of_meter_make.ToUpper().Trim();
                PName[0] = "@TYPE";
                DataTable dt = SQLcmd.SelectData("SP_MTRMAKECHECK", Param, PName, Count = 1);
                if (dt.Rows.Count > 0)
                {

                    return "exits";
                }
                else
                {
                    Param[0] = Type_of_meter_make.ToUpper().Trim(); Param[1] = HttpContext.Current.Session["USERNAME"].ToString(); Param[2] = BtnType;
                    PName[0] = "@METERMAKE"; PName[1] = "@ADDBY"; PName[2] = "@METHODTYPE";
                    int z = SQLcmd.ExecNonQuery("SP_MSTMETERMAKE_Q1", Param, PName, Count = 3);
                    if (z > 0)
                    {
                        return "save";
                    }

                }
            }
            else
            {
                Param[0] = Type_of_meter_make.ToUpper().Trim();
                PName[0] = "@METERMAKE";
                Param[1] = id;
                PName[1] = "@METER_MAKE_ID";
                DataTable dt = SQLcmd.SelectData("SP_MST_METER_MAKE_Q2", Param, PName, Count = 2);
                if (dt.Rows.Count > 0)
                {

                    return "exits";
                }
                else
                {
                    int z = SQLcmd.ExecNonQuery("SP_MST_METER_MAKE_Q3", Param, PName, Count = 2);
                    if (z > 0)
                    {
                        return "Update";
                    }
                }
            }
            return "Not save";
        }
        catch (Exception Ex)
        {
            return "Something went wrong";
        }


    }
    [WebMethod]
    public static string delete_Type_of_Meter_Make(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@METER_MAKE_ID";
            return SQLcmd.ExecNonQuery("SP_MST_METER_MAKE_Q4", Param, PName, Count = 1) > 0 ? "delete" : "";
        }

        catch (Exception ex)
        {

        }
        return "";
    }
    [WebMethod]
    public static string SaveData_CT_ratio(string CT_ratio, string BtnType, string id)
    {
        try
        {
            if (BtnType == "Save")
            {

                Param[0] = CT_ratio.ToUpper();
                PName[0] = "@CTRATIO_NAME";
                DataTable dt = SQLcmd.SelectData("SP_MSTMAINMTR_Q60", Param, PName, Count = 1);
                if (dt.Rows.Count > 0)
                {

                    return "exits";
                }
                else
                {
                    Param[0] = CT_ratio.ToUpper().Trim(); Param[1] = HttpContext.Current.Session["USERNAME"].ToString();
                    PName[0] = "@CTRATIO_NAME"; PName[1] = "@ADDBY";
                    Count = 2;
                    int z = SQLcmd.ExecNonQuery("SP_MSTMAINMTR_Q4", Param, PName, Count);
                    if (z > 0)
                    {
                        return "save";
                    }

                }
            }
            else
            {
                Param[0] = CT_ratio.ToUpper().Trim();
                PName[0] = "@CTRATIO_NAME";
                Param[1] = id;
                PName[1] = "@CTID";
                DataTable dt = SQLcmd.SelectData("SP_MSTCT_RATIO_Q2", Param, PName, Count = 2);
                if (dt.Rows.Count > 0)
                {

                    return "exits";
                }
                else
                {
                    int z = SQLcmd.ExecNonQuery("SP_MSTCT_RATIO_Q3", Param, PName, Count);
                    if (z > 0)
                    {
                        return "Update";
                    }
                }
            }
            return "Not save";
        }
        catch (Exception Ex)
        {
            return "Something went wrong";
        }






    }

    [WebMethod]
    public static string delete_CT_Ratio(string deletid)
    {
        try
        {
            Param[0] = deletid;
            PName[0] = "@CTID";
            return SQLcmd.ExecNonQuery("SP_MSTCT_RATIO_Q4", Param, PName, Count = 1) > 0 ? "delete" : "";
        }

        catch (Exception ex)
        {

        }
        return "";
    }

    //METER_DETAILS 

    [WebMethod]
    public static string SaveData9(List<Dictionary<string, string>> fields, string BtnType, string id, List<Dictionary<string, string>> fields_rep, string remark, string consumer)
    {
        try
        {
            if (HttpContext.Current.Session["userName"] == null || string.IsNullOrEmpty(HttpContext.Current.Session["userName"].ToString()))
            {
                return "login";
            }
            DataTable table1 = TableData.ConvertDataTable(fields);
            DataTable table2 = TableData.ConvertDataTable(fields_rep);

            if (BtnType == "Save")
            {
                if (consumer == "NCEP" || consumer == "EHT")
                {

                    var rrno = table2.Rows[0][0].ToString().Split(',');
                    var dateofCom = table2.Rows[0][1].ToString().Split(',');
                    var type = table2.Rows[0][2].ToString().Split(',');
                    var MainmeterNO = table2.Rows[0][4].ToString().Split(',');
                    var chkMeterNo = table2.Rows[0][5].ToString().Split(',');
                    var ct = table2.Rows[0][6].ToString().Split(',');
                    var MainMeterMF = table2.Rows[0][8].ToString().Split(',');
                    var CheckMeterMF = table2.Rows[0][9].ToString().Split(',');
                    var pt = table2.Rows[0][10].ToString().Split(',');
                    var Main_fwd = table2.Rows[0][12].ToString().Split(',');
                    var Chk_fwd = table2.Rows[0][13].ToString().Split(',');
                    var Metermake = table2.Rows[0][14].ToString().Split(',');
                    var meterMake_text = table2.Rows[0][15].ToString().Split(',');
                    var mmch = "MM,CH".Split(',');
                    Param[0] = table1.Rows[0]["enity"].ToString();
                    PName[0] = "@IFID";
                    string EntityID = SQLcmd.ExecScaler("SP_BIND_ENITITY_Q1", Param, PName, Count = 1);

                    int insert = 0;

                    for (int i = 0; i < rrno.Length; i++)
                    {
                        DateTime date1 = DateTime.ParseExact(dateofCom[i], "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);

                        Param[0] = table1.Rows[0]["zone_id"].ToString();
                        Param[1] = table1.Rows[0]["circle_id"].ToString();
                        Param[2] = table1.Rows[0]["div_id"].ToString();
                        Param[3] = table1.Rows[0]["stn_id"].ToString();
                        Param[4] = table1.Rows[0]["consumer_id"].ToString();
                        Param[5] = table1.Rows[0]["enity"].ToString();
                        Param[6] = rrno[i];
                        Param[7] = date1.ToString("yyyy-MM-dd");
                        Param[8] = type[i];
                        Param[9] = MainmeterNO[i];
                        Param[10] = ct[i];
                        Param[11] = MainMeterMF[i];
                        Param[12] = pt[i];
                        Param[13] = meterMake_text[i];
                        Param[14] = Metermake[i];
                        Param[15] = Main_fwd[i];
                        Param[16] = EntityID;
                        Param[17] = user;
                        Param[18] = remark;
                        Param[19] = mmch[0];
                        Param[20] = "0";

                        PName[0] = "@ZONEID";
                        PName[1] = "@CIRCLEID";
                        PName[2] = "@DIVISIONID";
                        PName[3] = "@SUBSTN_CODE";
                        PName[4] = "@ENTITY_TYPE";
                        PName[5] = "@IFPOINTID";
                        PName[6] = "@RRNO";
                        PName[7] = "@DATEOFCOMM";
                        PName[8] = "@TYPES";
                        PName[9] = "@MTRSRLNO";
                        PName[10] = "@CTID";
                        PName[11] = "@MF";
                        PName[12] = "@PTID";
                        PName[13] = "@METER_MAKE";
                        PName[14] = "@METER_MAKE_ID";
                        PName[15] = "@FWD_REV_STATUS";
                        PName[16] = "@GENENTITY_ID";
                        PName[17] = "@ADDBY";
                        PName[18] = "@REMARKS";
                        PName[19] = "@MMCH";
                        PName[20] = "@MAINMTR_ID";

                        insert = SQLcmd.ExecNonQuery("[SP_INSERT_METERDETAILS]", Param, PName, Count = 21);
                        for (int ch = 0; ch < 1; ch++)
                        {
                            string[] para = new string[2];
                            para[0] = MainmeterNO[i]; para[1] = "MM";
                            PName[0] = "@MTRSRLNO"; PName[1] = "@MMCH";
                            DataTable data = SQLcmd.SelectData("[SP_ADDMTRUNITS_Q8]", para, PName, Count = 2);

                            Param[0] = table1.Rows[0]["zone_id"].ToString();
                            Param[1] = table1.Rows[0]["circle_id"].ToString();
                            Param[2] = table1.Rows[0]["div_id"].ToString();
                            Param[3] = table1.Rows[0]["stn_id"].ToString();
                            Param[4] = table1.Rows[0]["consumer_id"].ToString();
                            Param[5] = table1.Rows[0]["enity"].ToString();
                            Param[6] = "";
                            Param[7] = date1.ToString("yyyy-MM-dd");
                            Param[8] = type[i];
                            Param[9] = chkMeterNo[i];
                            Param[10] = ct[i];
                            Param[11] = CheckMeterMF[i];
                            Param[12] = pt[i];
                            Param[13] = meterMake_text[i];
                            Param[14] = Metermake[i];
                            Param[15] = Chk_fwd[i];
                            Param[16] = EntityID;
                            Param[17] = user;
                            Param[18] = remark;
                            Param[19] = mmch[1];
                            Param[20] = data.Rows[0]["ID"].ToString();

                            PName[0] = "@ZONEID";
                            PName[1] = "@CIRCLEID";
                            PName[2] = "@DIVISIONID";
                            PName[3] = "@SUBSTN_CODE";
                            PName[4] = "@ENTITY_TYPE";
                            PName[5] = "@IFPOINTID";
                            PName[6] = "@RRNO";
                            PName[7] = "@DATEOFCOMM";
                            PName[8] = "@TYPES";
                            PName[9] = "@MTRSRLNO";
                            PName[10] = "@CTID";
                            PName[11] = "@MF";
                            PName[12] = "@PTID";
                            PName[13] = "@METER_MAKE";
                            PName[14] = "@METER_MAKE_ID";
                            PName[15] = "@FWD_REV_STATUS";
                            PName[16] = "@GENENTITY_ID";
                            PName[17] = "@ADDBY";
                            PName[18] = "@REMARKS";
                            PName[19] = "@MMCH";
                            PName[20] = "@MAINMTR_ID";
                            insert = SQLcmd.ExecNonQuery("[SP_INSERT_METERDETAILS]", Param, PName, Count = 21);

                        }
                    }
                    return insert > 0 ? (BtnType == "Save" ? "save" : "Update") : "";
                }
                else
                {
                    DateTime date1 = DateTime.ParseExact(table2.Rows[0]["meterDate"].ToString(), "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);
                    Param[0] = table1.Rows[0]["enity"].ToString();
                    PName[0] = "@IFID";
                    string EntityID = SQLcmd.ExecScaler("SP_BIND_ENITITY_Q1", Param, PName, Count = 1);

                    //main
                    Param[0] = table1.Rows[0]["stn_id"].ToString();
                    Param[1] = table1.Rows[0]["enity"].ToString();
                    Param[2] = table2.Rows[0]["MainMeterNum"].ToString();
                    Param[3] = table2.Rows[0]["Ct"].ToString();
                    Param[4] = table2.Rows[0]["pt"].ToString();
                    Param[5] = table2.Rows[0]["MfMeter"].ToString();
                    Param[6] = table2.Rows[0]["MeterMake_text"].ToString();
                    Param[7] = user;
                    Param[8] = table2.Rows[0]["remarks"].ToString();
                    Param[9] = "";//in update it will come that why i given empty
                    Param[10] = table1.Rows[0]["zone_id"].ToString();
                    Param[11] = table1.Rows[0]["circle_id"].ToString();
                    Param[12] = table1.Rows[0]["div_id"].ToString();
                    Param[13] = table1.Rows[0]["consumer_id"].ToString();
                    Param[14] = date1.ToString("yyyy-MM-dd");
                    Param[15] = "0";//first time
                    Param[16] = "MM";
                    Param[17] = EntityID;
                    Param[18] = table2.Rows[0]["MchkImp"].ToString();
                    Param[19] = "0";
                    Param[20] = "MM";
                    Param[21] = table2.Rows[0]["MeterMake"].ToString();

                    PName[0] = "@SUBSTN_CODE";
                    PName[1] = "@IFPOINTID";
                    PName[2] = "@MTRSRLNO";
                    PName[3] = "@CTID";
                    PName[4] = "@PTID";
                    PName[5] = "@MF";
                    PName[6] = "@METER_MAKE";
                    PName[7] = "@ADDBY";
                    PName[8] = "@REMARKS";
                    PName[9] = "@REFMTRREMARKS";
                    PName[10] = "@zoneid";
                    PName[11] = "@circleid";
                    PName[12] = "@divisionid";
                    PName[13] = "@etype";
                    PName[14] = "@DATEOFCOMM";
                    PName[15] = "@MAINMTR_ID";
                    PName[16] = "@MMCH";
                    PName[17] = "@GENENTITY_ID";
                    PName[18] = "@FWDREV";
                    PName[19] = "@types";
                    PName[20] = "@FLAG";
                    PName[21] = "@METER_MAKE_ID";
                    int insertOther = SQLcmd.ExecNonQuery("[SP_INSERT_METERDETAILS_Q1]", Param, PName, Count = 22);

                    if (insertOther > 0)
                    {
                        if (table2.Rows[0]["CheckMeterNum"].ToString() != "")
                        {

                            string[] para = new string[2];
                            para[0] = table2.Rows[0]["MainMeterNum"].ToString(); para[1] = "MM";
                            PName[0] = "@MTRSRLNO"; PName[1] = "@MMCH";
                            DataTable data = SQLcmd.SelectData("[SP_ADDMTRUNITS_Q8]", para, PName, Count = 2);

                            //check
                            Param[0] = table1.Rows[0]["stn_id"].ToString();
                            Param[1] = table1.Rows[0]["enity"].ToString();
                            Param[2] = table2.Rows[0]["CheckMeterNum"].ToString();
                            Param[3] = table2.Rows[0]["Ct"].ToString();
                            Param[4] = table2.Rows[0]["pt"].ToString();
                            Param[5] = table2.Rows[0]["CheckMf"].ToString();
                            Param[6] = table2.Rows[0]["MeterMake_text"].ToString();
                            Param[7] = user;
                            Param[8] = table2.Rows[0]["remarks"].ToString();
                            Param[9] = "";//in update it will come that why i given empty
                            Param[10] = table1.Rows[0]["zone_id"].ToString();
                            Param[11] = table1.Rows[0]["circle_id"].ToString();
                            Param[12] = table1.Rows[0]["div_id"].ToString();
                            Param[13] = table1.Rows[0]["consumer_id"].ToString();
                            Param[14] = date1.ToString("yyyy-MM-dd");
                            Param[15] = data.Rows[0]["ID"].ToString();//first time
                            Param[16] = "CH";
                            Param[17] = EntityID;
                            Param[18] = table2.Rows[0]["ChImp"].ToString();
                            Param[19] = "0";
                            Param[20] = "CH";
                            Param[21] = table2.Rows[0]["MeterMake"].ToString();


                            PName[0] = "@SUBSTN_CODE";
                            PName[1] = "@IFPOINTID";
                            PName[2] = "@MTRSRLNO";
                            PName[3] = "@CTID";
                            PName[4] = "@PTID";
                            PName[5] = "@MF";
                            PName[6] = "@METER_MAKE";
                            PName[7] = "@ADDBY";
                            PName[8] = "@REMARKS";
                            PName[9] = "@REFMTRREMARKS";
                            PName[10] = "@zoneid";
                            PName[11] = "@circleid";
                            PName[12] = "@divisionid";
                            PName[13] = "@etype";
                            PName[14] = "@DATEOFCOMM";
                            PName[15] = "@MAINMTR_ID";
                            PName[16] = "@MMCH";
                            PName[17] = "@GENENTITY_ID";
                            PName[18] = "@FWDREV";
                            PName[19] = "@types";
                            PName[20] = "@FLAG";
                            PName[21] = "@METER_MAKE_ID";

                            insertOther = SQLcmd.ExecNonQuery("[SP_INSERT_METERDETAILS_Q1]", Param, PName, Count = 22);
                        }
                    }

                    return insertOther > 0 ? "save" : "";
                }
            }

            else if (BtnType == "Update")
            {
                DateTime date1 = DateTime.ParseExact(table2.Rows[0]["meterDate"].ToString(), "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);

                if (table2.Rows[0]["MainMeterNum"].ToString() != "" && table2.Rows[0]["CheckMeterNum"].ToString() == "")
                {
                    Param[0] = table2.Rows[0]["MainMeterNum"].ToString();
                    Param[1] = table2.Rows[0]["Ct"].ToString();
                    Param[2] = table2.Rows[0]["pt"].ToString();
                    Param[3] = table2.Rows[0]["MeterMake_text"].ToString();
                    Param[4] = table2.Rows[0]["MeterMake"].ToString();
                    Param[5] = user;
                    Param[6] = date1.ToString("yyyy-MM-dd");
                    Param[7] = table2.Rows[0]["remarks"].ToString();
                    Param[8] = table2.Rows[0]["MchkImp"].ToString();
                    Param[9] = id;
                    Param[10] = table2.Rows[0]["UpdateRRNo"].ToString();

                }
                else if (table2.Rows[0]["MainMeterNum"].ToString() == "" && table2.Rows[0]["CheckMeterNum"].ToString() != "")
                {
                    Param[0] = table2.Rows[0]["CheckMeterNum"].ToString();
                    Param[1] = table2.Rows[0]["Ct"].ToString();
                    Param[2] = table2.Rows[0]["pt"].ToString();
                    Param[3] = table2.Rows[0]["MeterMake_text"].ToString();
                    Param[4] = table2.Rows[0]["MeterMake"].ToString();
                    Param[5] = user;
                    Param[6] = date1.ToString("yyyy-MM-dd");
                    Param[7] = table2.Rows[0]["remarks"].ToString();
                    Param[8] = table2.Rows[0]["ChImp"].ToString();
                    Param[9] = id;
                    Param[10] = "";
                }

                PName[0] = "@MTRSRLNO";
                PName[1] = "@CTID";
                PName[2] = "@PTID";
                PName[3] = "@METER_MAKE";
                PName[4] = "@METER_MAKE_ID";
                PName[5] = "@ADDBY";
                PName[6] = "@DATEOFCOMM";
                PName[7] = "@REMARKS";
                PName[8] = "@FWD_REV_STATUS";
                PName[9] = "@ID";
                PName[10] = "@RRNO";
                return SQLcmd.ExecNonQuery("[SP_UPDATE_METER_DETAILS_Q1]", Param, PName, Count = 11) > 0 ? "Update" : "";
            }
        }
        catch (Exception ex)
        {
            return ex.Message.Contains("duplicate key") ? "exits" : "";
        }
        return "";
    }
    [WebMethod]
    public static object BindStnData(string IFPoint)
    {
        try
        {
            Param[0] = IFPoint;
            PName[0] = "@IFID";
            var dataTable = SQLcmd.SelectData("SP_BIND_IFPOINT_DETAILS", Param, PName, Count = 1);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => x.ItemArray).ToArray();
            }
        }
        catch (Exception Ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string CheckRRNo(string RRNo)
    {
        try
        {
            Param[0] = RRNo;
            PName[0] = "@RRNO";

            var table = SQLcmd.SelectData("SP_CHECK_RRNO_Q1", Param, PName, Count = 1);
            if (table.Rows.Count > 0)
            {
                return "exits";
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string CheckMeter(string meterNum)
    {
        try
        {
            Param[0] = meterNum;
            PName[0] = "@METERNUM";
            var table = SQLcmd.SelectData("SP_CHECK_METER_Q2", Param, PName, Count = 1);
            if (table.Rows.Count > 0)
            {
                return "exits";
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static List<TableData.Bind_Meter_Details> Bind_Meter_Details(string zone, string cir, string div, string consumer)
    {
        try
        {
            Param[0] = zone;
            Param[1] = cir;
            Param[2] = div;
            Param[3] = consumer;

            PName[0] = "@ZONEID";
            PName[1] = "@CIRCLEID";
            PName[2] = "@DIVISIONID";
            PName[3] = "@CONSUMERID";
            var dataTable = SQLcmd.SelectData("SP_BIND_METER_DETAILS", Param, PName, Count = 4);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.Bind_Meter_Details
                {
                    ID = x.Field<int>("ID"),
                    ESCOM_NAME = x.Field<string>("ESCOM_NAME"),
                    ESCOM_ID = x.Field<string>("ESCOM_ID"),
                    ZONE_NAME = x.Field<string>("ZONE_NAME"),
                    ZONEID = x.Field<string>("ZONEID"),
                    STATION_NAME = x.Field<string>("STATION_NAME"),
                    SUBSTN_CODE = x.Field<string>("SUBSTN_CODE"),
                    CONSUMER = x.Field<string>("ENTITY TYPE"),
                    consumer_id = x.Field<string>("CONSUMERNAME"),
                    CTRATIO_NAME = x.Field<string>("CTRATIO_NAME"),
                    CTID = x.Field<int>("CTID"),
                    PTRATIO_NAME = x.Field<string>("PTRATIO_NAME"),
                    PTID = x.Field<int>("PTID"),
                    IFPOINTNAME = x.Field<string>("IFPOINTNAME"),
                    IFPOINTID = x.Field<int>("IFPOINTID"),
                    RRNO = x.Field<string>("RRNO"),
                    MTRSRLNO = x.Field<string>("MTRSRLNO"),
                    MF = x.IsNull("MF") ? 0f : Convert.ToSingle(x["MF"]),
                    METER_MAKE = x.Field<string>("METER_MAKE"),
                    METER_MAKE_ID = x.Field<int>("METER_MAKE_ID"),
                    MMCH = x.Field<string>("MMCH"),
                    FWD = x.Field<string>("FWD"),
                    DATEOFCOMM = x.Field<string>("DATEOFCOMM"),
                    REMARKS = x.Field<string>("REMARKS"),
                    ADDON = x.Field<string>("ADDON"),
                    ADDBY = x.Field<string>("ADDBY")
                    //CAPICITY = x.IsNull("CAPICITY") ? 0f : Convert.ToSingle(x["CAPICITY"]),

                }).ToList();
            }
        }
        catch (Exception Ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static object BindExitsMeterDetails(string IFPoint)
    {
        try
        {
            Param[0] = IFPoint;
            PName[0] = "@IFPOINTID";
            var dataTable = SQLcmd.SelectData("SP_BIND_METER_DETAILS_Q1", Param, PName, Count = 1);

            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => x.ItemArray).ToArray();
            }
        }
        catch (Exception Ex)
        {

        }
        return null;
    }

    [WebMethod]
    public static string SaveData10(List<Dictionary<string, string>> repeatedFields, string BtnType, string ifPoint, string MtrNo)
    {
        try
        {
            int inserted = 0;

            var table_2 = TableData.ConvertDataTable(repeatedFields);

            Param[0] = ifPoint;
            PName[0] = "@IFID";
            string EntityID = SQLcmd.ExecScaler("SP_BIND_ENITITY_Q1", Param, PName, Count = 1);

            Param[0] = MtrNo;
            PName[0] = "@MTRSRLNO";
            string mtrSlno_id = SQLcmd.ExecScaler("SP_BIND_MAIN_ID_Q1", Param, PName, Count = 1);
            //if (table_1.Rows.Count > 0 || table_1 != null)
            //{
            //    Param[0] = EntityID;
            //    Param[1] = ifPoint;
            //    Param[2] = table_1.Rows[0]["genName"].ToString().Trim();
            //    Param[3] = table_1.Rows[0]["genType"].ToString();
            //    Param[4] = table_1.Rows[0]["rrno"].ToString().Trim();
            //    Param[5] = table_1.Rows[0]["ct"].ToString();
            //    Param[6] = table_1.Rows[0]["pt"].ToString();
            //    Param[7] = table_1.Rows[0]["cap"].ToString();
            //    Param[8] = table_1.Rows[0]["mainMtr"].ToString().Trim();
            //    Param[9] = table_1.Rows[0]["mainMF"].ToString().Trim();
            //    Param[10] = table_1.Rows[0]["ExpMain"].ToString();
            //    Param[11] = "MM";
            //    Param[12] = "0";
            //    Param[13] = user;
            //    Param[14] = table_1.Rows[0]["mtrMake_text"].ToString();
            //    Param[15] = table_1.Rows[0]["mtrMake"].ToString();
            //    Param[16] = mtrSlno_id;

            //    PName[0] = "@ENTITY_ID";
            //    PName[1] = "@IFID";
            //    PName[2] = "@GENERATOR_NAME";
            //    PName[3] = "@GENID";
            //    PName[4] = "@RRNO";
            //    PName[5] = "@CTID";
            //    PName[6] = "@PTID";
            //    PName[7] = "@CAPACITY";
            //    PName[8] = "@METER_NUM";
            //    PName[9] = "@MF";
            //    PName[10] = "@FWD_REV_STATUS";
            //    PName[11] = "@MMCH";
            //    PName[12] = "@MAINMTR_ID";
            //    PName[13] = "@ADDEDBY";
            //    PName[14] = "@METER_MAKE";
            //    PName[15] = "@Mtr_Make_Id";
            //    PName[16] = "@METER_ID";
            //    inserted = SQLcmd.ExecNonQuery("SP_INSERT_CHILD_MTR_Q1", Param, PName, Count = 17);

            //    string[] para = new string[2];
            //    para[0] = table_1.Rows[0]["mainMtr"].ToString().Trim(); para[1] = "MM";
            //    PName[0] = "@MTRSRLNO"; PName[1] = "@MMCH";
            //    DataTable data = SQLcmd.SelectData("[SP_BIND_CHILD_ID_Q1]", para, PName, Count = 2);
            //    Param[0] = EntityID;
            //    Param[1] = ifPoint;
            //    Param[2] = table_1.Rows[0]["genName"].ToString().Trim();
            //    Param[3] = table_1.Rows[0]["genType"].ToString();
            //    Param[4] = table_1.Rows[0]["rrno"].ToString().Trim();
            //    Param[5] = table_1.Rows[0]["ct"].ToString();
            //    Param[6] = table_1.Rows[0]["pt"].ToString();
            //    Param[7] = "0";
            //    Param[8] = table_1.Rows[0]["checkMtr"].ToString().Trim();
            //    Param[9] = table_1.Rows[0]["checkMF"].ToString();
            //    Param[10] = table_1.Rows[0]["ExpChk"].ToString();
            //    Param[11] = "CH";
            //    Param[12] = data.Rows[0]["ID"].ToString();
            //    Param[13] = user;
            //    Param[14] = table_1.Rows[0]["mtrMake_text"].ToString();
            //    Param[15] = table_1.Rows[0]["mtrMake"].ToString();
            //    Param[16] = mtrSlno_id;

            //    PName[0] = "@ENTITY_ID";
            //    PName[1] = "@IFID";
            //    PName[2] = "@GENERATOR_NAME";
            //    PName[3] = "@GENID";
            //    PName[4] = "@RRNO";
            //    PName[5] = "@CTID";
            //    PName[6] = "@PTID";
            //    PName[7] = "@CAPACITY";
            //    PName[8] = "@METER_NUM";
            //    PName[9] = "@MF";
            //    PName[10] = "@FWD_REV_STATUS";
            //    PName[11] = "@MMCH";
            //    PName[12] = "@MAINMTR_ID";
            //    PName[13] = "@ADDEDBY";
            //    PName[14] = "@METER_MAKE";
            //    PName[15] = "@Mtr_Make_Id";
            //    PName[16] = "@METER_ID";
            //    inserted = SQLcmd.ExecNonQuery("SP_INSERT_CHILD_MTR_Q1", Param, PName, Count = 17);
            //}
            if (table_2.Columns.Count > 0 && table_2 != null)
            {

                var genName = table_2.Rows[0]["Generation"].ToString().Trim().Split('@');
                var RRNo = table_2.Rows[0]["RRNo"].ToString().Trim().Split('@');
                var cap = table_2.Rows[0]["Capacity"].ToString().Trim().Split('@');
                var mainMtr = table_2.Rows[0]["MainMtr"].ToString().Trim().Split('@');
                var mainMF = table_2.Rows[0]["MainMF"].ToString().Trim().Split('@');
                var chkMtr = table_2.Rows[0]["ChkMtr"].ToString().Trim().Split('@');
                var chkMF = table_2.Rows[0]["ChkMF"].ToString().Trim().Split('@');
                var GenType_id = table_2.Rows[0]["Gentype_id"].ToString().Trim().Split('@');
                var mtrMake = table_2.Rows[0]["MtrMake"].ToString().Trim().Split('@');
                var mtrMake_id = table_2.Rows[0]["MtrMake_id"].ToString().Trim().Split('@');
                var ct = table_2.Rows[0]["ct"].ToString().Trim().Split('@');
                var ct_id = table_2.Rows[0]["ct_id"].ToString().Trim().Split('@');
                var pt = table_2.Rows[0]["pt"].ToString().Trim().Split('@');
                var pt_id = table_2.Rows[0]["pt_id"].ToString().Trim().Split('@');
                var MainImp = table_2.Rows[0]["MainCheckBox_mm"].ToString().Split('@');
                var CheckImp = table_2.Rows[0]["ChkBox_ch"].ToString().Split('@');
                var flag = "MM,CH".Split(',');
                for (int insert = 0; insert < RRNo.Length; insert++)
                {
                    Param[0] = EntityID;
                    Param[1] = ifPoint;
                    Param[2] = genName[insert];
                    Param[3] = GenType_id[insert];
                    Param[4] = RRNo[insert];
                    Param[5] = ct_id[insert];
                    Param[6] = pt_id[insert];
                    Param[7] = cap[insert];
                    Param[8] = mainMtr[insert];
                    Param[9] = mainMF[insert];
                    Param[10] = MainImp[insert];
                    Param[11] = flag[0];
                    Param[12] = "0";
                    Param[13] = user;
                    Param[14] = mtrMake[insert];
                    Param[15] = mtrMake_id[insert];
                    Param[16] = mtrSlno_id;

                    PName[0] = "@ENTITY_ID";
                    PName[1] = "@IFID";
                    PName[2] = "@GENERATOR_NAME";
                    PName[3] = "@GENID";
                    PName[4] = "@RRNO";
                    PName[5] = "@CTID";
                    PName[6] = "@PTID";
                    PName[7] = "@CAPACITY";
                    PName[8] = "@METER_NUM";
                    PName[9] = "@MF";
                    PName[10] = "@FWD_REV_STATUS";
                    PName[11] = "@MMCH";
                    PName[12] = "@MAINMTR_ID";
                    PName[13] = "@ADDEDBY";
                    PName[14] = "@METER_MAKE";
                    PName[15] = "@Mtr_Make_Id";
                    PName[16] = "@METER_ID";
                    inserted = SQLcmd.ExecNonQuery("SP_INSERT_CHILD_MTR_Q1", Param, PName, Count = 17);
                    {
                        string[] para = new string[2];
                        para[0] = mainMtr[insert]; para[1] = "MM";
                        PName[0] = "@MTRSRLNO"; PName[1] = "@MMCH";
                        DataTable data = SQLcmd.SelectData("[SP_BIND_CHILD_ID_Q1]", para, PName, Count = 2);

                        Param[0] = EntityID;
                        Param[1] = ifPoint;
                        Param[2] = genName[insert];
                        Param[3] = GenType_id[insert];
                        Param[4] = RRNo[insert];
                        Param[5] = ct_id[insert];
                        Param[6] = pt_id[insert];
                        Param[7] = "0";
                        Param[8] = chkMtr[insert];
                        Param[9] = chkMF[insert];
                        Param[10] = CheckImp[insert];
                        Param[11] = flag[1];
                        Param[12] = data.Rows[0]["ID"].ToString();
                        Param[13] = user;
                        Param[14] = mtrMake[insert];
                        Param[15] = mtrMake_id[insert];
                        Param[16] = mtrSlno_id;

                        PName[0] = "@ENTITY_ID";
                        PName[1] = "@IFID";
                        PName[2] = "@GENERATOR_NAME";
                        PName[3] = "@GENID";
                        PName[4] = "@RRNO";
                        PName[5] = "@CTID";
                        PName[6] = "@PTID";
                        PName[7] = "@CAPACITY";
                        PName[8] = "@METER_NUM";
                        PName[9] = "@MF";
                        PName[10] = "@FWD_REV_STATUS";
                        PName[11] = "@MMCH";
                        PName[12] = "@MAINMTR_ID";
                        PName[13] = "@ADDEDBY";
                        PName[14] = "@METER_MAKE";
                        PName[15] = "@Mtr_Make_Id";
                        PName[16] = "@METER_ID";
                        inserted = SQLcmd.ExecNonQuery("SP_INSERT_CHILD_MTR_Q1", Param, PName, Count = 17);
                    }
                }
            }

            return inserted > 0 ? "save" : "";

        }
        catch (Exception Ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static string CalculateCap(string ifid, string cap)
    {
        try
        {
            string retval;
            Param[0] = ifid;
            PName[0] = "@IFID";

            var data = SQLcmd.SelectData("SP_CHECK_CAP_Q1", Param, PName, Count = 1);

            string ecap = data.Rows[0]["EXISTCAP"].ToString();
            string acap = data.Rows[0]["AVAILCAP"].ToString();
            //string recap = data.Rows[0]["REMCAP"].ToString();


            if (((Convert.ToInt32(acap) - Convert.ToInt32(ecap)) - Convert.ToInt32(cap)) >= 0)
            {
                return retval = "0";
            }
            else
            {
                return retval = "1";
            }
        }
        catch (Exception Ex)
        {
        }
        return null;
    }
    [WebMethod]
    public static string CheckMainChild(string val)
    {
        try
        {
            Param[0] = val.Trim();
            PName[0] = "@METER_NUM";
            var checkdt = SQLcmd.SelectData("SP_CHECK_MTRNUM", Param, PName, Count = 1);

            if (checkdt.Rows.Count > 0 && checkdt != null)
            {
                return "exits";
            }
        }
        catch (Exception Ex)
        {
        }
        return null;
    }
    [WebMethod]
    public static string Bind_ChildMeter_Details(string MtrSlno)
    {
        try
        {
            Param[0] = MtrSlno.Trim();
            PName[0] = "@MTRSRLNO";

            var table = SQLcmd.SelectData("SP_BIND_CHILD_MTR_Q1", Param, PName, Count = 1);
            if (table.Rows.Count > 0 && table != null)
            {
                return JsonConvert.SerializeObject(table);
            }
        }
        catch (Exception Ex)
        {
        }
        return null;
    }
    [WebMethod]
    public static string UpdateChildMeter(List<Dictionary<string, string>> ChildFieldsUpdate, string MainMtrId, string ChkMtrId)
    {
        try
        {
            var table = TableData.ConvertDataTable(ChildFieldsUpdate);


            if (table.Rows.Count > 0 && table != null)
            {
                string mainImp = table.Rows[0]["mainImpChecked"].ToString() == "False" ? "F" : "R";
                string chkImp = table.Rows[0]["chkImpChecked"].ToString() == "False" ? "F" : "R";

                Param[0] = table.Rows[0]["genType"].ToString();
                Param[1] = table.Rows[0]["rrNumber"].ToString();
                Param[2] = table.Rows[0]["ctr"].ToString();
                Param[3] = table.Rows[0]["ptr"].ToString();
                Param[4] = table.Rows[0]["capacity"].ToString();
                Param[5] = table.Rows[0]["mainMtr"].ToString();
                Param[6] = table.Rows[0]["mainMf"].ToString();
                Param[7] = mainImp;
                Param[8] = user;
                Param[9] = table.Rows[0]["mtrMake_Text"].ToString();
                Param[10] = table.Rows[0]["mtrMake"].ToString();
                Param[11] = MainMtrId;

                PName[0] = "@GENID";
                PName[1] = "@RRNO";
                PName[2] = "@CTID";
                PName[3] = "@PTID";
                PName[4] = "@CAPACITY";
                PName[5] = "@METER_NUM";
                PName[6] = "@MF";
                PName[7] = "@FWD_REV_STATUS";
                PName[8] = "@ADDEDBY";
                PName[9] = "@METER_MAKE";
                PName[10] = "@Mtr_Make_Id";
                PName[11] = "@ID";

                int update = SQLcmd.ExecNonQuery("SP_UPDATE_CHILD_MTR_Q1", Param, PName, Count = 12);

                {
                    Param[0] = table.Rows[0]["genType"].ToString();
                    Param[1] = table.Rows[0]["rrNumber"].ToString();
                    Param[2] = table.Rows[0]["ctr"].ToString();
                    Param[3] = table.Rows[0]["ptr"].ToString();
                    Param[4] = table.Rows[0]["capacity"].ToString();
                    Param[5] = table.Rows[0]["chkMtr"].ToString();
                    Param[6] = table.Rows[0]["chkMf"].ToString();
                    Param[7] = chkImp;
                    Param[8] = user;
                    Param[9] = table.Rows[0]["mtrMake_Text"].ToString();
                    Param[10] = table.Rows[0]["mtrMake"].ToString();
                    Param[11] = ChkMtrId;

                    PName[0] = "@GENID";
                    PName[1] = "@RRNO";
                    PName[2] = "@CTID";
                    PName[3] = "@PTID";
                    PName[4] = "@CAPACITY";
                    PName[5] = "@METER_NUM";
                    PName[6] = "@MF";
                    PName[7] = "@FWD_REV_STATUS";
                    PName[8] = "@ADDEDBY";
                    PName[9] = "@METER_MAKE";
                    PName[10] = "@Mtr_Make_Id";
                    PName[11] = "@ID";

                    update = SQLcmd.ExecNonQuery("SP_UPDATE_CHILD_MTR_Q1", Param, PName, Count = 12);
                }

                return update > 0 ? "Update" : "";
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
}