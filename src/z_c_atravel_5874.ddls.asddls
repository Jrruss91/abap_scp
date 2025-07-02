@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'CDS Consumption - Travel Approval'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity Z_C_ATRAVEL_5874
  as projection on Z_I_TRAVEL_5874
{

  key TravelId           as TravelID,
      @ObjectModel.text.element: [ 'AgencyName' ]
      AgencyId           as AgencyID,
      _Agency.Name       as AgencyName,
      @ObjectModel.text.element: [ 'CustomerName' ]
      CustomerId         as CustomerID,
      _Customer.LastName as CustomerName,
      BeginDate          as BeginDate,
      EndDate            as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      BookingFee         as BookingFee,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      TotalPrice         as TotalPrice,
      @Semantics.currencyCode: true
      CurrencyCode       as CurrencyCode,
      Description        as Description,
      OverallStatus      as OverallStatus,
      CreatedBy          as CreatedBy,
      CreatedAt          as CreatedAt,
      LastChangedBy      as LastChangedBy,
      LastChangedAt      as LastChangedAt,
      /* Associations */
      _Booking : redirected to composition child Z_C_ABOOKSUPPL_5874,
      _Customer

}
