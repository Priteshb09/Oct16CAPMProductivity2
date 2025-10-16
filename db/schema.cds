namespace RiskManagement;

using { BusinessPartnerA2X } from '../srv/external/BusinessPartnerA2X.cds';

entity risks
{
    key ID : UUID;
    title : String(100);
    priority : String(5);
    description : String(100);
    impact : Integer;
    criticality : Integer;
    mitigatition : Association to one mitigatitions;
    Supplier : Association to one BusinessPartnerA2X.A_BusinessPartner;
}

entity mitigatitions
{
    key ID : UUID;
    createdAt : String(100);
    createdBy : String(100);
    descripition : String(100);
    owner : String(100);
    timeline : String(100);
    risks : String(100);
    risks1 : Association to many risks on risks1.mitigatition = $self;
}
