# Shopify Integration

Requires Microsoft Shopify Connector. Test an imported order with matching inventory locations and one with mixed locations. Attach a PDF named for the order number without its leading hash. Confirm the label indicator and posted shipment copy. Includes a read-only sales order API. External label retrieval and Power Automate flows are outside the AL source. Warehouse attachment copying is in the separate document sample.

## Sandbox review

Open this folder in VS Code. The manifest assumes BC 26 and runtime 15 because the source manifest was absent. Match versions and IDs to the sandbox, download symbols, build and verify event signatures, permissions and page controls. Test with synthetic data in a clean company. Source draft only, no AL compilation or runtime tests performed.

Use one sample at a time. Some projects intentionally include the same supporting objects. Avoid installing over any existing application. Check redistribution rights for all adapted material before publication. No license is assumed.

## Object inventory

The sample permission set covers custom objects only. Existing Business Central permissions still apply. Review access to posting, email and update reports before assignment. Rebate setup data is read-only in this permission set.

| Type | ID | Name |
|---|---:|---|
| codeunit | 60525 | BCR Shopify Event Subscriber |
| codeunit | 60526 | BCR Shopify Label Copy |
| pageextension | 60529 | BCR Label 60529 |
| pageextension | 60538 | BCR Label 60538 |
| page | 60550 | BCRShopifySalesOrderHeader |
| tableextension | 60529 | BCR Label 60529 |
| tableextension | 60538 | BCR Label 60538 |
| permissionset | 60912 | BCR SI 60912 |
