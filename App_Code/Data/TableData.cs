using Microsoft.SqlServer.Server;
using System;
using System.Activities.Expressions;
using System.Activities.Statements;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Runtime.InteropServices;
using System.ServiceModel;
using System.ServiceModel.Activities;
using System.Web;
using static TableData;

/// <summary>
/// Summary description for TableData
/// </summary>
public class TableData
{
    public TableData()
    {
        //
        // TODO: Add constructor logic here
        //
    }

    public class Gtype
    {
        public int id { get; set; }
        public string name { get; set; }
        public string addby { get; set; }
        public string addon { get; set; }
    }

    public class Consumer
    {
        public int id { get; set; }
        public string name { get; set; }
        public string gtype { get; set; }
        public string addedBy { get; set; }
        public string addedOn { get; set; }
    }
    public class Gname
    {
        public int id { get; set; }
        public string name { get; set; }
        public string addby { get; set; }
        public string addon { get; set; }
    }
    public class BindGenames
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindGType
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindGenStation
    {
        public int GSTN_ID { get; set; }
        public string GSTN_NAME { get; set; }
        public string GNAME { get; set; }
        public int GID { get; set; }
        public string MGNAME { get; set; }
        public int MGID { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }

    }
    public class BindUnitType
    {
        public int id { get; set; }
        public string UnitType { get; set; }
        public string addby { get; set; }
        public string addon { get; set; }
    }
    public class BindUnitType_Drop
    {
        public int id { get; set; }

        public string name { get; set; }
    }
    public class BindVoltage
    {
        public string id { get; set; }
        public string name { get; set; }
    }
    public class BindStnDrop
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindEHTType
    {
        public int id { get; set; }
        public string Type { get; set; }
        public string addBy { get; set; }
        public string addOn { get; set; }
    }
    public class BindUnitTypeData
    {
        public int UID { get; set; }
        public int GID { get; set; }
        public int MGID { get; set; }
        public int GSTN_ID { get; set; }
        public string UNITS { get; set; }
        public int TYPES { get; set; }
        public string UnitType { get; set; }
        public int KPCLGENID { get; set; }
        public string KPCLENTITY_ID { get; set; }
        public string VOLTID { get; set; }
        public string VoltageClass { get; set; }

        public string ADDBY { get; set; }
        public string ADDON { get; set; }
        public string UnitCheck { get; set; }
    }

    public class BindEscom
    {
        public string id { get; set; }
        public string name { get; set; }
    }
    public class BindZone
    {
        public string id { get; set; }
        public string name { get; set; }
    }
    public class BindCircle
    {
        public string id { get; set; }
        public string name { get; set; }
    }
    public class BindDivision
    {
        public string id { get; set; }
        public string name { get; set; }
    }
    public class BindStation
    {
        public string id { get; set; }
        public string name { get; set; }
    }
    public class BindConsumer
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindEHTTypeDrop
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindStationDetails
    {
        public string VOLTAGE_CLASS_NAME { get; set; }
        public string STATION_DATE_OF_COMMISSION { get; set; }
        public string TRANSFORMER_CAPACITY_IN_MVA { get; set; }

    }
    public class BindEntity
    {
        public int IFID { get; set; }
        public string COMPID { get; set; }
        public string ESCOM_NAME { get; set; }
        public string ZONEID { get; set; }
        public string ZONE_NAME { get; set; }
        public string DISTID { get; set; }
        public string DISTRICT_NAME { get; set; }
        public string CIRCLEID { get; set; }
        public string CIRCLE_NAME { get; set; }
        public string DIVID { get; set; }
        public string DIVISION_NAME { get; set; }
        public string SUBSTNID { get; set; }
        public string STATION_NAME { get; set; }
        public string VOLTID { get; set; }
        public string VOLTAGE_CLASS_NAME { get; set; }
        public string IFPOINTNAME { get; set; }
        public string doc { get; set; }
        public int CONSUMERID { get; set; }
        public string CONSUMERNAME { get; set; }
        public int TYPE_EHT_ID { get; set; }
        public string TYPE { get; set; }
        public int GEN_ID { get; set; }
        public string GNAME { get; set; }
        public string PPAWBOA { get; set; }
        public string PPAESCOM { get; set; }
        public string LAT { get; set; }
        public string LONG { get; set; }
        public float CAPACITY { get; set; }
        public string REMARKS { get; set; }
        public string ADDRES { get; set; }
        public long CONTACT { get; set; }
        public string EMAILID { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }
    public class ESCOMS
    {
        public string ESC_ID { get; set; }
        public string ESCOM_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string PHONE { get; set; }
        public string FAX { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }

    }

