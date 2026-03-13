@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZZCLFOOD_ORD_MGCIT'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZZCLC_FOOD_ORD_MGCIT
  provider contract TRANSACTIONAL_QUERY
  as projection on ZZCLR_FOOD_ORD_MGCIT
  association [1..1] to ZZCLR_FOOD_ORD_MGCIT as _BaseEntity on $projection.ORDERID = _BaseEntity.ORDERID
{
  key OrderID,
  CustomerName,
  FoodItem,
  Quantity,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  Currency,
  Price,
  OrderStatus,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  _BaseEntity
}
