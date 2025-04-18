using SqlCmdS;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls.WebParts;

public static class SessionManager
{
    private static SqlCmd SqlCmd = new SqlCmd();
    private static string[] Param = new string[30];
    private static string[] PName = new string[30];

    public static string CreateSession(int userId)
    {
        string sessionId = Guid.NewGuid().ToString();
        try
        {
            DateTime createdAt = DateTime.UtcNow;
            Param[0] = userId.ToString(); PName[0] = "@UserId";
            Param[1] = sessionId; PName[1] = "@SessionId";
            Param[2] = createdAt.ToString("yyyy-MM-dd HH:mm:ss"); PName[2] = "@CreatedAt";
            SqlCmd.ExecNonQuery("CreateOrUpdateSession", Param, PName, 3);
        }
        catch (Exception ex)
        {
            throw new Exception("Session creation failed.", ex);
        }

        return sessionId;
    }
    public static string GetActiveSession(int userId)
    {
        try
        {
            Param[0] = userId.ToString(); PName[0] = "@UserId";
            return SqlCmd.ExecScaler("GetActiveSession", Param, PName, 1) ?? string.Empty;
        }
        catch (Exception ex)
        {
            throw new Exception("Failed to retrieve active session.", ex);
        }
    }

    // Invalidate a user's session
    public static void InvalidateSession(int userId)
    {
        try
        {
            Param[0] = userId.ToString(); PName[0] = "@UserId";
            SqlCmd.ExecNonQuery("InvalidateSession", Param, PName, 1);
        }
        catch (Exception ex)
        {
            throw new Exception("Failed to invalidate session.", ex);
        }
    }
    public static bool IsSessionValid(int userId, string sessionId)
    {
        var activeSession = SessionManager.GetActiveSession(userId);
        return activeSession == sessionId;
    }
}
