namespace sap.localhost.newsintranet;

entity News {
    key ID          : Integer;
        newsTitle  : localized String(200);
        news_body    : localized String;

        @odata.etag
        timestamp   : Timestamp;
}