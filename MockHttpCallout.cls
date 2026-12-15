@isTest
public class SAPBusinessPartnerMock implements HttpCalloutMock
{
    public HttpResponse respond(HttpRequest req)
    {
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-type', 'application/json');
        res.setStatusCode(200);
        res.setBody('{"d":{"BusinessPartner":"1000045"}}');

        return res;
    }
}
