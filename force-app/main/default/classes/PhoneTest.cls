@isTest
private class PhoneTest {
    testmethod static void testme(){
        Account acc=new Account();
        acc.Name='sfdcindia';
        acc.Industry='Banking';
        acc.phone='888';
        try{
            insert acc;
        }catch(Exception e){
            
        }
        Account a=[select id,phone from Account where id=:acc.Id];
        System.assertEquals(a.phone,'888');
    }
}