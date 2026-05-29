import { LightningElement, track } from 'lwc';
import retrieveContactsAndAccounts from '@salesforce/apex/SecureContactAndAccountRetrieval.retrieveContactsAndAccounts';

export default class ContactVerificationLWC extends LightningElement {
    @track searchKeyword = '';
    @track contacts = [];
    columns = [
        { label: 'First Name', fieldName: 'FirstName', type: 'text' },
        { label: 'Last Name', fieldName: 'LastName', type: 'text' },
        { label: 'Email', fieldName: 'Email', type: 'email' },
        { label: 'Account Name', fieldName: 'AccountName', type: 'text' },
        { label: 'Account Address', fieldName: 'AccountBillingAddress', type: 'text' }
    ];

    handleKeywordChange(event) {
        this.searchKeyword = event.target.value;
    }

    searchContacts() {
        this.contacts = []; // Reset contacts array before fetching new data
        retrieveContactsAndAccounts({ searchKeyword: this.searchKeyword })
            .then(result => {
                console.log('-->' + JSON.stringify(result));
                result.forEach(currentItem => {
                    let tempContact = {
                        Id: currentItem.Id,
                        FirstName: currentItem.FirstName ? currentItem.FirstName : '',
                        LastName: currentItem.LastName ? currentItem.LastName : '',
                        Email: currentItem.Email ? currentItem.Email : '',
                        AccountName: currentItem.Account ? currentItem.Account.Name : '',
                        //AccountBillingAddress: currentItem.Account && currentItem.Account.BillingAddress ? JSON.stringify(currentItem.Account.BillingAddress) : ''
                    };
                    this.contacts.push(tempContact);
                });
                console.log(JSON.stringify(this.contacts));
                this.contacts = result;
                console.log(JSON.stringify(this.contacts));
            })
            .catch(error => {
                console.error('Error fetching contacts', error);
            });
    }
}