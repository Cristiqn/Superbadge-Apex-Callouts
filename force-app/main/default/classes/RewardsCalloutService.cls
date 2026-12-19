public class RewardsCalloutService {

    public static Integer submitUsersForRewardCallout(String jsonBody) {
        //Set Endpoint from Named Credential
        HTTP h = new http();
        HTTPRequest hr = new HTTPRequest();
        hr.setEndpoint('callout:IntegrationSB__BalancedLiving/rewards');

        //Make HTTP Callout
        hr.setMethod('POST');
        hr.setHeader('Content-Type', 'application/json');
        hr.setBody(jsonBody);
        //Update to return response status code
        HTTPResponse res = h.send(hr);
        return res.getStatusCode();
    }
}
