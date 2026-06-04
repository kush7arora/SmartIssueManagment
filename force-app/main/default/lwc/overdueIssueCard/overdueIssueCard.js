import { LightningElement, wire }
from 'lwc';

import getOverdueIssues
from '@salesforce/apex/OverdueIssueController.getOverdueIssues';

export default class OverdueIssueCard
extends LightningElement {

    issues;

    @wire(getOverdueIssues)

    wiredIssues({ error, data }) {

        if(data){

            this.issues = data;
        }

        else if(error){

            console.error(error);
        }
    }
}