Global class UpdateAccountRecordsBatch implements Database.Batchable<SObject>
{
	Global Database.QueryLocator Start(Database.BatchableContext bContext)
    {
        String accountsQuery = 'Select id, Name, Rating, Type, Ownership, CustomerPriority__c, Active__c from Account';
        return Database.getQueryLocator(accountsQuery);
    }
    
    Global void Execute(Database.BatchableContext bContext, List<SObject> batchRecords)
    {
        if(! batchRecords.isEmpty())
        {
            List<Account> accountsToUpdate = new List<Account>();
            
            for(SObject objRecord : batchRecords)
            {
 				Account accRecord = (Account) objRecord;               
                
                	accRecord.Type = 'Installation Partner';
                	accRecord.Ownership = 'Public';
                	accRecord.CustomerPriority__c = 'High';
                	accRecord.Active__c = 'Yes';
                
                accountsToUpdate.Add(accRecord);
            }
            
            if(! accountsToUpdate.isEmpty())
                Update accountsToUpdate;
        }
    }
    
    Global void Finish(Database.BatchableContext bContext)
    {
    	System.debug('Batch Job Id is.....: '+ bContext.getJobId());  
        
        AsyncApexJob jobDetails = [Select id, status, totalJobItems, jobItemsProcessed, numberOfErrors,
                                  			CreatedBy.Email
                                  					from AsyncApexJob 
                                  						Where Id =: bContext.getJobId()];
        // Write the code to send the email...
        Messaging.SingleEmailMessage sEmail = new Messaging.SingleEmailMessage();
        
        	String[] toAddress = new String[]{jobDetails.CreatedBy.Email, 'sfdcindia3.training@gmail.com'};
            sEmail.setToAddresses(toAddress);
        
        	String[] ccAddress = new String[]{'aaaa.static@gmail.com'};
            sEmail.setCcAddresses(ccAddress);
        
        	List<String> bccAddress = new List<String>{'bbbbb.devi@gmail.com'};
            sEmail.setBccAddresses(bccAddress);
        
        	sEmail.setReplyTo('creditcards@icicibank.com');
        
        	sEmail.setSenderDisplayName('ICICI Bank Credi Cards.');
        
        	String emailSubject = 'Weekly Customer Details Update Batch Status Notification : UpdateAccountRecordsBatch ('+jobDetails.Id+')';
        	sEmail.setSubject(emailSubject);
        
        	String emailContent = 'Dear Customer Support, <br/><br/>'+
                				'We are pleased to inform you, that We have Processed the Weekly Customer Details Update Batch successfully. <br/><br/>'+
                				'Here is your Batch Job Details....: <br/><br/>'+
                				'Batch Job Id is.....: '+ jobDetails.Id+
                				'<br/>Batch Job Name is.....: UpdateAccountRecordsBatch'+
                				'<br/>Batch Job Status is......: '+ jobDetails.Status+
                				'<br/>Total Number of Batches are....: '+ jobDetails.TotalJobItems+
                				'<br/>Number of Batches Processed......: '+ jobDetails.JobItemsProcessed+
                				'<br/>Number of Batches Failed........: '+ jobDetails.NumberOfErrors+
                				'<br/>Batch Job Owner Email Id is.....: '+ jobDetails.CreatedBy.Email+
                				'<br/><br/>Please Contact on the below Address, if any Queries. <br/><br/>'+
                				'***<i>This is a System-Generated Email. Please Do Not Reply.</i><br/><br/>'+
                				'Thanks & Regards,<br/>Credit Cards Department,<br/>ICICI Bank.';
        	sEmail.setHtmlBody(emailContent);
        
        	Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[]{sEmail});
    }
}