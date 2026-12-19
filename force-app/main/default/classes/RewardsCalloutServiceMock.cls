@IsTest
public with sharing class RewardsCalloutServiceMock implements HttpCalloutMock  {
     public HTTPResponse respond(HTTPRequest req) {

        Assert.areEqual('callout:IntegrationSB__BalancedLiving/rewards', req.getEndpoint());
        // Create a fake response.
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody('{"status":"success"}');
        res.setStatusCode(200);
        // Set response values, and
        // return response.
        return res;
    }
}