using SqlCmdS;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net.Mail;
using System.Reflection;
using System.ServiceModel.MsmqIntegration;
using System.Web;
using System.Web.UI.WebControls.WebParts;

public class EmailandSMS
{
    sms sms = new sms();
    public void ForgotPassword(String userName, String passsword, string[] emailAddresses)
    {
        try
        {
            string mFrom = "alerts@kptcl.org";
            string password = "tVD@3456@3";
            string subject = "Forgot Password";
            string body = ("<b>Dear " + userName + ",</b><br/><b>We have recieved your Forgot Password Request. Your Credentials </b><br/> <b>USER NAME :</b> " + userName + ",<br/><b> PASSWORD : </b>" + passsword + "<br/> Please Login With the above credentials. </b>");
            MailMessage message = new MailMessage();
            message.From = new MailAddress(mFrom); // Sender's email
            message.Subject = subject;
            message.Body = body;
            message.IsBodyHtml = true;
            foreach (string email in emailAddresses)
            {
                message.To.Add(email);
            }
            SmtpClient smptc = new SmtpClient("smtp.gmail.com", 587);
            smptc.UseDefaultCredentials = false;
            smptc.EnableSsl = true;
            smptc.Credentials = new System.Net.NetworkCredential(mFrom, password);
            smptc.Send(message);
        }
        catch (Exception Ex)
        {
        }
    }
    public void mailAndSMSSend(string[] emailAddresses, string Phone_no, string subject, string body, string messageBodyForSMS)
    {
        try
        {
            string mFrom = "alerts@kptcl.org";
            string password = "tVD@3456@3";
            MailMessage message = new MailMessage();
            message.From = new MailAddress(mFrom); // Sender's email
            message.Subject = subject;
            message.Body = body;
            message.IsBodyHtml = true;
            foreach (string email in emailAddresses)
            {
                message.To.Add(email);
            }
            SmtpClient smptc = new SmtpClient("smtp.gmail.com", 587);
            smptc.UseDefaultCredentials = false;
            smptc.EnableSsl = true;
            smptc.Credentials = new System.Net.NetworkCredential(mFrom, password);
            smptc.Send(message);
            //sms
            sms.readHtmlPage(messageBodyForSMS, Phone_no);
        }
        catch (Exception ex)
        {
        }
    }
    public void mailAndSMSSendWithAttachment(string[] emailAddresses, string Phone_no, string subject, string body, string messageBodyForSMS,string filePath)
    {
        try
        {
            string mFrom = "alerts@kptcl.org";
            string password = "tVD@3456@3";
            MailMessage message = new MailMessage();
            message.From = new MailAddress(mFrom); // Sender's email
            message.Subject = subject;
            message.Body = body;
            message.IsBodyHtml = true;
            foreach (string email in emailAddresses)
            {
                message.To.Add(email);
            }
            message.Attachments.Add(new Attachment(filePath));
            SmtpClient smptc = new SmtpClient("smtp.gmail.com", 587);
            smptc.UseDefaultCredentials = false;
            smptc.EnableSsl = true;
            smptc.Credentials = new System.Net.NetworkCredential(mFrom, password);
            smptc.Send(message);
            //sms
            sms.readHtmlPage(messageBodyForSMS, Phone_no);
        }
        catch (Exception ex)
        {
        }
    }
}