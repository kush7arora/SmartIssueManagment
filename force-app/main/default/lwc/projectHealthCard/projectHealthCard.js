import { LightningElement, wire } from 'lwc';
import getProjectHealthData
from '@salesforce/apex/ProjectHealthController.getProjectHealthData';

export default class ProjectHealthCard extends LightningElement {

    projects;

    @wire(getProjectHealthData)
    wiredProjects({ error, data }) {

        if(data){
            this.projects = data;
            console.log(data);
        }

        else if(error){
            console.error(error);
        }
    }
}