public class ProjectHealthService {

    public static void updateProjectHealth(Set<Id> projectIds) {

        List<Project__c> projectsToUpdate = new List<Project__c>();

        
        List<Issue__c> relatedIssues = [
            SELECT Id, Project__c, status__c
            FROM Issue__c
            WHERE Project__c IN :projectIds
        ];

        
        Map<Id, Integer> totalIssueMap = new Map<Id, Integer>();
        Map<Id, Integer> openIssueMap = new Map<Id, Integer>();

        
        for(Issue__c issue : relatedIssues) {

            // Total count
            if(!totalIssueMap.containsKey(issue.Project__c)) {
                totalIssueMap.put(issue.Project__c, 0);
            }

            totalIssueMap.put(
                issue.Project__c,
                totalIssueMap.get(issue.Project__c) + 1
            );

            // Open count
            if(issue.status__c != 'Closed') {

                if(!openIssueMap.containsKey(issue.Project__c)) {
                    openIssueMap.put(issue.Project__c, 0);
                }

                openIssueMap.put(
                    issue.Project__c,
                    openIssueMap.get(issue.Project__c) + 1
                );
            }
        }

        // Query projects
        List<Project__c> projectList = [
            SELECT Id, project_completion_percentage__c
            FROM Project__c
            WHERE Id IN :projectIds
        ];

        // Calculate completion %
        for(Project__c project : projectList) {

            Integer totalCount = totalIssueMap.containsKey(project.Id)? totalIssueMap.get(project.Id): 0;

            Integer openCount = openIssueMap.containsKey(project.Id)? openIssueMap.get(project.Id): 0;

            Decimal completion = 0;

            if(totalCount > 0) {
                completion =(1 - ((Decimal)openCount / totalCount)) * 100;
            }

            project.project_completion_percentage__c = completion.setScale(2);
        }

        update projectList;
    }
}