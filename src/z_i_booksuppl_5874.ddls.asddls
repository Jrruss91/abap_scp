@AbapCatalog.sqlViewName: 'ZV_BOOK_5874'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Definition - Booking Supplement'
@Metadata.ignorePropagatedAnnotations: true
define view Z_I_BOOKSUPPL_5874
  as select from zbooksuppl_5874 as BookSupp
  association        to parent Z_I_BOOKING_5874 as _Booking        on  $projection.TravelId  = _Booking.TravelId
                                                                   and $projection.BookingId = _Booking.BookingId
  association [1..1] to Z_I_TRAVEL_5874         as _Travel         on  $projection.TravelId = _Travel.TravelId
  association [1..1] to /DMO/I_Supplement       as _Product        on  $projection.SupplementId = _Product.SupplementID
  association [1..1] to /DMO/I_SupplementText   as _SupplementText on  $projection.SupplementId     = _SupplementText.SupplementID
                                                                   and _SupplementText.LanguageCode = $session.system_language
{
  key travel_id             as TravelId,
  key booking_id            as BookingId,
  key booking_supplement_id as BookingSupplementId,
      supplement_id         as SupplementId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price                 as Price,
      @Semantics.currencyCode: true
      currency_code         as CurrencyCode,
      last_changed_at       as LastChangedAt,
      _Booking,
      _Travel,
      _Product,
      _SupplementText
}
