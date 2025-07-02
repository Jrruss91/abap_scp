@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'CDS Consumption - Booking Supplement'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z_C_BOOKSUPPL_5874
  as projection on Z_I_BOOKSUPPL_5874
{
  key TravelId            as TravelID,
  key BookingId           as BookingID,
  key BookingSupplementId as BookingSupplementeID,
      SupplementId        as SupplementId,
      _SupplementText.Description as Description, 
      @Semantics.amount.currencyCode: 'CurrencyCode'
      Price               as Price,
      @Semantics.currencyCode: true
      CurrencyCode        as CurrencyCode,
      LastChangedAt       as LastChangedAt,
      /* Associations */
      _Travel : redirected to Z_C_TRAVEL_5874,
      _Booking : redirected to parent Z_C_BOOKING_5874,
      _Product,
      _SupplementText
      
}
