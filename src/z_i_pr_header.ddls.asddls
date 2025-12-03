@AbapCatalog.sqlViewName: 'Z_V_PR_HEADER_I'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Base View for PR Header'

// All @ObjectModel annotations are GONE

define view Z_I_PR_HEADER // <-- This must be 'define view', NOT 'define root view'
  as select from zprheader
  association [0..*] to Z_I_PR_ITEM as _Items on $projection.PrUuid = _Items.HeaderUuid
{
      // This field is the key, but we don't want to see it.
  key pr_uuid         as PrUuid,

      // This is our main "List Report" column
      @UI.lineItem:       [ { position: 10, label: 'PR Number' } ]
      @UI.selectionField: [ { position: 10 } ] // This makes it a filter
      pr_id           as PrId,

      @UI.lineItem: [ { position: 20, label: 'Description' } ]
      description     as Description,

      @UI.lineItem: [ { position: 30, label: 'Status' } ]
      status          as Status,

      @UI.lineItem: [ { position: 40, label: 'Created By' } ]
      created_by      as CreatedBy,

      @UI.lineItem: [ { position: 50, label: 'Created At' } ]
      created_at      as CreatedAt,

      /* Associations */
      // The @ObjectModel.association.type line is GONE
      _Items
}
