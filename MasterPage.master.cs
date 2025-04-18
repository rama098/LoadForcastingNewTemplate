using SqlCmdS;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

public partial class MasterPage : System.Web.UI.MasterPage
{
    String[] Param = new String[100];
    String[] PName = new String[100];
    int Count = 0;
    SqlCmd sqlcmd = new SqlCmd();
    alertmsg msg = new alertmsg();

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (string.IsNullOrEmpty(HttpContext.Current.Session["USER_ID"] as string))
            {
                Response.Redirect("Login.aspx");
            }


            string newSession = HttpContext.Current.Session["SessionId"].ToString();
            int userId = Convert.ToInt32(HttpContext.Current.Session["UserId"]);
            if (SessionManager.IsSessionValid(userId, newSession))
            {

            }
            else
            {
                Page page = HttpContext.Current.Handler as Page;
                string script2 = "swal({title: 'Warning', text: 'Logging out because another session with the same name is logged in', icon: 'warning'}).then(() => { window.location.href = 'Login.aspx'; });";
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), "showAlert", script2, true);
            }
            if (!IsPostBack)
            {
                //ProfileImageId.Src = HttpContext.Current.Session["PROFILE_FULL_PATH"].ToString();
                loginUserName.InnerText = HttpContext.Current.Session["USERNAME"].ToString();
                ProfileDesignation.InnerHtml = HttpContext.Current.Session["DESIGNATION"].ToString();
                MenuBind();

            }
        }
        catch (Exception ex)
        {

        }
    }

    public void MenuBind()
    {
        String ProfileImagePathWithName = HttpContext.Current.Session["PROFILE_FULL_PATH"].ToString();
        //String ProfileImageName = "user-13.jpg";
        String USERNAME = HttpContext.Current.Session["USERNAME"].ToString();
        String DESIGNATION = HttpContext.Current.Session["DESIGNATION"].ToString();

        try
        {
            // Create a StringBuilder for efficiency
            StringBuilder sidebarHtml = new StringBuilder();

            // Add menu profile section
            sidebarHtml.Append($@"
    <div class='app-sidebar-content ps ps--active-y' data-scrollbar='true' data-height='100%' style='height: 100%;'>
        <div class='menu'>
            <div class='menu-profile'>
                <a href='javascript:;' class='menu-profile-link' data-toggle='app-sidebar-profile' data-target='#appSidebarProfileMenu'>
                    <div class='menu-profile-cover with-shadow'></div>
                    <div class='menu-profile-image'>
                        <img src='../{ProfileImagePathWithName}' alt=''>
                    </div>
                    <div class='menu-profile-info'>
                        <div class='d-flex align-items-center'>
                            <div class='flex-grow-1'>{USERNAME}</div>
                            <div class='menu-caret ms-auto'></div>
                        </div>
                        <small>{DESIGNATION}</small>
                    </div>
                </a>
            </div>
			<div id='appSidebarProfileMenu' class='collapse'>
                <div class='menu-item pt-5px'>
                    <a href='javascript:;' class='menu-link'>
                        <div class='menu-icon'><i class='fa fa-cog'></i></div>
                        <div class='menu-text'>Edit Profile</div>
                    </a>
                </div>
                <div class='menu-item'>
                    <a href='https://ticketing.kasamast.in' class='menu-link'  target=""_blank"">
                        <div class='menu-icon'><i class='fa fa-pencil-alt'></i></div>
                        <div class='menu-text'>Ticketing Tool</div>
                    </a>
                </div>
                <div class='menu-item pb-5px'>
                    <a href='javascript:;' class='menu-link'>
                        <div class='menu-icon'><i class='fa fa-question-circle'></i></div>
                        <div class='menu-text'>Helps</div>
                    </a>
                </div>
                <div class='menu-divider m-0'></div>
            </div>
	");

            // Add Navigation section
            sidebarHtml.Append(@"
            <div class='menu-header'>Navigation</div>
	");
            // Pass Role ID 
            Param[0] = "1019";
            PName[0] = "@RID";
            DataTable dtRole = sqlcmd.SelectData("sp_featchRolebyRoleID", Param, PName, Count = 1);

            Param[0] = "fullAccess";
            PName[0] = "@MID";
            DataTable dtMenuOrder = sqlcmd.SelectData("sp_featchMenubyRole", Param, PName, Count = 1);
            DataTable DtFinalMenusList = new DataTable();
            int TableIdsSlno = 1;
            int SubMenuOrder = 1;
            DtFinalMenusList.Columns.Add("Slno", typeof(int));
            DtFinalMenusList.Columns.Add("MenuID", typeof(String));
            DtFinalMenusList.Columns.Add("SubMenuId", typeof(String));
            DtFinalMenusList.Columns.Add("NestedSubMenuId", typeof(String));
            DtFinalMenusList.Columns.Add("SubMenuOrder", typeof(String));
            DtFinalMenusList.Columns.Add("MenuOrder", typeof(int));

            //string input = "{1094[1056:1,3],[1057:1],[1058:3]},{1096[1056]},{1096[1056:2,3]},{1097}";
            //string input = "{1096[1:1,2,3],[10:],[11:1,2,3]},{1097}";
            string input = dtRole.Rows[0]["ASSIGNED_MENU_SUBMENU"].ToString();
            //string input = "{1096},{1097[11:1,3]}";
            if (input == "fullAccess")
            {
                DtFinalMenusList.Rows.Add(TableIdsSlno, "fullAccess", "fullAccess", "fullAccess", "1", "1");
            }
            else
            {
                // Split by outermost '{}' brackets
                string[] outerSegments = input.Split(new[] { "},{" }, StringSplitOptions.None);

                foreach (var segment in outerSegments)
                {
                    // Remove leading '{' and trailing '}'
                    string trimmedSegment = segment.Trim('{', '}');

                    // Get the main ID and the rest inside brackets
                    string[] mainParts = trimmedSegment.Split(new[] { '[' }, 2);
                    string MenuId = mainParts[0]; // E.g., "1094"
                    Console.WriteLine($"Main ID: {MenuId}");
                    int selectedMOrder = dtMenuOrder.AsEnumerable().Where(row => row.Field<int>("MID") == Convert.ToInt32(MenuId)) // Filter by MID
                                        .Select(row => row.Field<int>("MORDER"))  // Select MORDER as integer
                                        .FirstOrDefault();
                    if (mainParts.Length > 1)
                    {
                        // Process the inside of brackets
                        string insideBrackets = mainParts[1]; // E.g., "1056:1,3],[1057:1],[1058:3]"
                        string[] subSegments = insideBrackets.Split(new[] { "],[" }, StringSplitOptions.None);
                        SubMenuOrder = 1;
                        foreach (var subSegment in subSegments)
                        {
                            // Remove trailing ']'
                            string trimmedSubSegment = subSegment.Trim('[', ']');

                            // Split by ':' to separate key and values
                            string[] SubMenuSegment = trimmedSubSegment.Split(':');
                            string SubMenuIds = SubMenuSegment[0]; // E.g., "1056"
                            Console.WriteLine($" SubMenuIds: {SubMenuIds}");
                            string nestedSubMenuIds = "";
                            if (SubMenuSegment.Length > 1 && SubMenuSegment[1] != "")
                            {
                                nestedSubMenuIds = "";
                                // Get the values (split by ',')
                                nestedSubMenuIds = SubMenuSegment[1];
                                //string[] nestedSubMenuIds = SubMenuSegment[1].Split(',');
                                Console.WriteLine($" nestedSubMenuIds: {string.Join(", ", nestedSubMenuIds)}");
                                DtFinalMenusList.Rows.Add(TableIdsSlno, MenuId, SubMenuIds, nestedSubMenuIds, SubMenuOrder, selectedMOrder);
                                SubMenuOrder++;
                            }
                            else
                            {
                                DtFinalMenusList.Rows.Add(TableIdsSlno, MenuId, SubMenuIds, "NA", SubMenuOrder, selectedMOrder);
                                SubMenuOrder++;
                            }

                        }
                        TableIdsSlno++;
                    }
                    else
                    {
                        DtFinalMenusList.Rows.Add(TableIdsSlno, MenuId, "NA", "NA", "1", selectedMOrder);
                    }
                }
            }
            // Sort rows in descending order by "MenuOrder"
            //DtFinalMenusList = DtFinalMenusList.AsEnumerable()
            //	.OrderBy(row => row.Field<int>("MenuOrder")).CopyToDataTable();
            // Clear the original rows and import sorted rows back into the same DataTable
            //DtFinalMenusList = sortedRows.CopyToDataTable();
            if (DtFinalMenusList.Rows.Count > 0)
            {
                var MenuRepeterCheck = "";
                for (int i = 0; i < DtFinalMenusList.Rows.Count; i++)
                {
                    string MenuID = DtFinalMenusList.Rows[i]["MenuID"].ToString().Trim();
                    Param[0] = MenuID;
                    PName[0] = "@MID";
                    DataTable dtMenu = sqlcmd.SelectData("sp_featchMenubyRole", Param, PName, Count = 1);
                    if (dtMenu.Rows.Count > 0)
                    {
                        for (int j = 0; j < dtMenu.Rows.Count; j++)
                        {
                            string MID = dtMenu.Rows[j]["MID"].ToString();
                            string MURL = dtMenu.Rows[j]["MURL"].ToString();
                            string MNAME = dtMenu.Rows[j]["MNAME"].ToString();
                            string MVALUE = dtMenu.Rows[j]["MVALUE"].ToString();
                            string MenuType = dtMenu.Rows[j]["MTYPE"].ToString().Trim();
                            string MCLASS = dtMenu.Rows[j]["MCLASS"].ToString();
                            if (MenuRepeterCheck != MID)
                            {
                                if (MenuType == "Direct Menu")
                                {
                                    if (MNAME.StartsWith("Raised Ticket") || MNAME.StartsWith("User Manual"))
                                    {
                                        sidebarHtml.Append($@"
					<div class='menu-item'>
					  <a href='{MURL}' class='menu-link' previewlistener='true' target=""_blank"">
						<div class='menu-icon'>
						 <i class='{MCLASS}'></i> 
					    </div>
						<div class='menu-text' id='{MVALUE}' runat='server'>{MNAME}</div>
					 </a>
					</div>");
                                    }
                                    else
                                    {
                                        sidebarHtml.Append($@"
					<div class='menu-item'>
					  <a href='{MURL}' class='menu-link' previewlistener='true'>
						<div class='menu-icon'>
						 <i class='{MCLASS}'></i> 
					    </div>
						<div class='menu-text' id='{MVALUE}' runat='server'>{MNAME}</div>
					 </a>
					</div>");
                                    }

                                }
                                else
                                {
                                    sidebarHtml.Append($@"
					<div class='menu-item has-sub closed'>
					  <a href='{MURL}' class='menu-link'>
						<div class='menu-icon'>
						 <i class='{MCLASS}'></i> 
					    </div>
						<div class='menu-text' id='{MVALUE}' runat='server'>{MNAME}</div>
						<div class='menu-caret'></div>
					 </a>
					<div class='menu-submenu' style='box-sizing: border-box; display: none;'>
					");
                                }
                            }

                            MenuRepeterCheck = MID;
                            string DtFinalMenusListSubMenuName = DtFinalMenusList.Rows[i]["SubMenuId"].ToString();
                            string dtMenuListSubMenuName = dtMenu.Rows[j]["SMID"].ToString();
                            if (DtFinalMenusListSubMenuName != "NA")
                            {

                                Param[0] = (DtFinalMenusListSubMenuName == "fullAccess" ? dtMenuListSubMenuName : DtFinalMenusListSubMenuName);
                                PName[0] = "@SMID";
                                DataTable dtSubMenu = sqlcmd.SelectData("sp_featchSubMenubyMenu", Param, PName, Count = 1);
                                if (dtSubMenu.Rows.Count > 0)
                                {
                                    for (int k = 0; k < dtSubMenu.Rows.Count; k++)
                                    {
                                        string SMURL = dtSubMenu.Rows[k]["SMURL"].ToString();
                                        string SMNAME = dtSubMenu.Rows[k]["SMNAME"].ToString();
                                        string SMVALUE = dtSubMenu.Rows[k]["SMVALUE"].ToString();
                                        string SubMenuType = dtSubMenu.Rows[k]["SMTYPE"].ToString().Trim();
                                        //string SMCLASS = dtSubMenu.Rows[k]["SMCLASS"].ToString();

                                        if (SubMenuType == "Direct SubMenu")
                                        {
                                            sidebarHtml.Append($@"
							<div class='menu-item'>
							  <a href='{SMURL}' class='menu-link'>
                               <div class='menu-text' id='{SMVALUE}' runat='server'>{SMNAME}</div>
							  </a>
							</div>
					        ");

                                        }
                                        else
                                        {
                                            sidebarHtml.Append($@"
						 <div class='menu-item has-sub closed'>
								<a href='javascript:;' class='menu-link'>
								<div class='menu-text' id='{SMVALUE}' runat='server'>{SMNAME}</div>
								<div class='menu-caret'></div>
								</a>
								<div class='menu-submenu'>
					        ");
                                        }
                                        string DtFinalMenusListNestedSubMenuName = DtFinalMenusList.Rows[i]["NestedSubMenuId"].ToString();
                                        string dtSubMenuListNestedSubMenuName = dtSubMenu.Rows[k]["NSMID"].ToString();
                                        if (DtFinalMenusListNestedSubMenuName != "NA")
                                        {
                                            Param[0] = (DtFinalMenusListSubMenuName == "fullAccess" ? dtSubMenuListNestedSubMenuName : DtFinalMenusListNestedSubMenuName);
                                            PName[0] = "@NSMID";
                                            DataTable dtNestedSubMenu = sqlcmd.SelectData("sp_featchNestedSubMenubySubMenu", Param, PName, Count = 1);
                                            if (dtNestedSubMenu.Rows.Count > 0)
                                            {
                                                for (int v = 0; v < dtNestedSubMenu.Rows.Count; v++)
                                                {
                                                    string NSMURL = dtNestedSubMenu.Rows[v]["NSMURL"].ToString();
                                                    string NSMNAME = dtNestedSubMenu.Rows[v]["NSMNAME"].ToString();
                                                    string NSMVALUE = dtNestedSubMenu.Rows[v]["NSMVALUE"].ToString();
                                                    //string NSubMenuType = dtNestedSubMenu.Rows[0]["SMTYPE"].ToString().Trim();
                                                    sidebarHtml.Append($@"
									<div class='menu-item'>
										<a href='{NSMURL}' class='menu-link'>
										<div class='menu-text' id='{NSMVALUE}' runat='server'>{NSMNAME}</div>
										</a>
									</div>
					               ");
                                                }
                                                sidebarHtml.Append($@"
						
											</div>
										 </div>
										");
                                            }

                                        }

                                    }
                                    sidebarHtml.Append($@"
						
								</div>
								 </div>
								");
                                }

                            }
                        }

                    }
                }

                sidebarHtml.Append($@"
						
						 </div>
						 </div>
						");
            }
            sidebarHtml.Append($@"
						 </div>
						 </div>
						");
            // Set the constructed HTML to the server-side sidebar control
            sidebar.InnerHtml = sidebarHtml.ToString();

        }
        catch (Exception EX)
        {

        }
    }
}
