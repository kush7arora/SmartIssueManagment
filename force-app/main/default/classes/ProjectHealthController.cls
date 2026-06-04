public class ProjectHealthController {

    @AuraEnabled(cacheable=true)
    public static List<ProjectHealthWrapper> getProjectHealthData(){

        List<ProjectHealthWrapper> result =
            new List<ProjectHealthWrapper>();

        List<Project__c> projects = [

            SELECT Id,
                   Name,
                   status__c,
                   open_issues__c,
                   total_issue__c,
                   project_completion_percentage__c
            FROM Project__c
            ORDER BY LastModifiedDate DESC
            LIMIT 10
        ];

        for(Project__c project : projects){

            ProjectHealthWrapper wrapper =
                new ProjectHealthWrapper();

            wrapper.projectId = project.Id;

            wrapper.projectName = project.Name;

            wrapper.completionPercentage =
                project.project_completion_percentage__c;

            wrapper.totalIssues =
                project.total_issue__c;

            wrapper.openIssues =
                project.open_issues__c;

            wrapper.status =
                project.status__c;

            // Null-safe completion handling
            Decimal completion =
                project.project_completion_percentage__c != null
                ? project.project_completion_percentage__c
                : 0;

            // Health label logic
            if(completion >= 80){

                wrapper.healthLabel = 'Healthy';

            }
            else if(completion >= 50){

                wrapper.healthLabel = 'At Risk';

            }
            else{

                wrapper.healthLabel = 'Critical';

            }

            // Health CSS class logic
            if(wrapper.healthLabel == 'Critical'){

                wrapper.healthClass = 'critical';

            }
            else if(wrapper.healthLabel == 'At Risk'){

                wrapper.healthClass = 'risk';

            }
            else{

                wrapper.healthClass = 'healthy';

            }

            result.add(wrapper);
        }

        return result;
    }
}