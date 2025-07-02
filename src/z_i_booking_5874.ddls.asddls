@AbapCatalog.sqlViewName: 'ZV_BOOKI_5874'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Definition - Booking'
@Metadata.ignorePropagatedAnnotations: true
define view Z_I_BOOKING_5874
  as select from ztb_booking_5874 as Booking
  composition [0..*] of Z_I_BOOKSUPPL_5874 as _BookSuppl
  association to parent Z_I_TRAVEL_5874 as _Travel on $projection.TravelId = _Travel.TravelId
  association [1..1] to /DMO/I_Customer as _Customer on $projection.CustomerId = _Customer.CustomerID
  association [1..1] to /DMO/I_Carrier as _Carrier on $projection.CarrierId = _Carrier.AirlineID
  association [1..*] to /DMO/I_Connection as _Connection on $projection.ConnectionId = _Connection.ConnectionID 
{
  key travel_id       as TravelId,
  key booking_id      as BookingId,
      booking_date    as BookingDate,
      customer_id     as CustomerId,
      carrier_id      as CarrierId,
      connection_id   as ConnectionId,
      flight_date     as FlightDate,
      flight_price    as FlightPrice,
      currency_code   as CurrencyCode,
      booking_status  as BookingStatus,
      last_changed_at as LastChangedAt,
      _Travel,
      _BookSuppl,
      _Customer,
      _Carrier,
      _Connection
}
