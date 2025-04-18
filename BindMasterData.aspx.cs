using SqlCmdS;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;

public partial class BindMasterData : System.Web.UI.Page
{
    static SqlCmd SQLcmd = new SqlCmd();
    static string[] Param = new string[50];
    static string[] PName = new string[50];
    static int Count = 0;
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    [WebMethod]
    public static List<TableData.BindZone> BindZone(string Escom)
    {
        try
        {
            Param[0] = Escom;
            PName[0] = "@ESCOM_ID";
            var dataTable = SQLcmd.SelectData("SP_BIND_ZONE_Q1", Param, PName, Count = 1);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindZone()
                {
                    id = x.Field<string>("ZONE_ID"),
                    name = x.Field<string>("ZONE_NAME")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static List<TableData.Bind_IF_POINT_ENTITY> Bind_ENTITY(string zone, string circle, string division, string consumer)
    {
        try
        {
            Param[0] = zone;
            PName[0] = "@ZONEID";
            Param[1] = circle;
            PName[1] = "@CIRCLEID";
            Param[2] = division;
            PName[2] = "@DIVID";
            Param[3] = consumer;
            PName[3] = "@CONSUMERID";

            var dataTable = SQLcmd.SelectData("SP_MSTMAINMTR_Q16", Param, PName, Count = 4);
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
    public static List<TableData.BindUnitType_Drop> BindUnitType()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_UNITTYPE_Q1", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindUnitType_Drop
                {
                    id = x.Field<int>("id"),
                    name = x.Field<string>("UNITTYPE")

                }).ToList();
            }
        }
        catch (Exception ex) { }

        return null;
    }
    [WebMethod]
    public static List<TableData.BindStnDrop> BindStationDrop(string GenName, string GenType)
    {
        try
        {
            Param[0] = GenName;
            Param[1] = GenType;

            PName[0] = "@MGID";
            PName[1] = "@GID";
            var dataTable = SQLcmd.SelectData("SP_BIND_STATION_Q1", Param, PName, Count = 2);
            if (dataTable != null && dataTable.Rows.Count > 0)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindStnDrop
                {
                    id = x.Field<int>("GSTN_ID"),
                    name = x.Field<string>("GSTN_NAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }

    [WebMethod]
    public static List<TableData.BindGType> BindGenType()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_GTYPE", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindGType
                {
                    id = x.Field<int>("GID"),
                    name = x.Field<string>("GNAME")
                }).ToList();
            }

        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindGenames> BindGNames()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_GNAMES", Param, PName, Count = 0);
            if (dataTable != null && dataTable.Rows.Count > 0)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindGenames
                {
                    id = x.Field<int>("MGID"),
                    name = x.Field<string>("MGNAME")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindStation> BindStation(string division)
    {
        try
        {
            Param[0] = division;
            PName[0] = "@DIVISION_ID";
            var dataTable = SQLcmd.SelectData("SP_BIND_STATION_Q2", Param, PName, Count = 1);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindStation()
                {
                    id = x.Field<string>("STATION_ID"),
                    name = x.Field<string>("STATION_NAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindDivision> BindDivision(string circle)
    {
        try
        {
            Param[0] = circle;
            PName[0] = "@CIRCLE_ID";
            var dataTable = SQLcmd.SelectData("SP_BIND_DIVISION_Q1", Param, PName, Count = 1);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindDivision()
                {
                    id = x.Field<string>("DIVISION_ID"),
                    name = x.Field<string>("DIVISION_NAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindCircle> BindCircle(string zone)
    {
        try
        {
            Param[0] = zone;
            PName[0] = "@ZONE_ID";
            var dataTable = SQLcmd.SelectData("SP_BIND_CIRCLE_Q1", Param, PName, Count = 1);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindCircle()
                {
                    id = x.Field<string>("CIRCLE_ID"),
                    name = x.Field<string>("CIRCLE_NAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }

    [WebMethod]
    public static List<TableData.BindZone> BindZoneGen()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_ZONE_Q3", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindZone()
                {
                    id = x.Field<string>("ZONE_ID"),
                    name = x.Field<string>("ZONE_NAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }

    [WebMethod]
    public static List<TableData.BindVoltage> BindVoltage()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_VOLTAGE_Q1", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindVoltage
                {
                    id = x.Field<string>("VOLTAGE_ID"),
                    name = x.Field<string>("VOLTAGE_CLASS_NAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }

    [WebMethod]
    public static List<TableData.BindConsumer> BindConsumer()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("[SP_BIND_CONSUMER_Q1]", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindConsumer()
                {
                    id = x.Field<int>("CONSUMERID"),
                    name = x.Field<string>("CONSUMERNAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindEHTTypeDrop> BindEHTTypeDrop()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_EHTTYPES", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindEHTTypeDrop()
                {
                    id = x.Field<int>("ID"),
                    name = x.Field<string>("TYPE")
                }).ToList();
            }
        }
        catch (Exception ex) { }

        return null;
    }
    [WebMethod]
    public static List<TableData.BindEscom> BindEscom()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_ESCOM_Q1", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindEscom
                {
                    id = x.Field<string>("ESCOM_ID"),
                    name = x.Field<string>("ESCOM_NAME")
                }).ToList();
            }
        }
        catch (Exception ex) { }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindCtRatio> BindCtRatio()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_CT_RATIO_Q1", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindCtRatio()
                {
                    id = x.Field<int>("CTID"),
                    name = x.Field<string>("CTRATIO_NAME")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindPtRation> BindPtRation()
    {
        try
        {
            var dataTable = SQLcmd.SelectData("SP_BIND_PT_RATION_Q1", Param, PName, Count = 0);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindPtRation()
                {
                    id = x.Field<int>("PTID"),
                    name = x.Field<string>("PTRATIO_NAME")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindUnits> BindUnits(string genName, string genType, string stn, string unitType)
    {
        try
        {
            Param[0] = genName;
            Param[1] = genType;
            Param[2] = stn;
            Param[3] = unitType;

            PName[0] = "@MGID";
            PName[1] = "@GID";
            PName[2] = "@GSTN_ID";
            PName[3] = "@TYPES";
            var dataTable = SQLcmd.SelectData("SP_BIND_UNITS_Q1", Param, PName, Count = 4);
            if (dataTable.Rows.Count > 0 && dataTable != null)
            {
                return dataTable.AsEnumerable().Select(x => new TableData.BindUnits()
                {
                    id = x.Field<int>("UID"),
                    name = x.Field<string>("UNITS"),
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
    [WebMethod]
    public static List<TableData.BindMeterMake> BindMeterMake()
    {
        try
        {
            var dataData = SQLcmd.SelectData("SP_BIND_METER_MAKE", Param, PName, Count = 0);
            if (dataData.Rows.Count > 0 && dataData != null)
            {
                return dataData.AsEnumerable().Select(x => new TableData.BindMeterMake()
                {
                    id = x.Field<int>("METER_MAKE_ID"),
                    name = x.Field<string>("METERMAKE")
                }).ToList();
            }
        }
        catch (Exception ex)
        {

        }
        return null;
    }
}