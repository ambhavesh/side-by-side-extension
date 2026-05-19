namespace zsalesquotationmgmt.srv.service;

using {API_SALES_QUOTATION_SRV as db} from './external/API_SALES_QUOTATION_SRV';


service SALES_QUOTATION_SRV @(path: '/srv') {
    entity A_SalesQuotation as
        projection on db.A_SalesQuotation {
            key SalesQuotation       as SalesQuotation,
                SalesQuotationType   as SalesQuotationType,
                SalesOrganization    as SalesOrg,
                DistributionChannel  as DistributionChannel,
                OrganizationDivision as OrgDivision,
                SalesGroup           as SalesGroup,
                CustomerGroup        as CustomerGroup,
                SoldToParty          as SoldToParty,
                CreationDate         as CreatedAt,
                CreatedByUser        as CreatedBy,
                TotalNetAmount       as NetAmount,
                TransactionCurrency  as TransactionCurrency
        };
}