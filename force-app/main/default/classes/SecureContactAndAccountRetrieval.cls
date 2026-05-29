public with sharing class SecureContactAndAccountRetrieval {
    
    @AuraEnabled(cacheable=true)
    public static List<Contact> retrieveContactsAndAccounts(String searchKeyword) {
        List<Contact> filteredContacts = new List<Contact>();
        
        try {
            // Query to retrieve Contacts and related Account information
            filteredContacts = [SELECT Id, FirstName, LastName, Email, Account.Name, Account.BillingAddress  
                                FROM Contact 
                                WHERE (LastName LIKE :searchKeyword OR Email LIKE :searchKeyword) 
                                LIMIT 100];
        } catch (Exception e) {
            // Handle any potential errors during query execution
            System.debug('Exception occurred: ' + e.getMessage());
        }
        
        return filteredContacts;
    }
}