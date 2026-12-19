/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@isTest
private class RewardsCalloutServiceTest {

	@testSetup
    static void setupTestData(){
	 List<Wellness_Journey__c> journeys = new List<Wellness_Journey__c>();
        for (Integer i = 0; i < 15; i++) {
            Wellness_Journey__c journey = new Wellness_Journey__c(
                Name = 'Journey ' + i,
                Status__c = 'Complete',
                Completion_Date__c = Date.today().addDays(-90),
                OwnerId = UserInfo.getUserId()
            );
            journeys.add(journey);
        }
		insert journeys;
}

    @isTest
    static void myUnitTest() {
        // TO DO: implement unit test
        Test.setMock(HttpCalloutMock.class, new RewardsCalloutServiceMock());
		Test.startTest();
        WellnessJourneyRewardsBatch b = new WellnessJourneyRewardsBatch();
        Database.executeBatch(b);
        Test.stopTest();
    }

}