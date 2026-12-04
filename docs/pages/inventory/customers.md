---
icon: app/lucide/customer
---

# Customers

Customers are the people or organisations you build, keep or service things for.
You set the **Customer** of an item or an assembly to record who it is for.
**Customers** is in the sidebar.
You need **View only** on Customers to open it, **Create/Edit** to create, edit, duplicate and import, and **Create/Edit/Delete** to delete.

[![The Customers list](../assets/screenshots/customers.png)](../assets/screenshots/customers.png)

A customer is only a label on items and assemblies.
It does not limit what anyone sees: everyone who can view Items sees every item, whatever its customer.

## The list { #list }

The bar above the table shows **Customers** with the number of all customers, and **Filtered** with the number of rows the table shows now.
Click **Customers** to show the whole list again.

| Column | What it shows |
| --- | --- |
| **ID** | The customer's number, given when it is created. Always shown. |
| **Thumbnail** | The customer's picture. |
| **Name** | The customer's name. |
| **Created on**, **Created by** | When and by whom it was created. |
| **Edited on**, **Edited by** | When and by whom it was last changed. |
| Custom fields | One column per [custom field](custom-fields.md), hidden until you tick it in **Show columns**. |

The table has the usual controls, explained in [Tables](../basics/tables.md):

- **Search rows...** finds customers by name, note or custom field value.
- **Filter rows** narrows by **Created on** and **Edited on** date ranges, and by custom field values.
- **Show columns** picks the columns.
- **Import** reads new customers from a CSV file (see [Import](#import)).
- **Export filtered rows** downloads the rows that match as a CSV file.

On the right of the toolbar:

- **Edit custom fields** opens the custom fields every customer has (see [Custom fields](#custom-fields)).
- **Edit default thumbnail** sets the picture a new customer starts with (see [Records](../basics/records.md)).
- **New customer** opens the form for a new customer.

Click a row to open the customer.
Each row also has two buttons:

- :app-lucide-copy: **Duplicate** opens **New customer** filled in from this one.
- :app-lucide-trash: **Delete** deletes the customer.
  It is greyed out while the customer is in use (see [Deleting a customer](#delete)).

The list has no row selection and no bulk actions.

## New customer { #new }

1. Click **New customer**.
2. Type a **Name**.
3. Optionally pick a **Thumbnail**, write a **Note** and fill in the custom fields.
4. Click **Save**.

The new customer opens on its **Overview** tab.

| Field | What it does |
| --- | --- |
| **Name** * | The customer's name, up to 200 characters. It must be unique among customers, ignoring upper and lower case, and it cannot be an email address. |
| **Thumbnail** | A picture shown in tables and on the record. A new customer starts with the list's default thumbnail, if one is set. |
| **Note** | Free text. Search finds it. |
| Custom fields | One field per custom field set with **Edit custom fields**. |

**Duplicate** fills the form with the name plus "(copy)", the thumbnail and the note.
Custom fields start empty.

## The customer record { #overview }

A customer has the record tabs every record has: **Overview**, **Edit**, **History**, **Gallery** and **Files**.
They work as described in [Records](../basics/records.md).

The **Overview** tab shows the **Name**, **Created on**, **Created by**, **Edited on**, **Edited by**, the **Note** and the custom fields, with the thumbnail beside them.
Its **Delete** and **Duplicate** buttons work as the row buttons do.

## Where customers are used { #used }

- **Items**: individual and lot items have a **Customer** field.
  See [Items](items/index.md).
- **Assemblies**: an assembly has a **Customer** field.
  See [Assemblies](assemblies.md).

An item inside an assembly has the assembly's customer.
While it is in the assembly, its own **Customer** field cannot be changed, and tables mark the customer it takes from the assembly with :app-lucide-link:.
When the item leaves the assembly, its customer is cleared.

Tables of items and assemblies have a **Customer** column, which you can sort by.
**Edit multiple** in the Items and Assemblies lists sets the customer of many rows at once (see [Tables](../basics/tables.md)).
Imports of items and assemblies name the customer in their `customer` column.

## Deleting a customer { #delete }

You can delete a customer only while no item or assembly has it as its customer.
Until then, **Delete** is greyed out in the list and on the record.
To delete it, first clear or change the customer on those items and assemblies.

A deleted customer goes to [Restore deleted](trash.md), where an admin can bring it back.

## Custom fields { #custom-fields }

**Edit custom fields** opens the list of extra fields every customer has, such as an account number, a contact person or a contract end date.
They appear on the form and the **Overview** tab, as hidden columns in the list, and in **Filter rows**.
See [Custom fields](custom-fields.md).

## Import { #import }

**Import** creates customers from a CSV file.
In the **Import** window, **Select template** picks what the file holds:

- **Customers**: one new customer per row.
- **Custom fields**: the custom field definitions of the list (see [Custom fields](custom-fields.md)).

The **Customers** template has these columns:

| Column | What it takes |
| --- | --- |
| `name` * | The customer's name. It must be unique. |
| `note` | Free text. |
| `cf_...` | One column per custom field. A checkbox field takes true/false, a date field a date in the app's date format, a dropdown or radio field one of its options. |

The import only creates customers.
A row whose name is already taken is refused.
How files are read and how errors are reported is explained in [Import from CSV](../basics/import.md).
