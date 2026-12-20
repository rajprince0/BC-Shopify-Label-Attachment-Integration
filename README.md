# Shopify Label Attachment Integration

![Business Central](https://img.shields.io/badge/Dynamics_365-Business_Central-0078D4)
![AL](https://img.shields.io/badge/Language-AL-00897B)
![Version](https://img.shields.io/badge/BC-26.0+-blue)
![Runtime](https://img.shields.io/badge/Runtime-15.0-green)

Connect a Shopify order number to its shipping label in Business Central and carry the matching PDF from the sales order to the posted sales shipment.

## Build and installation

[Application manifest](app.json) · [AL source](src) · [Report an issue](https://github.com/rajprince0/BC-Shopify-Label-Attachment-Integration/issues)

1. Open the folder containing `app.json` in VS Code with the AL Language extension. The manifest targets Business Central 26.0 and AL runtime 15.0. Microsoft Shopify Connector 26.0.0.0 is a declared dependency.
2. Configure your local sandbox connection, run **AL: Download Symbols** and build with **Ctrl+Shift+B**. Keep tenant details, credentials and generated packages out of Git.
3. Check for conflicting object and field IDs before publishing to an isolated sandbox. Assign the required permissions and use sample data.

## Business scenario

The fulfilment team needs to see whether a label is available before shipping. After posting, customer service needs to find the same PDF on the shipment.

## From order import to shipment

1. Import a sales order using the **Microsoft Shopify Connector**. The extension copies the Shopify order number into **External Document No.**
2. If the header location is blank, the import logic checks whether the qualifying lines share a location. Review mixed or missing locations separately.
3. Upload the shipping label to the sales order header. Use the Shopify order number without its leading hash as the PDF filename.
4. Check the label indicator on the sales order. Post a test shipment and open its attachments to verify the PDF.

| Shopify order number | Expected file | Example mismatch |
| --- | --- | --- |
| #1042 | `1042.pdf` | `1042-label.pdf` |
| #WEB-77 | `WEB-77.pdf` | `WEB-78.pdf` |

## Integration details

The AL project includes import event subscribers, label matching, shipment copying, page and table extensions, and a read-only sales order API.

| API property | Value |
| --- | --- |
| Publisher | BCR |
| Group | apiShopify |
| Version | v1.0 |
| Entity set | shopifySalesOrderHeaders |

Provide your own label retrieval and upload process. No Power Automate flow export is included.

## Sandbox checks

Test matching and mismatched filenames, missing PDFs, an order with mixed locations and a partial shipment. Open the copied file to confirm it belongs to the correct order.

For warehouse attachments, see [Azure Blob Attachment Offload](https://github.com/rajprince0/BC-Azure-Blob-Attachment-Offload). Both projects include posted-label handling. Review the overlapping subscribers before combining them.

## Author and resources

**Rajesh Gan** · Microsoft Certified Trainer (MCT)  
[Business Central with Raj](https://businesscentralwithraj.com/) · [More AL projects](https://github.com/rajprince0?tab=repositories) · [Business Central documentation](https://learn.microsoft.com/dynamics365/business-central/)

This educational sample requires validation against your Business Central version, installed extensions and business rules. The checks above are suggested tests, not a record of completed testing.
