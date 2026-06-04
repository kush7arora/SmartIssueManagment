public with sharing class OverdueIssueController {

    @AuraEnabled(cacheable=true)
    public static List<OverdueIssueWrapper>
    getOverdueIssues(){

        List<OverdueIssueWrapper> result =new List<OverdueIssueWrapper>();

        List<Issue__c> issues = [

            SELECT Id,
                   Name,
                   priority__c,
                   due_date__c

            FROM Issue__c

            WHERE due_date__c < TODAY
            AND status__c != 'Closed'

            ORDER BY due_date__c ASC

            LIMIT 10
        ];

        for(Issue__c issue : issues){

            OverdueIssueWrapper wrapper =new OverdueIssueWrapper();

            wrapper.issueName = issue.Name;

            wrapper.priority = issue.priority__c;

            wrapper.dueDate = issue.due_date__c;

            wrapper.daysOverdue =
                Date.today().daysBetween(issue.due_date__c);

            result.add(wrapper);
        }

        return result;
    }
}