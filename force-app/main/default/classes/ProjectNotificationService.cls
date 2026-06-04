public class ProjectNotificationService {

    public static void sendCriticalProjectAlert(Project__c project){

        Messaging.SingleEmailMessage mail =
            new Messaging.SingleEmailMessage();

        mail.setToAddresses(
            new String[]{
                'kusharora2004@gmail.com'
            }
        );

        mail.setSubject(
            'Critical Project Alert : ' + project.Name
        );

        String body =
            'Project Name: ' + project.Name + '\n' +
            'Status: ' + project.status__c + '\n' +
            'Completion Percentage: ' +
            project.project_completion_percentage__c + '%\n' +
            'Open Issues: ' +
            project.open_issues__c + '\n\n' +
            'This project requires immediate attention.';

        mail.setPlainTextBody(body);

        Messaging.sendEmail(
            new Messaging.SingleEmailMessage[]{mail}
        );
    }
}