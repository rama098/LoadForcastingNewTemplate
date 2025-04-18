
using Microsoft.SqlServer.Server;
using SqlCmdS;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Security.Policy;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AddMasterStationDetails : System.Web.UI.Page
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
        catch(Exception ex) 
        {

        }
    }

    //DROP DOWN FOR VOLTAGE_STATOINS
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GETSTATIONS_VOLT(string volttaluk)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = volttaluk;
            PName[0] = "@TALUK_ID";

            DataTable dt = SQLcmd.SelectData("SP_GET_STATION_VOLT", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["STATION_ID"].ToString()},
                {"Name", row["STATION_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //DROP DOWN FOR VOLTAGE_TALUKS
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GETTALUKS_VOLT(string voltdistrict)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = voltdistrict;
            PName[0] = "@DISTRICT_ID";

            DataTable dt = SQLcmd.SelectData("SP_GET_TALUK_VOLT", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["TALUK_ID"].ToString()},
                {"Name", row["TALUK_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //DROP DOWN FOR VOLTAGE_DISTRICTS
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GETDISTRICTS_VOLT(string voltdivision)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = voltdivision;
            PName[0] = "@DIVISION_ID";

            DataTable dt = SQLcmd.SelectData("SP_GETDISTRICTS_VOLT", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["DISTRICT_ID"].ToString()},
                {"Name", row["DISTRICT_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //DROP DOWN FOR VOLTAGE_DIVISIONS
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GETDIVISION_VOLT(string voltcircle)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = voltcircle;
            PName[0] = "@CIRCLE_ID";

            DataTable dt = SQLcmd.SelectData("SP_SUBDIV_Z66", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["DIVISION_ID"].ToString()},
                {"Name", row["DIVISION_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }

    //Drop Down For VOLTAGE
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetCIRCLE_VOLT(string voltzone)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = voltzone;
            PName[0] = "@ZONE_ID";

            DataTable dt = SQLcmd.SelectData("SP_MDIVISION_Z3", Param, PName, Count = 1);


            //DataTable dt = SQLcmd.SelectQuery("SP_MDIVISION_Z3");
            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["CIRCLE_ID"].ToString()},
                {"Name", row["CIRCLE_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //Drop Down For STATIONS_CIRCLES
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetSTATIONS_CTCIRCLE(string stnzone)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = stnzone;
            PName[0] = "@ZONE_ID";

            DataTable dt = SQLcmd.SelectData("SP_SUBDIVISION_Z6", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["CIRCLE_ID"].ToString()},
                {"Name", row["CIRCLE_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //Drop Down For STATIONS_VOLTAGE
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetSTATIONS_VOLTAGE()
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            DataTable dt = SQLcmd.SelectQuery("SP_STATION_VOLT");

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["VOLTAGE_ID"].ToString()},
                {"Name", row["VOLTAGE_CLASS_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //Drop Down For STATIONS_DIVISION
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetSTATIONS_DIVISION()
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
           
            DataTable dt = SQLcmd.SelectQuery("SP_STATION_DIVI");

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["DIVISION_ID"].ToString()},
                {"Name", row["DIVISION_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //DROP DOWN FOR STATIONS_DISTRICT
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GETSTATIONS_DISTRICT(string stndivsion)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = stndivsion;
            PName[0] = "@DIVISION_ID";

            DataTable dt = SQLcmd.SelectData("SP_GETDISTRICTS_VOLT", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["DISTRICT_ID"].ToString()},
                {"Name", row["DISTRICT_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //DROP DOWN FOR STATIONS_TALUKS
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GETSTATIONS_TALUKS(string stnodist)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = stnodist;
            PName[0] = "@DISTRICT_ID";

            DataTable dt = SQLcmd.SelectData("SP_GET_TALUK_VOLT", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["TALUK_ID"].ToString()},
                {"Name", row["TALUK_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //Drop Down For TALUK_DISTRICT
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetDISTRICT_TALUK()
    {
        List<Dictionary<string, string>> CONSTI = new List<Dictionary<string, string>>();
        try
        {
            DataTable dt = SQLcmd.SelectQuery("SP_VIEWCONSTI_11");
            foreach (DataRow row in dt.Rows)
            {
                var ESCOM = new Dictionary<string, string>
            {
                {"ID", row["DISTRICT_ID"].ToString()},
                {"Name", row["DISTRICT_NAME"].ToString()}
            };
                CONSTI.Add(ESCOM);
            }
        }
        catch (Exception ex)
        {

        }
        return CONSTI;
    }


    //Drop Down For CONSTITUENCY_DISTRICT
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetCONSTI()
    {
        List<Dictionary<string, string>> CONSTI = new List<Dictionary<string, string>>();
        try
        {
            DataTable dt = SQLcmd.SelectQuery("SP_VIEWCONSTI_11");
            foreach (DataRow row in dt.Rows)
            {
                var ESCOM = new Dictionary<string, string>
            {
                {"ID", row["DISTRICT_ID"].ToString()},
                {"Name", row["DISTRICT_NAME"].ToString()}
            };
                CONSTI.Add(ESCOM);
            }
        }
        catch (Exception ex)
        {

        }
        return CONSTI;
    }


    //Drop Down For DISTRICT_DIVISION
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetDISTDIVSIONE(string distcirc)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = distcirc;
            PName[0] = "@CIRCLE_ID";

            DataTable dt = SQLcmd.SelectData("SP_SUBDIV_Z66", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["DIVISION_ID"].ToString()},
                {"Name", row["DIVISION_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //Drop Down For DISTRICT_CIRCLES
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetDISTRICTCIRCLE(string distzone)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = distzone;
            PName[0] = "@ZONE_ID";

            DataTable dt = SQLcmd.SelectData("SP_SUBDIVISION_Z6", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["CIRCLE_ID"].ToString()},
                {"Name", row["CIRCLE_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }

    //Drop Down For SUB_DIVISION
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetSUBDIVSIONE()
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            DataTable dt = SQLcmd.SelectQuery("SP_SUBDIV_Z66");

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["DIVISION_ID"].ToString()},
                {"Name", row["DIVISION_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }

    //Drop Down For SUBDIVISION_CIRCLE
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetSUBDIVCIRCLE(string subzone)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = subzone;
            PName[0] = "@ZONE_ID";

            DataTable dt = SQLcmd.SelectData("SP_SUBDIVISION_Z6", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["CIRCLE_ID"].ToString()},
                {"Name", row["CIRCLE_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }

    //Drop Down For MWDIVISION_CIRCLE
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetMWCIRCLE()
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            
            DataTable dt = SQLcmd.SelectQuery("SP_MWDIVISION_Z4");

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["CIRCLE_ID"].ToString()},
                {"Name", row["CIRCLE_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //Drop Down For TLSSDIVISION_CIRCLE
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetTLSSCIRCLE()
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            DataTable dt = SQLcmd.SelectQuery("SP_MTLSSDIVISION_Z3");
            
            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["CIRCLE_ID"].ToString()},
                {"Name", row["CIRCLE_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }

    //Drop Down For TLSSDIVISION_DIVISION
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetTLSSDIVISION(string tlssdivisioncircle)
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            Param[0] = tlssdivisioncircle;
            PName[0] = "@CIRCLE_ID";

            DataTable dt = SQLcmd.SelectData("SP_SUBDIV_Z66", Param, PName, Count = 1);

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["DIVISION_ID"].ToString()},
                {"Name", row["DIVISION_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //Drop Down For DIVISION
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetCIRCLE()
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            DataTable dt = SQLcmd.SelectQuery("SP_MDIVISION_Z3");

            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["CIRCLE_ID"].ToString()},
                {"Name", row["CIRCLE_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }


    //Drop Down For Circle
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetZones()
    {
        List<Dictionary<string, string>> zones = new List<Dictionary<string, string>>();
        try
        {
            DataTable dt = SQLcmd.SelectQuery("SP_MZONE_Z1");
            foreach (DataRow row in dt.Rows)
            {
                var zone = new Dictionary<string, string>
            {
                {"ID", row["ZONE_ID"].ToString()},
                {"Name", row["ZONE_NAME"].ToString()}
            };
                zones.Add(zone);
            }
        }
        catch (Exception ex)
        {

        }
        return zones;
    }

    //Drop Down For ZONES
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<Dictionary<string, string>> GetESCOMS()
    {
        List<Dictionary<string, string>> ESCOMS = new List<Dictionary<string, string>>();
        try
        {
            DataTable dt = SQLcmd.SelectQuery("SP_MESCOMS_Z2");
            foreach (DataRow row in dt.Rows)
            {
                var ESCOM = new Dictionary<string, string>
            {
                {"ID", row["ESCOM_ID"].ToString()},
                {"Name", row["ESCOM_NAME"].ToString()}
            };
                ESCOMS.Add(ESCOM);
            }
        }
        catch (Exception ex)
        {

        }
        return ESCOMS;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveVOLTAGE(string voltname , string voltcode)
    {
        string valuere = "";

        try
        {

            Param[0] = voltname;
            Param[1] = voltcode;
            //Param[2] = voltcircle;
            //Param[3] = voltdivision;
            //Param[4] = voltdistrict;
            //Param[5] = volttaluk;
            //Param[6] = voltstation;
            Param[2] = user;

            PName[0] = "@VOLTAGE_CLASS_NAME";
            PName[1] = "@VOLTAGE_CODE";
            //PName[2] = "@CIRCLE_ID";
            //PName[3] = "@DIVISION_ID";
            //PName[4] = "@DISTRICT_ID";
            //PName[5] = "@TALUK_ID";
            //PName[6] = "@STATION_ID";
            PName[2] = "@VOLTAGE_ADDBY";


            Count = 3;

            int dt = SQLcmd.ExecNonQuery("SP_MASTER_VOLTAGE_12", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveCONSTITUENCY(string constiname, string constidist, string constioffi,
       string constimob, string constiemail, string constifax, string constiphone, string constiadd)
    {
        string valuere = "";

        try
        {

            Param[0] = constiname;
            Param[1] = constidist;
            Param[2] = constioffi;
            Param[3] = constimob;
            Param[4] = constiemail;
            Param[5] = constifax;
            Param[6] = constiphone;
            Param[7] = constiadd;
            Param[8] = user;

            PName[0] = "@CONSTITUENCY_NAME";
            PName[1] = "@DISTRICT_ID";
            PName[2] = "@CONSTITUENCY_OFFICER";
            PName[3] = "@CONSTITUENCY_MOBNO";
            PName[4] = "@CONSTITUENCY_EMAIL";
            PName[5] = "@CONSTITUENCY_FAX";
            PName[6] = "@CONSTITUENCY_PHNO";
            PName[7] = "@CONSTITUENCY_ADDRESS";
            PName[8] = "@CONSTITUENCY_ADDBY";


            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MASTER_CONSTI_11", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveSTATIONS(string stnname,string stndivsion,string stndate, string stnvolt,
        string stncapacity,  string stnoffic,string stnmob, string stnemail, string stnfax,
        string stnphone, string stnaddress, string stnalongitude, string stnlatitude, string stnbelongs)
    {
        string valuere = "";

        try
        {
           
            DateTime commissionDate;
            if (DateTime.TryParseExact(stndate, "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out commissionDate))
            {
                stndate = commissionDate.ToString("yyyy-MM-dd"); // Format to SQL-friendly format
            }

            Param[0] = stnname;
            Param[1] = stndivsion;
            Param[2] = stndate;
            Param[3] = stnvolt;
            Param[4] = stncapacity;
            Param[5] = stnoffic;
            Param[6] = stnmob;
            Param[7] = stnemail;
            Param[8] = stnfax;
            Param[9] = stnphone;
            Param[10] = stnaddress;
            Param[11] = stnalongitude;
            Param[12] = stnlatitude;
            Param[13] = stnbelongs;
            Param[14] = user;

            PName[0] = "@STATION_NAME";
            PName[1] = "@DIVISION_ID";
            PName[2] = "@STATION_DATE_OF_COMMISSION";
            PName[3] = "@VOLTAGE_CLASS_ID";
            PName[4] = "@TRANSFORMER_CAPACITY_IN_MVA";
            PName[5] = "@STATION_OFFICER";
            PName[6] = "@STATION_MOBNO";
            PName[7] = "@STATION_EMAIL";
            PName[8] = "@STATION_FAX";
            PName[9] = "@STATION_PHNO";
            PName[10] = "@STATION_ADDRESS";
            PName[11] = "@STATION_LATITUDE";
            PName[12] = "@STATION_LONGITUDE";
            PName[13] = "@STATION_BELONGS_TO";
            PName[14] = "@STATION_ADDBY";

            Count = 15;

            int dt = SQLcmd.ExecNonQuery("SP_MASTER_STATION_M10", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveTALUK(string talukname, string talukdist, string talukoffi,
        string talukmob, string talukmail, string talukfax, string talukphone, string talukadd)
    {
        string valuere = "";


        try
        {

            Param[0] = talukname;
            Param[1] = talukdist;
            Param[2] = talukoffi;
            Param[3] = talukmob;
            Param[4] = talukmail;
            Param[5] = talukfax;
            Param[6] = talukphone;
            Param[7] = talukadd;
            Param[8] = user;


            PName[0] = "@TALUK_NAME";
            PName[1] = "@DISTRICT_ID";
            PName[2] = "@TALUK_OFFICER";
            PName[3] = "@TALUK_MOBNO";
            PName[4] = "@TALUK_EMAIL";
            PName[5] = "@TALUK_FAX";
            PName[6] = "@TALUK_PHNO";
            PName[7] = "@TALUK_ADDRESS";
            PName[8] = "@TALUK_ADDBY";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MASTER_TALUK_10", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveDISTRICT(string distname, string distzone,string distofficer, string distmobile, 
        string distemail,string distfax, string distphone, string distaddress)
    {
        string valuere = "";

        try
        {

            Param[0] = distname;
            Param[1] = distzone;
            Param[2] = distofficer;
            Param[3] = distmobile;
            Param[4] = distemail;
            Param[5] = distfax;
            Param[6] = distphone;
            Param[7] = distaddress;
            Param[8] = user;

            PName[0] = "@DISTRICT_NAME";
            PName[1] = "@ZONE_ID";
            PName[2] = "@DISTRICT_OFFICER";
            PName[3] = "@DISTRICT_MOB";
            PName[4] = "@DISTRICT_EMAIL";
            PName[5] = "@DISTRICT_FAX";
            PName[6] = "@DISTRICT_PHNO";
            PName[7] = "@DISTRICT_ADDRESS";
            PName[8] = "@DISTRICT_ADDBY";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MASTER_DISTRICT_M7", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveSUBDIVISION(string subname, 
        string subdivsion, string subofficer, string submobile, string subemail,
        string subfax, string subphone, string subaddress)
    {
        string valuere = "";


        try
        {

            Param[0] = subname;
            Param[1] = subdivsion;
            Param[2] = subofficer;
            Param[3] = submobile;
            Param[4] = subemail;
            Param[5] = subfax;
            Param[6] = subphone;
            Param[7] = subaddress;
            Param[8] = user;

            PName[0] = "@SUBDIVISION_NAME";
            PName[1] = "@DIVISION_ID";
            PName[2] = "@SUBDIVISION_OFFICER";
            PName[3] = "@SUBDIVISION_MOB";
            PName[4] = "@SUBDIVISION_EMAIL";
            PName[5] = "@SUBDIVISION_FAX";
            PName[6] = "@SUBDIVISION_PHNO";
            PName[7] = "@SUBDIVISION_ADDRESS";
            PName[8] = "@SUBDIVISION_ADDBY";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MASTER_SUBDIV_M6", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveMWDIVISION(string mwdivisionname, string mwdivisioncircle,
        string mwdivisionoffice, string mwdivisionmob, string mwdivisionmail, string mwdivisionfax,
        string mwdivisionphone, string mwdivisionaddr)
    {
        string valuere = "";


        try
        {

            Param[0] = mwdivisionname;
            Param[1] = mwdivisioncircle;
            Param[2] = mwdivisionoffice;
            Param[3] = mwdivisionmob;
            Param[4] = mwdivisionmail;
            Param[5] = mwdivisionfax;
            Param[6] = mwdivisionphone;
            Param[7] = mwdivisionaddr;
            Param[8] = user;

            PName[0] = "@MWDIVISION_NAME";
            PName[1] = "@CIRCLE_ID";
            PName[2] = "@MWDIVISION_OFFICER";
            PName[3] = "@MWDIVISION_MOB";
            PName[4] = "@MWDIVISION_EMAIL";
            PName[5] = "@MWDIVISION_FAX";
            PName[6] = "@MWDIVISION_PHNO";
            PName[7] = "@MWDIVISION_ADDRESS";
            PName[8] = "@MWDIVISION_ADDBY";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MASTER_MWDIVI", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }



    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveTLSSDIVISION(string tlssdivisionname,  string tlssdivisioncircle,
        string tlssdivisionoffice, string tlssdivisionmob, string tlssdivisionmail, string tlssdivisionfax,
        string tlssdivisionphone, string tlssdivisionaddr)
    {
        string valuere = "";


        try
        {

            Param[0] = tlssdivisionname;
            Param[1] = tlssdivisioncircle;
            Param[2] = tlssdivisionoffice;
            Param[3] = tlssdivisionmob;
            Param[4] = tlssdivisionmail;
            Param[5] = tlssdivisionfax;
            Param[6] = tlssdivisionphone;
            Param[7] = tlssdivisionaddr;
            Param[8] = user;

            PName[0] = "@TLSSDIVISION_NAME";
            PName[1] = "@CIRCLE_ID";
            PName[2] = "@TLSSDIVISION_OFFICER";
            PName[3] = "@TLSSDIVISION_MOB";
            PName[4] = "@TLSSDIVISION_EMAIL";
            PName[5] = "@TLSSDIVISION_FAX";
            PName[6] = "@TLSSDIVISION_PHNO";
            PName[7] = "@TLSSDIVISION_ADDRESS";
            PName[8] = "@TLSSDIVISION_ADDBY";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MASTER_TLSSDIV", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveDIVISION(string divisionname,  string divisioncircle,
        string divisionoffice, string divisionmob, string divisionmail, string divisionfax, string divisionphone, string divisionaddr)
    {
        string valuere = "";

        try
        {

            Param[0] = divisionname;
            Param[1] = divisioncircle;
            Param[2] = divisionoffice;
            Param[3] = divisionmob;
            Param[4] = divisionmail;
            Param[5] = divisionfax;
            Param[6] = divisionphone;
            Param[7] = divisionaddr;
            Param[8] = user;

            PName[0] = "@DIVISION_NAME";
            PName[1] = "@CIRCLE_ID";
            PName[2] = "@DIVISION_OFFICER";
            PName[3] = "@DIVISION_MOB";
            PName[4] = "@DIVISION_EMAIL";
            PName[5] = "@DIVISION_FAX";
            PName[6] = "@DIVISION_PHNO";
            PName[7] = "@DIVISION_ADDRESS";
            PName[8] = "@DIVISION_ADDBY";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MASTERDIVISION", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveZONE(string zone, string zoneescoms, string zonefirm,
        string zoneofficer, string zonemob, string zoneemail, string zonefax, string zonephone, string zoneaddress)
    {
        string valuere = "";


        try
        {

            Param[0] = zone;
            Param[1] = zoneescoms;
            Param[2] = zonefirm;
            Param[3] = zoneofficer;
            Param[4] = zonemob;
            Param[5] = zoneemail;
            Param[6] = zonefax;
            Param[7] = zonephone;
            Param[8] = zoneaddress;
            Param[9] = user;

            PName[0] = "@ZONE_NAME";
            PName[1] = "@ESCOM_ID";
            PName[2] = "@ZONE_FIRM";
            PName[3] = "@ZONE_OFFICER";
            PName[4] = "@ZONE_MOB";
            PName[5] = "@ZONE_EMAIL";
            PName[6] = "@ZONE_FAX";
            PName[7] = "@ZONE_PHONE";
            PName[8] = "@ZONE_ADDRESS";
            PName[9] = "@ZONE_ADDEDBY";

            Count = 10;

            int dt = SQLcmd.ExecNonQuery("SP_MASTERZONES", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveESCOM(string escoms, string escofficer, string escmobno,
        string escemail, string escfax, string escphno, string escadd)
    {
        string valuere = "";

        try
        {

            Param[0] = escoms;
            Param[1] = escofficer;
            Param[2] = escmobno;
            Param[3] = escemail;
            Param[4] = escfax;
            Param[5] = escphno;
            Param[6] = escadd;
            Param[7] = user;


            PName[0] = "@ESCOMS_NAMES";
            PName[1] = "@ESCOMS_OFFICER";
            PName[2] = "@ESCOMS_MOBNO";
            PName[3] = "@ESCOMS_EMAIL";
            PName[4] = "@ESCOMS_FAX";
            PName[5] = "@ESCOMS_PHNO";
            PName[6] = "@ESCOMS_ADDRESS";
            PName[7] = "@ESCOMS_ADDBY";

            Count = 8;

            int dt = SQLcmd.ExecNonQuery("SP_MASTERESCOMS_E1", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String SaveCircle(string circle, string cirofficer, string zone,
        string cirmobno, string ciremail, string cirfax, string cirphno, string ciradd)
    {
        string valuere = "";


        try
        {

            Param[0] = circle;
            Param[1] = zone;
            Param[2] = cirofficer;
            Param[3] = cirmobno;
            Param[4] = ciremail;
            Param[5] = cirfax;
            Param[6] = cirphno;
            Param[7] = ciradd;
            Param[8] = user;


            PName[0] = "@CIRCLE_NAME";
            PName[1] = "@ZONE_ID";
            PName[2] = "@CIRCLE_OFFICER";
            PName[3] = "@CIRCLE_MOBNO";
            PName[4] = "@CIRCLE_EMAIL";
            PName[5] = "@CIRCLE_FAX";
            PName[6] = "@CIRCLE_PHNO";
            PName[7] = "@CIRCLE_ADDRESS";
            PName[8] = "@CIRCLE_ADDBY";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MASTERCIRCLE_M1", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Saved Successfully";
            }
            else
            {
                valuere = "Data is not Saved";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }

    [WebMethod]
    public static List<TableData.VOLATAGE> ViewVOLATGE()
    {
        List<TableData.VOLATAGE> lst = new List<TableData.VOLATAGE>();
        TableData.VOLATAGE stn = new TableData.VOLATAGE();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_VIEW_VOLTAGE_11", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.VOLATAGE();
                    stn.VOLTAGE_ID = dr["VOLTAGE_ID"].ToString();
                    stn.VOLTAGE_NAME = dr["VOLTAGE_CLASS_NAME"].ToString();
                    stn.VOLTAGE_CODE = dr["VOLTAGE_CODE"].ToString();
                    stn.ADDBY = dr["VOLTAGE_ADDBY"].ToString();
                    stn.ADDON = dr["VOLTAGE_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }


    [WebMethod]
    public static List<TableData.CONSTITUENCY> ViewCONSTITUENCY()
    {
        List<TableData.CONSTITUENCY> lst = new List<TableData.CONSTITUENCY>();
        TableData.CONSTITUENCY stn = new TableData.CONSTITUENCY();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_CONSTI_11", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.CONSTITUENCY();
                    stn.CONSTITUENCY_ID = dr["CONSTITUENCY_ID"].ToString();
                    stn.CONSTITUENCY_NAME = dr["CONSTITUENCY_NAME"].ToString();
                    stn.DISTRICT_ID = dr["DISTRICT_ID"].ToString();
                    stn.DISTRICT_NAME = dr["DISTRICT_NAME"].ToString();
                    stn.OFFICER = dr["CONSTITUENCY_OFFICER"].ToString();
                    stn.MOBILE = dr["CONSTITUENCY_MOBNO"].ToString();
                    stn.EMAIL = dr["CONSTITUENCY_EMAIL"].ToString();
                    stn.FAX = dr["CONSTITUENCY_FAX"].ToString();
                    stn.PHONE = dr["CONSTITUENCY_PHNO"].ToString();
                    stn.ADDRESS = dr["CONSTITUENCY_ADDRESS"].ToString();
                    stn.ADDBY = dr["CONSTITUENCY_ADDBY"].ToString();
                    stn.ADDON = dr["CONSTITUENCY_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }


    [WebMethod]
    public static List<TableData.STATION> ViewSTATIONS()
    {
        List<TableData.STATION> lst = new List<TableData.STATION>();
        TableData.STATION stn = new TableData.STATION();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_STATION_VIEW", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.STATION();
                    stn.STATION_ID = dr["STATION_ID"].ToString();
                    stn.STATION_NAME = dr["STATION_NAME"].ToString();
                    stn.DIVISION_ID = dr["DIVISION_ID"].ToString();
                    stn.DIVISION_NAME = dr["DIVISION_NAME"].ToString();
                    stn.DATE_0F_COMMISSION = dr["STATION_COMMISSION_DATE"].ToString();
                    stn.VOLTAGE_CLASS = dr["VOLTAGE_CLASS_ID"].ToString();
                    stn.VOLTAGE = dr["VOLTAGE_CLASS_NAME"].ToString();
                    stn.TRANSFORMER_CAPACITY = dr["TRANSFORMER_CAPACITY_IN_MVA"].ToString();
                    stn.OFFICER = dr["STATION_OFFICER"].ToString();
                    stn.MOBILE = dr["STATION_MOBNO"].ToString();
                    stn.EMAIL = dr["STATION_EMAIL"].ToString();
                    stn.FAX = dr["STATION_FAX"].ToString();
                    stn.PHONE = dr["STATION_PHNO"].ToString();
                    stn.ADDRESS = dr["STATION_ADDRESS"].ToString();
                    stn.LATITUDE = dr["STATION_LATITUDE"].ToString();
                    stn.LONGITUDE = dr["STATION_LONGITUDE"].ToString();
                    stn.BELONGS_TO = dr["STATION_BELONGS_TO"].ToString();
                    stn.ADDBY = dr["STATION_ADDBY"].ToString();
                    stn.ADDON = dr["STATION_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }

    [WebMethod]
    public static List<TableData.TALUK> ViewTALUK()
    {
        List<TableData.TALUK> lst = new List<TableData.TALUK>();
        TableData.TALUK stn = new TableData.TALUK();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_VIEW_TALUK", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.TALUK();
                    stn.TALUK_ID = dr["TALUK_ID"].ToString();
                    stn.TALUK_NAME = dr["TALUK_NAME"].ToString();
                    stn.DISTRICT_ID = dr["DISTRICT_ID"].ToString();
                    stn.DISTRICT_NAME = dr["DISTRICT_NAME"].ToString();
                    stn.OFFICER = dr["TALUK_OFFICER"].ToString();
                    stn.MOBILE = dr["TALUK_MOBNO"].ToString();
                    stn.EMAIL = dr["TALUK_EMAIL"].ToString();
                    stn.FAX = dr["TALUK_FAX"].ToString();
                    stn.PHONE = dr["TALUK_PHNO"].ToString();
                    stn.ADDRESS = dr["TALUK_ADDRESS"].ToString();
                    stn.ADDBY = dr["TALUK_ADDBY"].ToString();
                    stn.ADDON = dr["TALUK_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }

    [WebMethod]
    public static List<TableData.DISTRICT> ViewDISTRICT()
    {
        List<TableData.DISTRICT> lst = new List<TableData.DISTRICT>();
        TableData.DISTRICT stn = new TableData.DISTRICT();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_DISTRICT_8", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.DISTRICT();
                    stn.DISTRICT_ID = dr["DISTRICT_ID"].ToString();
                    stn.DISTRICT_NAME = dr["DISTRICT_NAME"].ToString();
                    stn.ZONE_ID = dr["ZONE_ID"].ToString();
                    stn.ZONE_NAME = dr["ZONE_NAME"].ToString();
                    stn.OFFICER = dr["DISTRICT_OFFICER"].ToString();
                    stn.MOBILE = dr["DISTRICT_MOBNO"].ToString();
                    stn.EMAIL = dr["DISTRICT_EMAIL"].ToString();
                    stn.FAX = dr["DISTRICT_FAX"].ToString();
                    stn.PHONE = dr["DISTRICT_PHNO"].ToString();
                    stn.ADDRESS = dr["DISTRICT_ADDRESS"].ToString();
                    stn.ADDBY = dr["DISTRICT_ADDBY"].ToString();
                    stn.ADDON = dr["DISTRICT_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }

    [WebMethod]
    public static List<TableData.SUB_DIVISION> ViewSUBDIVISIONS()
    {
        List<TableData.SUB_DIVISION> lst = new List<TableData.SUB_DIVISION>();
        TableData.SUB_DIVISION stn = new TableData.SUB_DIVISION();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_SUBDIVISION_7", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.SUB_DIVISION();
                    stn.SUB_DIVISION_ID = dr["SUB_DIVISION_ID"].ToString();
                    stn.SUB_DIVISION_NAME = dr["SUB_DIVISION_NAME"].ToString();
                    stn.DIVISION_ID = dr["DIVISION_ID"].ToString();
                    stn.DIVISION_NAME = dr["DIVISION_NAME"].ToString();
                    stn.OFFICER = dr["SUB_DIVISION_OFFICER"].ToString();
                    stn.MOBILE = dr["SUB_DIVISION_MOBNO"].ToString();
                    stn.EMAIL = dr["SUB_DIVISION_EMAIL"].ToString();
                    stn.FAX = dr["SUB_DIVISION_FAX"].ToString();
                    stn.PHONE = dr["SUB_DIVISION_PHNO"].ToString();
                    stn.ADDRESS = dr["SUB_DIVISION_ADDRESS"].ToString();
                    stn.ADDBY = dr["SUB_DIVISION_ADDBY"].ToString();
                    stn.ADDON = dr["SUBDIVISION_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }


    [WebMethod]
    public static List<TableData.MW_DIVISION> ViewMWDIVISIONS()
    {
        List<TableData.MW_DIVISION> lst = new List<TableData.MW_DIVISION>();
        TableData.MW_DIVISION stn = new TableData.MW_DIVISION();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_MWDIVISION_6", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.MW_DIVISION();
                    stn.MW_DIVISION_ID = dr["MW_DIVISION_ID"].ToString();
                    stn.MW_DIVISION_NAME = dr["MW_DIVISION_NAME"].ToString();
                    stn.CIRCLE_ID = dr["CIRCLE_ID"].ToString();
                    stn.CIRCLE_NAME = dr["CIRCLE_NAME"].ToString();
                    stn.OFFICER = dr["MW_DIVISION_OFFICER"].ToString();
                    stn.MOBILE = dr["MW_DIVISION_MOBNO"].ToString();
                    stn.EMAIL = dr["MW_DIVISION_EMAIL"].ToString();
                    stn.FAX = dr["MW_DIVISION_FAX"].ToString();
                    stn.PHONE = dr["MW_DIVISION_PHNO"].ToString();
                    stn.ADDRESS = dr["MW_DIVISION_ADDRESS"].ToString();
                    stn.ADDBY = dr["MW_DIVISION_ADDBY"].ToString();
                    stn.ADDON = dr["MW_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }


    [WebMethod]
    public static List<TableData.TLSS_DIVISION> ViewTLSSDIVISIONS()
    {
        List<TableData.TLSS_DIVISION> lst = new List<TableData.TLSS_DIVISION>();
        TableData.TLSS_DIVISION stn = new TableData.TLSS_DIVISION();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_MTLSSDIVISION_M5", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.TLSS_DIVISION();
                    stn.TLSS_DIVISION_ID = dr["TLSS_DIVISION_ID"].ToString();
                    stn.TLSS_DIVISION_NAME = dr["TLSS_DIVISION_NAME"].ToString();
                    stn.CIRCLE_ID = dr["CIRCLE_ID"].ToString();
                    stn.CIRCLE_NAME = dr["CIRCLE_NAME"].ToString();
                    stn.OFFICER = dr["TLSS_DIVISION_OFFICER"].ToString();
                    stn.MOBILE = dr["TLSS_DIVISION_MOBNO"].ToString();
                    stn.EMAIL = dr["TLSS_DIVISION_EMAIL"].ToString();
                    stn.FAX = dr["TLSS_DIVISION_FAX"].ToString();
                    stn.PHONE = dr["TLSS_DIVISION_PHNO"].ToString();
                    stn.ADDRESS = dr["TLSS_DIVISION_ADDRESS"].ToString();
                    stn.ADDBY = dr["TLSS_DIVISION_ADDBY"].ToString();
                    stn.ADDON = dr["TLSS_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }


    [WebMethod]
    public static List<TableData.DIVISION> ViewDIVISIONS()
    {
        List<TableData.DIVISION> lst = new List<TableData.DIVISION>();
        TableData.DIVISION stn = new TableData.DIVISION();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_MDIVISION_M4", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.DIVISION();
                    stn.DIVISION_ID = dr["DIVISION_ID"].ToString();
                    stn.DIVISION_NAME = dr["DIVISION_NAME"].ToString();
                    stn.CIRCLE_ID = dr["CIRCLE_ID"].ToString();
                    stn.CIRCLE_NAME = dr["CIRCLE_NAME"].ToString();
                    stn.OFFICER = dr["DIVISION_OFFICER"].ToString();
                    stn.MOBILE = dr["DIVISION_MOBNO"].ToString();
                    stn.EMAIL = dr["DIVISION_EMAIL"].ToString();
                    stn.FAX = dr["DIVISION_FAX"].ToString();
                    stn.PHONE = dr["DIVISION_PHNO"].ToString();
                    stn.ADDRESS = dr["DIVISION_ADDRESS"].ToString();
                    stn.ADDBY = dr["DIVISION_ADDBY"].ToString();
                    stn.ADDON = dr["DIVISION_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }


    [WebMethod]
    public static List<TableData.ZONES> ViewZONES()
    {
        List<TableData.ZONES> lst = new List<TableData.ZONES>();
		TableData.ZONES stn = new TableData.ZONES();

        try
        {
            DataTable dt = SQLcmd.SelectData("SP_ZVIEW_V2", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.ZONES();
                    stn.ZONE_ID = dr["ZONE_ID"].ToString();
                    stn.ZONE_NAME = dr["ZONE_NAME"].ToString();
                    stn.ESCOM_ID = dr["ESCOM_ID"].ToString();
                    stn.ESCOM_NAME = dr["ESCOM_NAME"].ToString();
                    stn.ZONE_FIRM_NAME = dr["ZONE_FIRM_NAME"].ToString();
                    stn.OFFICER = dr["ZONE_OFFICER"].ToString();
                    stn.MOBILE = dr["ZONE_MOBNO"].ToString();
                    stn.EMAIL = dr["ZONE_EMAIL"].ToString();
                    stn.FAX = dr["ZONE_FAX"].ToString();
                    stn.PHONE = dr["ZONE_PHNO"].ToString();   
                    stn.ADDRESS = dr["ZONE_ADDRESS"].ToString(); 
                    stn.ADDBY = dr["ZONE_ADDBY"].ToString();   
                    stn.ADDON = dr["ZONE_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }

    [WebMethod]
    public static List<TableData.ESCOMS> ViewESCOM()
    {
        List<TableData.ESCOMS> lst = new List<TableData.ESCOMS>();
		TableData.ESCOMS stn = new TableData.ESCOMS();

        try
        {
            DataTable dt = SQLcmd.SelectData("SP_ESCOM_VIEW_Q1", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.ESCOMS();
                    stn.ESC_ID = dr["ESCOM_ID"].ToString();
                    stn.ESCOM_NAME = dr["ESCOM_NAME"].ToString();
                    stn.OFFICER = dr["ESCOM_OFFICER"].ToString();
                    stn.MOBILE = dr["ESCOM_MOBNO"].ToString();
                    stn.EMAIL = dr["ESCOM_EMAIL"].ToString();
                    stn.FAX = dr["ESCOM_FAX"].ToString();
                    stn.PHONE = dr["ESCOM_PHNO"].ToString();
                    stn.ADDRESS = dr["ESCOM_ADDRESS"].ToString();
                    stn.ADDBY = dr["ESCOM_ADDBY"].ToString();
                    stn.ADDON = dr["ESCOM_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }


    [WebMethod]
    public static List<TableData.CIRCLE> ViewCIRCLES()
    {
        List<TableData.CIRCLE> lst = new List<TableData.CIRCLE>();
        TableData.CIRCLE stn = new TableData.CIRCLE();
        try
        {
            DataTable dt = SQLcmd.SelectData("SP_MCIRCVIEW_Q2", Param, PName, Count = 0);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    stn = new TableData.CIRCLE();
                    stn.CIRCLE_ID = dr["CIRCLE_ID"].ToString();
                    stn.CIRCLE_NAME = dr["CIRCLE_NAME"].ToString();
                    stn.ZONE_ID = dr["ZONE_ID"].ToString();
                    stn.ZONE_NAME = dr["ZONE_NAME"].ToString();
                    stn.OFFICER = dr["CIRCLE_OFFICER"].ToString();
                    stn.MOBILE = dr["CIRCLE_MOBNO"].ToString();
                    stn.EMAIL = dr["CIRCLE_EMAIL"].ToString();
                    stn.FAX = dr["CIRCLE_FAX"].ToString();
                    stn.PHONE = dr["CIRCLE_PHNO"].ToString();
                    stn.ADDRESS = dr["CIRCLE_ADDRESS"].ToString();
                    stn.ADDBY = dr["CIRCLE_ADDBY"].ToString();
                    stn.ADDON = dr["CIRCLE_DATE"].ToString();

                    lst.Add(stn);
                }
            }
        }
        catch (Exception ex)
        {

        }
        return lst;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateVOLTAGE(string voltname,string voltcode, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = voltname;
            Param[1] = voltcode;
            //Param[2] = voltcircle;
            //Param[3] = voltdivision;
            //Param[4] = voltdistrict;
            //Param[5] = volttaluk;
            //Param[6] = voltstation;
            Param[2] = id;

            PName[0] = "@VOLTAGE_CLASS_NAME";
            PName[1] = "@VOLTAGE_CODE";
            //PName[2] = "@CIRCLE_ID";
            //PName[3] = "@DIVISION_ID";
            //PName[4] = "@DISTRICT_ID";
            //PName[5] = "@TALUK_ID";
            //PName[6] = "@STATION_ID";
            PName[2] = "@VOLTAGE_ID";


            Count = 3;

            int dt = SQLcmd.ExecNonQuery("SP_UPDATE_VOLTAGE_12", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateCONSTII(string constiname, string constidist, string constioffi,
       string constimob, string constiemail, string constifax, string constiphone, string constiadd,
       string id)
    {
        string valuere = "";
        try
        {

            Param[0] = constiname;
            Param[1] = constidist;
            Param[2] = constioffi;
            Param[3] = constimob;
            Param[4] = constiemail;
            Param[5] = constifax;
            Param[6] = constiphone;
            Param[7] = constiadd;
            Param[8] = id;

            PName[0] = "@CONSTITUENCY_NAME";
            PName[1] = "@DISTRICT_ID";
            PName[2] = "@CONSTITUENCY_OFFICER";
            PName[3] = "@CONSTITUENCY_MOBNO";
            PName[4] = "@CONSTITUENCY_EMAIL";
            PName[5] = "@CONSTITUENCY_FAX";
            PName[6] = "@CONSTITUENCY_PHNO";
            PName[7] = "@CONSTITUENCY_ADDRESS";
            PName[8] = "@CONSTITUENCY_ID";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_UPDATECONSTII_11", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateSTATIONS(string stnname, string stndivsion, string stndate, string stnvolt,
        string stncapacity, string stnoffic, string stnmob, string stnemail, string stnfax,
        string stnphone, string stnaddress, string stnalongitude, string stnlatitude, string stnbelongs, string id)
    {
        string valuere = "";
        try
        {
            DateTime commissionDate;
            if (DateTime.TryParseExact(stndate, "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out commissionDate))
            {
                stndate = commissionDate.ToString("yyyy-MM-dd"); // Format to SQL-friendly format
            }

            Param[0] = stnname;
            Param[1] = stndivsion;
            Param[2] = stndate;
            Param[3] = stnvolt;
            Param[4] = stncapacity;
            Param[5] = stnoffic;
            Param[6] = stnmob;
            Param[7] = stnemail;
            Param[8] = stnfax;
            Param[9] = stnphone;
            Param[10] = stnaddress;
            Param[11] = stnalongitude;
            Param[12] = stnlatitude;
            Param[13] = stnbelongs;
            Param[14] = id;

            PName[0] = "@STATION_NAME";
            PName[1] = "@DIVISION_ID";
            PName[2] = "@STATION_DATE_OF_COMMISSION";
            PName[3] = "@VOLTAGE_CLASS_ID";
            PName[4] = "@TRANSFORMER_CAPACITY_IN_MVA";
            PName[5] = "@STATION_OFFICER";
            PName[6] = "@STATION_MOBNO";
            PName[7] = "@STATION_EMAIL";
            PName[8] = "@STATION_FAX";
            PName[9] = "@STATION_PHNO";
            PName[10] = "@STATION_ADDRESS";
            PName[11] = "@STATION_LATITUDE";
            PName[12] = "@STATION_LONGITUDE";
            PName[13] = "@STATION_BELONGS_TO";
            PName[14] = "@STATION_ID";

            Count = 15;

            int dt = SQLcmd.ExecNonQuery("SP_UPDATE_STATION_M10", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateTALKU(string talukname, string talukdist, string talukoffi,
        string talukmob, string talukmail, string talukfax, string talukphone, string talukadd, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = talukname;
            Param[1] = talukdist;
            Param[2] = talukoffi;
            Param[3] = talukmob;
            Param[4] = talukmail;
            Param[5] = talukfax;
            Param[6] = talukphone;
            Param[7] = talukadd;
            Param[8] = id;


            PName[0] = "@TALUK_NAME";
            PName[1] = "@DISTRICT_ID";
            PName[2] = "@TALUK_OFFICER";
            PName[3] = "@TALUK_MOBNO";
            PName[4] = "@TALUK_EMAIL";
            PName[5] = "@TALUK_FAX";
            PName[6] = "@TALUK_PHNO";
            PName[7] = "@TALUK_ADDRESS";
            PName[8] = "@TALUK_ID";


            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_UPTALUK_10", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateDISTRICT(string distname, string distzone,  string distofficer, 
        string distmobile, string distemail, string distfax,string distphone, string distaddress, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = distname;
            Param[1] = distzone;
            Param[2] = distofficer;
            Param[3] = distmobile;
            Param[4] = distemail;
            Param[5] = distfax;
            Param[6] = distphone;
            Param[7] = distaddress;
            Param[8] = id;

            PName[0] = "@DISTRICT_NAME";
            PName[1] = "@ZONE_ID";
            PName[2] = "@DISTRICT_OFFICER";
            PName[3] = "@DISTRICT_MOB";
            PName[4] = "@DISTRICT_EMAIL";
            PName[5] = "@DISTRICT_FAX";
            PName[6] = "@DISTRICT_PHNO";
            PName[7] = "@DISTRICT_ADDRESS";
            PName[8] = "@DISTRICT_ID";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_UPDISTRICT_M8", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateSUBDIVISION(string subname, 
       string subdivsion, string subofficer, string submobile, string subemail, string subfax,
       string subphone, string subaddress, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = subname;
            Param[1] = subdivsion;
            Param[2] = subofficer;
            Param[3] = submobile;
            Param[4] = subemail;
            Param[5] = subfax;
            Param[6] = subphone;
            Param[7] = subaddress;
            Param[8] = id;


            PName[0] = "@SUBDIVISION_NAME";
            PName[1] = "@DIVISION_ID";
            PName[2] = "@SUBDIVISION_OFFICER";
            PName[3] = "@SUBDIVISION_MOB";
            PName[4] = "@SUBDIVISION_EMAIL";
            PName[5] = "@SUBDIVISION_FAX";
            PName[6] = "@SUBDIVISION_PHNO";
            PName[7] = "@SUBDIVISION_ADDRESS";
            PName[8] = "@SUB_DIVISION_ID";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_SUBDIVISION_M7", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateMWDIVISION(string mwdivisionname, string mwdivisioncircle,
       string mwdivisionoffice, string mwdivisionmob, string mwdivisionmail, string mwdivisionfax, string mwdivisionphone,
       string mwdivisionaddr, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = mwdivisionname;
            Param[1] = mwdivisioncircle;
            Param[2] = mwdivisionoffice;
            Param[3] = mwdivisionmob;
            Param[4] = mwdivisionmail;
            Param[5] = mwdivisionfax;
            Param[6] = mwdivisionphone;
            Param[7] = mwdivisionaddr;
            Param[8] = id;


            PName[0] = "@MWDIVISION_NAME";
            PName[1] = "@CIRCLE_ID";
            PName[2] = "@MWDIVISION_OFFICER";
            PName[3] = "@MWDIVISION_MOB";
            PName[4] = "@MWDIVISION_EMAIL";
            PName[5] = "@MWDIVISION_FAX";
            PName[6] = "@MWDIVISION_PHNO";
            PName[7] = "@MWDIVISION_ADDRESS";
            PName[8] = "@MW_DIVISION_ID";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MWDIVISION_M6", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }



    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateTLSSDIVISION(string tlssdivisionname, string tlssdivisioncircle,
       string tlssdivisionoffice, string tlssdivisionmob, string tlssdivisionmail, string tlssdivisionfax, string tlssdivisionphone,
       string tlssdivisionaddr, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = tlssdivisionname;
            Param[1] = tlssdivisioncircle;
            Param[2] = tlssdivisionoffice;
            Param[3] = tlssdivisionmob;
            Param[4] = tlssdivisionmail;
            Param[5] = tlssdivisionfax;
            Param[6] = tlssdivisionphone;
            Param[7] = tlssdivisionaddr;
            Param[8] = id;


            PName[0] = "@TLSSDIVISION_NAME";
            PName[1] = "@CIRCLE_ID";
            PName[2] = "@TLSSDIVISION_OFFICER";
            PName[3] = "@TLSSDIVISION_MOB";
            PName[4] = "@TLSSDIVISION_EMAIL";
            PName[5] = "@TLSSDIVISION_FAX";
            PName[6] = "@TLSSDIVISION_PHNO";
            PName[7] = "@TLSSDIVISION_ADDRESS";
            PName[8] = "@TLSS_DIVISION_ID";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MTLSSUPDATE_5", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }



    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateDIVISION(string divisionname, string divisioncircle,
       string divisionoffice, string divisionmob, string divisionmail, string divisionfax, string divisionphone, string divisionaddr, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = divisionname;
            Param[1] = divisioncircle;
            Param[2] = divisionoffice;
            Param[3] = divisionmob;
            Param[4] = divisionmail;
            Param[5] = divisionfax;
            Param[6] = divisionphone;
            Param[7] = divisionaddr;
            Param[8] = id;


            PName[0] = "@DIVISION_NAME";
            PName[1] = "@CIRCLE_ID";
            PName[2] = "@DIVISION_OFFICER";
            PName[3] = "@DIVISION_MOB";
            PName[4] = "@DIVISION_EMAIL";
            PName[5] = "@DIVISION_FAX";
            PName[6] = "@DIVISION_PHNO";
            PName[7] = "@DIVISION_ADDRESS";
            PName[8] = "@DIVISION_ID";

            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_DIVIUPDATE", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }



    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateZONE(string zone, string zoneescoms, string zonefirm,
        string zoneofficer, string zonemob, string zoneemail, string zonefax, string zonephone, string zoneaddress, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = zone;
            Param[1] = zoneescoms;
            Param[2] = zonefirm;
            Param[3] = zoneofficer;
            Param[4] = zonemob;
            Param[5] = zoneemail;
            Param[6] = zonefax;
            Param[7] = zonephone;
            Param[8] = zoneaddress;
            Param[9] = id;


            PName[0] = "@ZONE_NAME";
            PName[1] = "@ESCOM_ID";
            PName[2] = "@ZONE_FIRM";
            PName[3] = "@ZONE_OFFICER";
            PName[4] = "@ZONE_MOB";
            PName[5] = "@ZONE_EMAIL";
            PName[6] = "@ZONE_FAX";
            PName[7] = "@ZONE_PHONE";
            PName[8] = "@ZONE_ADDRESS";
            PName[9] = "@ZONE_ID";

            Count = 10;

            int dt = SQLcmd.ExecNonQuery("SP_ZONEUPDATE", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateESCOM(string escoms, string escofficer, string escmobno,
        string escemail, string escfax, string escphno, string escadd, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = escoms;
            Param[1] = escofficer;
            Param[2] = escmobno;
            Param[3] = escemail;
            Param[4] = escfax;
            Param[5] = escphno;
            Param[6] = escadd;
            Param[7] = id;


            PName[0] = "@ESCOMS_NAMES";
            PName[1] = "@ESCOMS_OFFICER";
            PName[2] = "@ESCOMS_MOBNO";
            PName[3] = "@ESCOMS_EMAIL";
            PName[4] = "@ESCOMS_FAX";
            PName[5] = "@ESCOMS_PHNO";
            PName[6] = "@ESCOMS_ADDRESS";
            PName[7] = "@ESCOM_ID";


            Count = 8;

            int dt = SQLcmd.ExecNonQuery("SP_UPDATEESCOM_E2", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static String UpdateCircle(string circle, string cirofficer, string zone,
        string cirmobno, string ciremail, string cirfax, string cirphno, string ciradd, string id)
    {
        string valuere = "";
        try
        {

            Param[0] = circle;
            Param[1] = zone;
            Param[2] = cirofficer;
            Param[3] = cirmobno;
            Param[4] = ciremail;
            Param[5] = cirfax;
            Param[6] = cirphno;
            Param[7] = ciradd;
            Param[8] = id;


            PName[0] = "@CIRCLE_NAME";
            PName[1] = "@ZONE_ID";
            PName[2] = "@CIRCLE_OFFICER";
            PName[3] = "@CIRCLE_MOBNO";
            PName[4] = "@CIRCLE_EMAIL";
            PName[5] = "@CIRCLE_FAX";
            PName[6] = "@CIRCLE_PHNO";
            PName[7] = "@CIRCLE_ADDRESS";
            PName[8] = "@CIRCLE_ID";


            Count = 9;

            int dt = SQLcmd.ExecNonQuery("SP_MCIRUPDATE_Q4", Param, PName, Count);
            if (dt > 0)
            {
                valuere = "Data Updated Successfully";
            }
            else
            {
                valuere = "Data is not Updated";
            }
            //return valuere;

        }
        catch (Exception ex)
        {

        }
        return valuere;
    }


    [WebMethod]
    public static string DeleteVOLTAGE(string deletVOLT)
    {

        try
        {
            Param[0] = deletVOLT;
            PName[0] = "@VOLTAGE_ID";
            int i = SQLcmd.ExecNonQuery("SP_VOLTAGEDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }

    [WebMethod]
    public static string DeleteCONSTII(string deletCONSTII)
    {

        try
        {
            Param[0] = deletCONSTII;
            PName[0] = "@CONSTITUENCY_ID";
            int i = SQLcmd.ExecNonQuery("SP_CONSTDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }

    [WebMethod]
    public static string DeleteSTATIONS(string deletSTATIONS)
    {

        try
        {
            Param[0] = deletSTATIONS;
            PName[0] = "@STATION_ID";
            int i = SQLcmd.ExecNonQuery("SP_STATIONSDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }


    [WebMethod]
    public static string DeleteTALUK(string deletTALUK)
    {

        try
        {
            Param[0] = deletTALUK;
            PName[0] = "@TALUK_ID";
            int i = SQLcmd.ExecNonQuery("SP_TALUKDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }


    [WebMethod]
    public static string DeleteDISTRICT(string deletDISTRICT)
    {

        try
        {
            Param[0] = deletDISTRICT;
            PName[0] = "@DISTRICT_ID";
            int i = SQLcmd.ExecNonQuery("SP_DISTRICTDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }



    [WebMethod]
    public static string DeleteSUBDIVISION(string deletSUBDIVISION)
    {

        try
        {
            Param[0] = deletSUBDIVISION;
            PName[0] = "@SUB_DIVISION_ID";
            int i = SQLcmd.ExecNonQuery("SP_SUBDIVDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }


    [WebMethod]
    public static string DeleteMWDIVISION(string deletMWDIVISION)
    {

        try
        {
            Param[0] = deletMWDIVISION;
            PName[0] = "@MW_DIVISION_ID";
            int i = SQLcmd.ExecNonQuery("SP_MWDIVDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }

    [WebMethod]
    public static string DeleteTLSSDIVISION(string deletTLSSDIVISION)
    {

        try
        {
            Param[0] = deletTLSSDIVISION;
            PName[0] = "@TLSS_DIVISION_ID";
            int i = SQLcmd.ExecNonQuery("SP_TLSSDIVDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }


    [WebMethod]
    public static string DeleteDIVISION(string deletMidDIVISION)
    {

        try
        {
            Param[0] = deletMidDIVISION;
            PName[0] = "@DIVISION_ID";
            int i = SQLcmd.ExecNonQuery("SP_DIVDELETE", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }

    [WebMethod]
    public static string DeleteZONE(string deletMidZONE)
    {
        try
        {
            Param[0] = deletMidZONE;
            PName[0] = "@ZONE_ID";

            int i = SQLcmd.ExecNonQuery("SP_DELETEZONE_Q2", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }
        }
        catch (Exception ex)
        {

        }
        return "";
    }

    [WebMethod]
    public static string DeleteESCOM(string deletMidESCOM)
    {
        try
        {
            Param[0] = deletMidESCOM;
            PName[0] = "@ESCOM_ID";

            int i = SQLcmd.ExecNonQuery("SP_DELETEESCOM_Q5", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }
        }
        catch (Exception ex)
        {

        }
        return "";
    }

    [WebMethod]
    public static string DeleteData(string deletMid)
    {

        try
        {
            Param[0] = deletMid;
            PName[0] = "@CIRCLE_ID";
            int i = SQLcmd.ExecNonQuery("SP_CDELETE_Q5", Param, PName, Count = 1);
            if (i > 0)
            {
                return "delete";
            }
            else
            {

            }

        }
        catch (Exception ex)
        {

        }
        return "";
    }







}