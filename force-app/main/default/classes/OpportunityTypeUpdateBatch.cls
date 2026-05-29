global class OpportunityTypeUpdateBatch implements Database.Batchable<sObject> {
    
    global Database.QueryLocator  start (Database.BatchableContext bc) {
        return Database.getQueryLocator('SELECT ID,type FROM OPPORTUNITY where type=null');
    }
    global void execute(Database.BatchableContext bc, List<Opportunity> records){
        for(Opportunity oppObj:records){
            oppObj.type='New Customer';
        }
        update records;
    }    
    global void finish(Database.BatchableContext bc){
        
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        message.toAddresses = new String[] { 'yeshwant.k@gmail.com' };
            message.optOutPolicy = 'FILTER';
        message.subject = 'Batch execution completed';
        message.plainTextBody = 'Batch execution completed.';
        Messaging.SingleEmailMessage[] messages =   new List<Messaging.SingleEmailMessage> {message};
            Messaging.SendEmailResult[] results = Messaging.sendEmail(messages);
        
        
    }    
}