    public class ZONES
    {
        public string ZONE_ID { get; set; }
        public string ZONE_NAME { get; set; }
        public string ESCOM_ID { get; set; }
        public string ESCOM_NAME { get; set; }
        public string ZONE_FIRM_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class CIRCLE
    {
        public string CIRCLE_ID { get; set; }
        public string CIRCLE_NAME { get; set; }
        public string ZONE_ID { get; set; }
        public string ZONE_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }


    public class DIVISION
    {
        public string DIVISION_ID { get; set; }
        public string DIVISION_NAME { get; set; }
        public string CIRCLE_ID { get; set; }
        public string CIRCLE_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class TLSS_DIVISION
    {
        public string TLSS_DIVISION_ID { get; set; }
        public string TLSS_DIVISION_NAME { get; set; }
        public string CIRCLE_ID { get; set; }
        public string CIRCLE_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }
    public class MW_DIVISION
    {
        public string MW_DIVISION_ID { get; set; }
        public string MW_DIVISION_NAME { get; set; }
        public string CIRCLE_ID { get; set; }
        public string CIRCLE_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class SUB_DIVISION
    {
        public string SUB_DIVISION_ID { get; set; }
        public string SUB_DIVISION_NAME { get; set; }
        public string DIVISION_ID { get; set; }
        public string DIVISION_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class DISTRICT
    {
        public string DISTRICT_ID { get; set; }
        public string DISTRICT_NAME { get; set; }
        public string ZONE_ID { get; set; }
        public string ZONE_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class TALUK
    {
        public string TALUK_ID { get; set; }
        public string TALUK_NAME { get; set; }
        public string DISTRICT_ID { get; set; }
        public string DISTRICT_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class STATION
    {
        public string STATION_ID { get; set; }
        public string STATION_NAME { get; set; }
        public string DIVISION_ID { get; set; }
        public string DIVISION_NAME { get; set; }
        public string DATE_0F_COMMISSION { get; set; }
        public string VOLTAGE_CLASS { get; set; }
        public string VOLTAGE { get; set; }
        public string TRANSFORMER_CAPACITY { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string LATITUDE { get; set; }
        public string LONGITUDE { get; set; }
        public string BELONGS_TO { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class CONSTITUENCY
    {
        public string CONSTITUENCY_ID { get; set; }
        public string CONSTITUENCY_NAME { get; set; }
        public string DISTRICT_ID { get; set; }
        public string DISTRICT_NAME { get; set; }
        public string OFFICER { get; set; }
        public string MOBILE { get; set; }
        public string EMAIL { get; set; }
        public string FAX { get; set; }
        public string PHONE { get; set; }
        public string ADDRESS { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class VOLATAGE
    {
        public string VOLTAGE_ID { get; set; }
        public string VOLTAGE_NAME { get; set; }
        public string VOLTAGE_CODE { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }

    }

    public static DataTable ConvertDataTable(List<Dictionary<string, string>> fields)
    {
        DataTable dtFields = new DataTable();

        try
        {

            foreach (var row in fields)
            {
                foreach (var key in row.Keys)
                {
                    if (!dtFields.Columns.Contains(key))
                    {
                        dtFields.Columns.Add(key);
                    }
                }
            }
            int c = 0;
            dtFields.Rows.Add();
            foreach (var row in fields)
            {
                foreach (var key in row.Keys)
                {
                    dtFields.Rows[0][c] = row[key];
                    c++;
                }
            }
        }
        catch (Exception ex)
        {

        }
        return dtFields;
    }


    //new
    public class BindUnits
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindCtRatio
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindPtRation
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindMeterMake
    {
        public int id { get; set; }
        public string name { get; set; }
    }

    public class BindGenerator_Details
    {
        public int ID { get; set; }
        public string MGNAME { get; set; }
        public int MGID { get; set; }
        public string GNAME { get; set; }
        public int GID { get; set; }
        public string GSTN_NAME { get; set; }
        public int GSTN_ID { get; set; }
        public string UNITTYPE { get; set; }
        public int TYPES { get; set; }
        public string UNITS { get; set; }
        public int UNIT_ID { get; set; }
        public string Main_Meter { get; set; }
        public string MainType { get; set; }
        public int meterId { get; set; }
        public string MAIN_METER_TYPE { get; set; }
        public string CTRATIO_NAME { get; set; }
        public int CTID { get; set; }
        public string PTRATIO_NAME { get; set; }
        public int PTID { get; set; }
        public float MF { get; set; }
        public string VOLTAGE_CLASS_NAME { get; set; }
        public string Voltage_Class { get; set; }
        public float CAPICITY { get; set; }
        public string ABT { get; set; }
        public string DATEOFCOMM { get; set; }
        public string addby { get; set; }
        public string addon { get; set; }
       public string FWD {  get; set; }
    }
    public class BindGenISTLine
    {
        public int SLNO { get; set; }
        public string MGNAME { get; set; }
        public int Genid { get; set; }
        public string ZONE_NAME { get; set; }
        public string Zone { get; set; }
        public string CIRCLE_NAME { get; set; }
        public string Circle { get; set; }
        public string DIVISION_NAME { get; set; }
        public string Division { get; set; }
        public string STATION_NAME { get; set; }
        public string Station { get; set; }
        public string LineName { get; set; }
        public string LineCode { get; set; }
        public string DateOfCom { get; set; }
        public string MeterType { get; set; }
        public string MTRSLNO { get; set; }
        public string MTRMF { get; set; }
        public string MTR_TYPE { get; set; }
        public string MTR_MAKE { get; set; }
        public int MTR_MAKE_ID { get; set; }
        public string CTRATIO_NAME { get; set; }
        public int CTID { get; set; }
        public string PTRATIO_NAME { get; set; }
        public int PTID { get; set; }
        public string VOLTAGE_CLASS_NAME { get; set; }
        public string Voltage { get; set; }
        public string addby { get; set; }
        public string  addon { get; set; }
    }
    public class BindEntitydrop
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class BindMainmeter
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    //dharshan bro

    public class Bind_Sub_Division
    {
        public string id { get; set; }
        public string name { get; set; }
    }
    public class Bind_IF_POINT_ENTITY
    {
        public int id { get; set; }
        public string name { get; set; }
    }
    public class Bind_CT_Ratio
    {
        public int ID { get; set; }
        public string NAME { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }

    public class Bind_PT_Ratio
    {
        public int ID { get; set; }
        public string NAME { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }
    public class Bind_Type_of_meter_make
    {
        public int ID { get; set; }
        public string NAME { get; set; }
        public string ADDBY { get; set; }
        public string ADDON { get; set; }
    }
    public class Bind_Meter_Details
    {
        public int ID { get; set; }
        public string ESCOM_NAME { get; set; }
        public string ESCOM_ID { get; set;}
        public string ZONE_NAME { get; set; }
        public string ZONEID { get; set; }
        public string STATION_NAME { get; set; }
        public string SUBSTN_CODE { get; set; }
        public string consumer_id {  get; set; }
        public string CONSUMER { get; set; }
        public string CTRATIO_NAME { get; set; }
        public int CTID { get; set; }
        public string PTRATIO_NAME { get; set; }
        public int PTID { get; set; }
        public string IFPOINTNAME { get; set; }
        public int IFPOINTID { get; set; }
        public string RRNO { get; set; }
        public string MTRSRLNO { get; set; }
        public float MF { get; set; }
        public string METER_MAKE { get; set; }
        public int METER_MAKE_ID { get; set; }
        public string MMCH { get; set; }
        public string FWD { get; set; }
        public string DATEOFCOMM { get; set; }
        public string REMARKS { get; set; }
        public string ADDON { get; set; }
        public string ADDBY { get; set; }
       
    }


    /////
    ///
    public class BindBlock
    {
        public string id { get; set; }
        public string name { get; set; }
    }
}