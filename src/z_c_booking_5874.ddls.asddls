@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'CDS Consumption - Booking'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z_C_BOOKING_5874
  as projection on Z_I_BOOKING_5874
{

  key TravelId      as TravelID,
  key BookingId     as BookingID,
      BookingDate   as BookingDate,
      CustomerId    as CustomerID,
      @ObjectModel.text.element: [ 'CarrierName' ]
      CarrierId     as CarrierID,
      _Carrier.Name as CarrierName,
      ConnectionId  as ConnectionID,
      FlightDate    as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      FlightPrice   as FlightPrice,
      @Semantics.currencyCode: true
      CurrencyCode  as CurrencyCode,
      BookingStatus as BookingStatus,
      LastChangedAt as LastChangedAt,
      /* Associations */
      _Travel    : redirected to parent Z_C_TRAVEL_5874,
      _BookSuppl : redirected to composition child Z_C_BOOKSUPPL_5874,
      _Carrier,
      _Connection,
      _Customer

}
