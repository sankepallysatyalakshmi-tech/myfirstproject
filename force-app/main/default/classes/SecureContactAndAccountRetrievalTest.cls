@isTest
private class SecureContactAndAccountRetrievalTest {
    @isTest
    static void testRetrieveContactsAndAccounts() {
        // Create test data
        Contact testContact1 = new Contact(
            FirstName = 'John',
            LastName = 'Doe',
            Email = 'john.doe@example.com'
        );
        Contact testContact2 = new Contact(
            FirstName = 'Jane',
            LastName = 'Smith',
            Email = 'jane.smith@example.com'
        );
        insert new List<Contact>{testContact1, testContact2};
        
        // Perform test
        Test.startTest();
        List<Contact> retrievedContacts = SecureContactAndAccountRetrieval.retrieveContactsAndAccounts('Doe');
        Test.stopTest();
        
        // Verify results
        System.assertEquals(1, retrievedContacts.size(), 'Expected one contact to be retrieved');
        Contact retrievedContact = retrievedContacts[0];
        System.assertEquals('John', retrievedContact.FirstName, 'First name does not match expected value');
        System.assertEquals('Doe', retrievedContact.LastName, 'Last name does not match expected value');
        System.assertEquals('john.doe@example.com', retrievedContact.Email, 'Email does not match expected value');
    }
}