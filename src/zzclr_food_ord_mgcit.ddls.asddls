@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZZCLFOOD_ORD_MGCIT'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZZCLR_FOOD_ORD_MGCIT
  as select from ZFOOD_ORD_MG
{
  key order_id as OrderID,
  customer_name as CustomerName,
  food_item as FoodItem,
  quantity as Quantity,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  currency as Currency,
  price as Price,
  order_status as OrderStatus,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy
}
