Global class UpdateContactsTitleBatch implements Database.Batchable<SObject> 
{
  Global Database.QueryLocator Start(Database.BatchableContext bContext)
    {
        string selectContacts = 'select id, firstname, lastname, title,phone from contact';
        return Database.getQueryLocator(selectContacts);
    }
    
    Global void Execute(Database.BatchableContext bContext, List<SObject> recordsToProcess)
    {
        List<Contact> contactsToUpdate = new List<Contact>();
        
        for(SObject sobj : recordsToProcess)
        {
            Contact con = (Contact) sobj;
            
            con.Title = 'satya';
            con.Phone = '9908248181';
            con.Fax = '8899880000';
            con.Email = 'satyareddy578@gmail.com';
          
            contactsToUpdate.Add(con);
        }
        
        if(! contactsToUpdate.isEmpty())
        {
            Database.update(contactsToUpdate);
        }
    }
    
    Global void Finish(Database.BatchableContext bContext)
    {
        system.debug('Batch Job Id is....: '+ bContext.getJobID());
        
        AsyncApexJob jobDetails = [select id, status, numberoferrors, 
                                   totaljobitems, jobitemsprocessed, 
                                   createdby.email from asyncapexjob where id =: bContext.getJobId()];
        
        MessagingUtility.SendBatchJobExecutionStatusNotification(jobdetails.createdby.email,bContext.getJobId() ,jobdetails.Status, jobdetails.TotalJobItems, jobdetails.JobItemsProcessed, jobdetails.NumberOfErrors, 'UpdateContactsTitleBatch');
       
    }
}