global class OpportunityTypeUpdateBatchschedular implements Schedulable {
    global void execute(SchedulableContext sc) {
        OpportunityTypeUpdateBatch otub=new OpportunityTypeUpdateBatch();
        database.executeBatch(otub,2);
    }
}