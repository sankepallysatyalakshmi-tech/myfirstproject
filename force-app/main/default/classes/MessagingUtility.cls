Public class MessagingUtility
{
	Public static void SendBatchJobExecutionStatusNotification(string emailAddress ,string jobId, string jobStatus, integer totalJobs, integer jobsProcessed, integer errorsCount, string jobName)
    {
        
        Messaging.SingleEmailMessage emailMessage = new Messaging.SingleEmailMessage();
        
        string emailSubject = 'Batch Job :'+ jobId + ' Execution Status Nonitification';
        
        string emailContent = 'Dear, <br/> Here is the Batch Job Status Notification details.<br/><br/>'+
                      'Batch Job Id is...: '+ jobId+
                      '<br/> Job Name is : '+ jobName+
                      '<br/> Batch Job Status :  '+ jobStatus+
                      '<br/> Total Job Items Count...:  '+ totalJobs+
                      '<br/> Number Of Failed Batches... : '+ errorsCount+
                      '<br/> Job Items Processed ....: '+ jobsProcessed+
                      '<br/><br/> Thanks & Regards, <br/> Customer Support Team <br/> contact: support@sfdcindia.com';
        
        
        string[] toAddresses = new string[]{emailAddress,'satyareddy578@gmail.com'};
        
        emailMessage.SetToAddresses(toAddresses);
        emailMessage.SetSubject(emailSubject);
        emailMessage.SetHTMLBody(emailContent);
        emailMessage.SetSenderDisplayName('Sfdcindia Contacts Job Status Notification');
        
        MEssaging.sendEmail(new Messaging.SingleEmailMessage[]{emailMessage});        
        
    }
}