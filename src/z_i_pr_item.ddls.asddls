@AbapCatalog.sqlViewName: 'Z_V_PR_ITEM_I'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Base View for PR Items'

define view Z_I_PR_ITEM
  as select from zpritem
  association to Z_I_PR_HEADER as _Header on $projection.HeaderUuid = _Header.PrUuid
{
      // Hidden keys
  key item_uuid       as ItemUuid,
      key header_uuid     as HeaderUuid,

      @UI.lineItem: [ { position: 10, label: 'Item' } ]
      item_number     as ItemNumber,

      @UI.lineItem: [ { position: 20, label: 'Product' } ]
      product         as Product,

      @UI.lineItem: [ { position: 30, label: 'Quantity' } ]
      quantity        as Quantity,

      @UI.lineItem: [ { position: 40, label: 'Unit' } ]
      unit_of_measure as UnitOfMeasure,

      /* Associations */
      _Header
}
